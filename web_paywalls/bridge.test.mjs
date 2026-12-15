import assert from "node:assert/strict";
import { test } from "node:test";
import { createBridge } from "./bridge.mjs";

const themeIds = ["blueprint", "constellation", "knot"];
const request = {
  id: 1,
  offeringId: "themes_plus",
  themeIds,
  ownedThemeIds: [],
  pendingThemeIds: [],
  locale: "en-US",
};

function offering(identifier, prices) {
  const availablePackages = themeIds.map((id, index) => ({
    identifier: id,
    packageType: "custom",
    product: {
      identifier: `${identifier}_${id}`,
      price: prices[index],
    },
  }));
  return {
    identifier,
    hasPaywall: true,
    availablePackages,
    packagesById: Object.fromEntries(availablePackages.map((pkg) => [pkg.identifier, pkg])),
  };
}

const price = (amountMicros, currency = "USD") => ({
  amountMicros,
  currency,
  formattedPrice: `${currency} ${amountMicros / 1e6}`,
});
const standard = offering("themes", [price(3000000), price(2000000), price(3000000, "EUR")]);
const member = offering("themes_plus", [price(2000000), price(2000000), price(2000000)]);

function fixture({ present = async () => {}, getCustomerInfo = async () => ({}) } = {}) {
  const configured = [];
  const bridge = createBridge({
    configure(config) {
      const instance = {
        config,
        closed: false,
        close() { this.closed = true; },
        getCustomerInfo,
        async getOfferings() {
          return { all: { themes: standard, themes_plus: member }, current: standard };
        },
        presentPaywall: present,
      };
      configured.push(instance);
      return instance;
    },
    cancelledCode: 1,
    pendingCode: 20,
    document: {
      body: { append() {} },
      createElement: () => ({
        append() {},
        remove() {},
        replaceChildren() {},
        setAttribute() {},
        addEventListener() {},
        showModal() { this.open = true; },
        close() { this.open = false; },
      }),
    },
  });
  return { bridge, configured };
}

for (const offeringId of ["themes", "themes_plus"]) {
  for (let mask = 0; mask < 8; mask++) {
    const ownedThemeIds = themeIds.filter((_, index) => mask & (1 << index));
    const unowned = themeIds.filter((id) => !ownedThemeIds.includes(id));
    test(`${offeringId}: packages ${ownedThemeIds.join(",") || "none"} already owned`, async () => {
      let opened;
      const { bridge } = fixture({
        present: async (params) => {
          opened = params;
          throw { errorCode: 1 };
        },
      });
      bridge.configure("rcb_sb_test", "account-a");
      assert.equal(JSON.parse(await bridge.present({ ...request, offeringId, ownedThemeIds })).status, "dismissed");
      if (!unowned.length) {
        assert.equal(opened, undefined);
        return;
      }
      const original = offeringId === "themes" ? standard : member;
      assert.equal(opened.offering.identifier, offeringId);
      assert.deepEqual(Object.keys(opened.offering.packagesById), unowned);
      assert.deepEqual(opened.offering.availablePackages, unowned.map((id) => original.packagesById[id]));
      for (const id of themeIds) {
        assert.deepEqual(opened.customVariables[`theme_${id}_owned`], {
          type: "boolean",
          value: ownedThemeIds.includes(id),
        });
      }
      if (offeringId === "themes_plus" && unowned.includes("blueprint")) {
        assert.deepEqual(opened.customVariables.theme_blueprint_regular_price, { type: "string", value: "USD 3" });
        assert.equal(opened.customVariables.theme_blueprint_has_savings.value, true);
      }
      for (const id of ["constellation", "knot"]) {
        assert.equal(opened.customVariables[`theme_${id}_has_savings`]?.value ?? false, false);
      }
    });
  }
}

test("closing the paywall or switching accounts cannot apply a late result", async () => {
  let finish;
  let mounted;
  const mounting = new Promise((resolve) => { mounted = resolve; });
  const { bridge, configured } = fixture({
    present: () => new Promise((resolve) => { finish = resolve; mounted(); }),
  });
  bridge.configure("rcb_sb_test", "account-a");
  const first = bridge.present(request);
  await mounting;
  bridge.configure("rcb_sb_test", "account-b");
  assert.equal(configured[0].closed, true);
  assert.equal(configured[1].config.appUserId, "account-b");
  assert.equal(JSON.parse(await first).status, "dismissed");
  finish({ selectedPackage: member.packagesById.blueprint });
});

test("eligibility changes wait for checkout cancellation before replacing a paywall", async () => {
  let mounted;
  const mounting = new Promise((resolve) => { mounted = resolve; });
  const { bridge } = fixture({
    present: (params) => {
      params.listener.onPurchaseStarted(member.packagesById.knot);
      mounted(params);
      return new Promise(() => {});
    },
  });
  bridge.configure("rcb_sb_test", "account-a");
  const result = bridge.present(request);
  const { listener, htmlTarget } = await mounting;
  assert.equal(htmlTarget.inert, true);
  bridge.invalidate(request.id);
  const pending = Symbol();
  assert.equal(await Promise.race([result, Promise.resolve(pending)]), pending);
  listener.onPurchaseCancelled();
  assert.equal(htmlTarget.inert, false);
  assert.equal(JSON.parse(await result).status, "dismissed");
});

test("grace dates and management URLs survive conversion from the Web SDK", async () => {
  const date = new Date("2026-01-01T00:00:00Z");
  const graceEnd = new Date("2026-01-04T00:00:00Z");
  const { bridge } = fixture({ getCustomerInfo: async () => ({
    entitlements: {
      all: { plus: { store: "rc_billing", periodType: "normal", expirationDate: date } },
      active: {},
    },
    activeSubscriptions: new Set(["monthly"]),
    nonSubscriptionTransactions: [],
    firstSeenDate: date,
    requestDate: date,
    allPurchaseDatesByProduct: { monthly: date },
    allExpirationDatesByProduct: { monthly: date },
    subscriptionsByProductIdentifier: {
      monthly: {
        store: "rc_billing",
        periodType: "normal",
        gracePeriodExpiresDate: graceEnd,
        managementURL: "https://billing.revenuecat.com/portal",
      },
    },
  }) });
  bridge.configure("rcb_sb_test", "account-a");
  const info = JSON.parse(await bridge.customerInfo());
  assert.deepEqual(info.activeSubscriptions, ["monthly"]);
  assert.equal(info.entitlements.all.plus.store, "RC_BILLING");
  assert.equal(info.entitlements.all.plus.expirationDate, date.toISOString());
  assert.equal(info.subscriptionsByProductIdentifier.monthly.gracePeriodExpiresDate, graceEnd.toISOString());
  assert.equal(info.subscriptionsByProductIdentifier.monthly.managementURL, "https://billing.revenuecat.com/portal");
});
