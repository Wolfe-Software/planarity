const responseHeaders = {'Cache-Control': 'no-store'};

function json(status, body, headers = {}) {
  return Response.json(body, {status, headers: {...responseHeaders, ...headers}});
}

function entitlementAccess(entitlement, now) {
  if (entitlement?.expires_date === null) return {active: true, expires: null};

  const expires = [entitlement?.expires_date, entitlement?.grace_period_expires_date]
    .filter((date) => Date.parse(date) > now)
    .sort((first, second) => Date.parse(second) - Date.parse(first))[0];
  return {active: Boolean(expires), expires: expires ?? null};
}

function plusBillingDetails(entitlement, subscriptions, now) {
  const product = entitlement?.product_identifier;
  const subscription = typeof product === 'string' ? subscriptions?.[product] : null;
  if (!subscription || typeof subscription.store !== 'string') return undefined;

  const appStore = subscription.store === 'app_store' || subscription.store === 'mac_app_store';
  if (['', 'unknown', 'unknown_store'].includes(subscription.store)) return undefined;
  if (!appStore || entitlement.expires_date === null ||
      subscription.ownership_type === 'FAMILY_SHARED') {
    return {appStoreManaged: false, state: 'unknown'};
  }
  if (subscription.ownership_type !== 'PURCHASED') return undefined;

  const appStoreManaged = true;
  if (Date.parse(subscription.billing_issues_detected_at) > 0 ||
      Date.parse(entitlement.grace_period_expires_date) > now ||
      Date.parse(subscription.grace_period_expires_date) > now) {
    return {appStoreManaged, state: 'billingIssue'};
  }

  // Only the current store period can be displayed as a billing date.
  const periodEnd = subscription.expires_date;
  const end = Date.parse(periodEnd);
  const unsubscribe = subscription.unsubscribe_detected_at;
  if (typeof periodEnd !== 'string' || !(end > now) ||
      end !== Date.parse(entitlement.expires_date) ||
      subscription.billing_issues_detected_at !== null || subscription.refunded_at !== null ||
      !['normal', 'intro', 'trial'].includes(subscription.period_type)) {
    return {appStoreManaged, state: 'unknown'};
  }
  if (unsubscribe === null) return {appStoreManaged, state: 'renews', periodEnd};
  if (Date.parse(unsubscribe) > 0) return {appStoreManaged, state: 'ends', periodEnd};
  return {appStoreManaged, state: 'unknown'};
}

export default {
  async fetch(request) {
    if (request.method !== 'GET') {
      return json(405, {error: 'method not allowed'}, {Allow: 'GET'});
    }
    const token = /^Bearer (\S+)$/i.exec(request.headers.get('Authorization') ?? '')?.[1];
    if (!token) return json(401, {error: 'sign in required'});

    const firebaseKey = process.env.FIREBASE_WEB_API_KEY;
    const revenueCatKey = process.env.REVENUECAT_API_KEY;
    if (!firebaseKey || !revenueCatKey) {
      return json(503, {error: 'entitlements unavailable'});
    }

    try {
      const lookup = new URL('https://identitytoolkit.googleapis.com/v1/accounts:lookup');
      lookup.searchParams.set('key', firebaseKey);
      const auth = await fetch(lookup, {
        method: 'POST',
        headers: {'Content-Type': 'application/json'},
        body: JSON.stringify({idToken: token}),
        signal: AbortSignal.timeout(5000),
      });
      if (auth.status === 400 || auth.status === 401) {
        return json(401, {error: 'sign in required'});
      }
      if (!auth.ok) return json(503, {error: 'entitlements unavailable'});
      const user = (await auth.json()).users?.[0];
      if (!user?.localId || user.disabled) {
        return json(401, {error: 'sign in required'});
      }

      const uid = encodeURIComponent(user.localId);
      const customer = await fetch(`https://api.revenuecat.com/v1/subscribers/${uid}`, {
        headers: {Authorization: `Bearer ${revenueCatKey}`, Accept: 'application/json'},
        signal: AbortSignal.timeout(5000),
      });
      if (!customer.ok) return json(503, {error: 'entitlements unavailable'});
      const subscriber = (await customer.json()).subscriber;
      const entitlements = subscriber?.entitlements;
      if (!entitlements) return json(503, {error: 'entitlements unavailable'});

      const now = Date.now();
      const plus = entitlementAccess(entitlements.plus, now);
      const plusBilling = plus.active
        ? plusBillingDetails(entitlements.plus, subscriber.subscriptions, now)
        : undefined;
      return json(200, {
        plus: plus.active,
        plusExpires: plus.expires,
        plusBilling,
        blueprint: entitlementAccess(entitlements.theme_blueprint, now).active,
        constellation: entitlementAccess(entitlements.theme_constellation, now).active,
        knot: entitlementAccess(entitlements.theme_knot, now).active,
      });
    } catch {
      return json(503, {error: 'entitlements unavailable'});
    }
  },
};
