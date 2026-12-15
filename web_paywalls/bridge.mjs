const dismissed = JSON.stringify({ status: "dismissed" });
const packageTypes = {
  "$rc_monthly": "MONTHLY",
  "$rc_annual": "ANNUAL",
  "$rc_lifetime": "LIFETIME",
};

// Use only public Web SDK fields. JSON converts dates to ISO strings for Dart.
function customerInfoForDart(info) {
  const normalize = (item) => ({
    ...item,
    store: item.store.toUpperCase(),
    periodType: item.periodType?.toUpperCase(),
  });
  const mapRecords = (records) => Object.fromEntries(
    Object.entries(records).map(([id, value]) => [id, normalize(value)]),
  );
  return {
    entitlements: {
      all: mapRecords(info.entitlements.all),
      active: mapRecords(info.entitlements.active),
    },
    allPurchaseDates: info.allPurchaseDatesByProduct,
    allExpirationDates: info.allExpirationDatesByProduct,
    activeSubscriptions: [...info.activeSubscriptions],
    allPurchasedProductIdentifiers: Object.keys(info.allPurchaseDatesByProduct),
    nonSubscriptionTransactions: info.nonSubscriptionTransactions.map(normalize),
    firstSeen: info.firstSeenDate,
    requestDate: info.requestDate,
    originalAppUserId: info.originalAppUserId,
    originalPurchaseDate: info.originalPurchaseDate,
    managementURL: info.managementURL,
    subscriptionsByProductIdentifier: mapRecords(info.subscriptionsByProductIdentifier),
  };
}

function catalogForDart(offerings) {
  const all = Object.fromEntries(Object.values(offerings.all).map((offering) => {
    const packages = offering.availablePackages.map((pkg) => ({
      identifier: pkg.identifier,
      packageType: packageTypes[pkg.packageType] ?? "CUSTOM",
      presentedOfferingContext: pkg.product.presentedOfferingContext,
      product: {
        identifier: pkg.product.identifier,
        title: pkg.product.title,
        description: pkg.product.description ?? "",
        price: pkg.product.price.amountMicros / 1e6,
        priceString: pkg.product.price.formattedPrice,
        currencyCode: pkg.product.price.currency,
      },
    }));
    return [offering.identifier, {
      identifier: offering.identifier,
      serverDescription: offering.serverDescription,
      metadata: {},
      availablePackages: packages,
      monthly: packages.find((pkg) => pkg.packageType === "MONTHLY"),
      annual: packages.find((pkg) => pkg.packageType === "ANNUAL"),
      lifetime: packages.find((pkg) => pkg.packageType === "LIFETIME"),
    }];
  }));
  return { all };
}

function themePaywall(offerings, offering, request) {
  const owned = new Set(request.ownedThemeIds);
  const pending = new Set(request.pendingThemeIds);
  const allowed = new Set(request.themeIds);
  const variables = {};
  const availablePackages = offering.availablePackages.filter((pkg) =>
    allowed.has(pkg.identifier) && !owned.has(pkg.identifier) && !pending.has(pkg.identifier)
  );
  for (const id of allowed) {
    // A pending theme must be hidden as well as removed from checkout options.
    variables[`theme_${id}_owned`] = { type: "boolean", value: owned.has(id) || pending.has(id) };
    if (offering.identifier !== "themes_plus") continue;
    const regular = offerings.all.themes?.packagesById[id]?.product.price;
    const member = offering.packagesById[id]?.product.price;
    const savings = !!(
      regular?.currency && member?.currency === regular.currency &&
      regular.amountMicros > member.amountMicros && regular.formattedPrice?.trim()
    );
    variables[`theme_${id}_has_savings`] = { type: "boolean", value: savings };
    variables[`theme_${id}_regular_price`] = { type: "string", value: savings ? regular.formattedPrice : "" };
  }
  // The Web SDK resolves checkout by package ID against the supplied offering.
  // Visibility alone does not protect against a hidden default selection.
  return {
    offering: {
      ...offering,
      availablePackages,
      packagesById: Object.fromEntries(availablePackages.map((pkg) => [pkg.identifier, pkg])),
    },
    customVariables: variables,
  };
}

export function createBridge({ configure, cancelledCode, pendingCode, document: doc }) {
  let sdk;
  let uid;
  let active;

  function dismiss(id) {
    if (active?.id === id) active.dismiss();
  }

  function close() {
    active?.dismiss();
    active = undefined;
    const previous = sdk;
    sdk = undefined;
    uid = undefined;
    previous?.close();
  }

  function checkSession(instance) {
    if (sdk !== instance || !instance) throw new Error("RevenueCat session changed");
  }

  return {
    configure(apiKey, appUserId) {
      if (uid === appUserId && sdk) return;
      close();
      sdk = configure({ apiKey, appUserId });
      uid = appUserId;
    },
    close,
    dismiss,
    invalidate(id) {
      if (active?.id === id) active.invalidate();
    },
    async customerInfo() {
      const instance = sdk;
      checkSession(instance);
      const info = await instance.getCustomerInfo();
      checkSession(instance);
      return JSON.stringify(customerInfoForDart(info));
    },
    async offerings() {
      const instance = sdk;
      checkSession(instance);
      const offerings = await instance.getOfferings();
      checkSession(instance);
      return JSON.stringify(catalogForDart(offerings));
    },
    async purchase(selection) {
      const instance = sdk;
      checkSession(instance);
      const offerings = await instance.getOfferings();
      checkSession(instance);
      const pkg = offerings.all[selection.offeringId]?.packagesById[selection.packageId];
      if (!pkg || pkg.product.identifier !== selection.productId ||
          pkg.product.price.amountMicros !== selection.amountMicros ||
          pkg.product.price.currency !== selection.currency) {
        return JSON.stringify({ status: "catalogChanged" });
      }
      try {
        const result = await instance.purchase({ rcPackage: pkg });
        checkSession(instance);
        return JSON.stringify({ status: "purchased", customerInfo: customerInfoForDart(result.customerInfo) });
      } catch (error) {
        checkSession(instance);
        if (error.errorCode === cancelledCode) return dismissed;
        if (error.errorCode === pendingCode) return JSON.stringify({ status: "pending" });
        throw new Error("RevenueCat checkout failed");
      }
    },
    async present(request) {
      const instance = sdk;
      checkSession(instance);
      if (active) throw new Error("A RevenueCat paywall is already open");
      const controller = new AbortController();
      const previousFocus = doc.activeElement;
      let packageId;
      let checkoutActive = false;
      let invalidated = false;
      let finish;
      const stopped = new Promise((resolve) => { finish = resolve; });
      const stop = (result) => {
        controller.abort();
        finish(result);
      };
      const setCheckoutActive = (value) => {
        checkoutActive = value;
        paywallTarget.inert = value;
        closeButton.disabled = value;
      };
      const pending = () => JSON.stringify({ status: "pending", packageId });
      active = {
        id: request.id,
        dismiss: () => stop(checkoutActive && packageId ? pending() : dismissed),
        invalidate() {
          invalidated = true;
          if (!checkoutActive) stop(dismissed);
        },
      };

      const dialog = doc.createElement("dialog");
      const content = doc.createElement("div");
      const closeButton = doc.createElement("button");
      const paywallTarget = doc.createElement("div");
      const purchaseTarget = doc.createElement("div");
      dialog.className = "rc-paywall-host";
      dialog.dir = request.direction;
      dialog.setAttribute("aria-label", request.title);
      content.className = "rc-paywall-content";
      closeButton.className = "rc-paywall-close";
      closeButton.type = "button";
      closeButton.textContent = "×";
      closeButton.setAttribute("aria-label", request.closeLabel);
      paywallTarget.className = "rc-paywall-target";
      purchaseTarget.className = "rc-purchase-target";
      content.append(paywallTarget, purchaseTarget);
      dialog.append(closeButton, content);
      closeButton.addEventListener("click", () => stop(dismissed));
      dialog.addEventListener("cancel", (event) => {
        event.preventDefault();
        if (!checkoutActive) stop(dismissed);
      });

      const display = async () => {
        const offerings = await instance.getOfferings();
        if (controller.signal.aborted) return dismissed;
        checkSession(instance);
        const original = offerings.all[request.offeringId];
        if (!original?.hasPaywall) throw new Error("Published RevenueCat paywall unavailable");
        const params = request.offeringId === "plus"
          ? { offering: original }
          : themePaywall(offerings, original, request);
        if (!params.offering.availablePackages.length) return dismissed;
        doc.body.append(dialog);
        dialog.showModal();
        try {
          const result = await instance.presentPaywall({
            ...params,
            htmlTarget: paywallTarget,
            purchaseHtmlTarget: purchaseTarget,
            selectedLocale: request.locale,
            listener: {
              onPurchaseStarted(pkg) {
                packageId = pkg.identifier;
                setCheckoutActive(true);
              },
              onPurchaseCancelled() {
                setCheckoutActive(false);
                if (invalidated) stop(dismissed);
              },
              onPurchaseError(error) {
                setCheckoutActive(false);
                if (error.errorCode === pendingCode && packageId) {
                  stop(pending());
                } else if (invalidated) {
                  stop(dismissed);
                }
              },
            },
          });
          if (controller.signal.aborted) return dismissed;
          checkSession(instance);
          packageId = result.selectedPackage.identifier;
          if (!params.offering.packagesById[packageId]) {
            throw new Error("RevenueCat returned a package outside the presented offering");
          }
          return JSON.stringify({
            status: "purchased",
            packageId,
            customerInfo: customerInfoForDart(result.customerInfo),
          });
        } catch (error) {
          if (error.errorCode === cancelledCode) return dismissed;
          throw new Error("RevenueCat could not present the paywall");
        }
      };

      try {
        return await Promise.race([display(), stopped]);
      } finally {
        controller.abort();
        if (dialog.open) dialog.close();
        paywallTarget.replaceChildren();
        purchaseTarget.replaceChildren();
        dialog.remove();
        if (active?.id === request.id) active = undefined;
        if (previousFocus?.isConnected) previousFocus.focus?.({ preventScroll: true });
      }
    },
  };
}
