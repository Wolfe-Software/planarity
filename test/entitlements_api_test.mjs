import assert from 'node:assert/strict';
import test from 'node:test';

import handler from '../api/entitlements.mjs';

test('looks up only the verified account and preserves permanent theme access', async (t) => {
  process.env.FIREBASE_WEB_API_KEY = 'firebase-key';
  process.env.REVENUECAT_API_KEY = 'revenuecat-key';
  const requests = [];
  const future = new Date(Date.now() + 60_000).toISOString();
  t.mock.method(globalThis, 'fetch', async (url, init) => {
    requests.push([String(url), init]);
    if (requests.length === 1) {
      return Response.json({users: [{localId: 'verified-account'}]});
    }
    return Response.json({
      subscriber: {
        entitlements: {
          plus: {expires_date: '2020-01-01T00:00:00Z'},
          theme_blueprint: {expires_date: null},
          theme_constellation: {expires_date: null},
          theme_knot: {expires_date: '2020-01-01T00:00:00Z'},
        },
      },
    });
  });

  const request = new Request('https://planarity.xyz/api/entitlements?uid=other', {
    headers: {Authorization: 'Bearer firebase-token'},
  });
  const response = await handler.fetch(request);
  assert.equal(response.status, 200);
  assert.equal(response.headers.get('cache-control'), 'no-store');
  assert.deepEqual(JSON.parse(requests[0][1].body), {idToken: 'firebase-token'});
  assert.match(requests[1][0], /\/subscribers\/verified-account$/);
  assert.deepEqual(await response.json(), {
    plus: false, plusExpires: null, blueprint: true, constellation: true, knot: false,
  });

  requests.length = 0;
  t.mock.restoreAll();
  t.mock.method(globalThis, 'fetch', async (url) => {
    if (String(url).includes('identitytoolkit.googleapis.com')) {
      return Response.json({users: [{localId: 'verified-account'}]});
    }
    return Response.json({
      subscriber: {
        entitlements: {
          plus: {
            expires_date: '2020-01-01T00:00:00Z',
            grace_period_expires_date: future,
          },
        },
      },
    });
  });
  assert.deepEqual(await (await handler.fetch(request)).json(), {
    plus: true, plusExpires: future, blueprint: false, constellation: false, knot: false,
  });
});

test('does not contact RevenueCat for an invalid Firebase token', async (t) => {
  process.env.FIREBASE_WEB_API_KEY = 'firebase-key';
  process.env.REVENUECAT_API_KEY = 'revenuecat-key';
  const lookup = t.mock.method(globalThis, 'fetch', async () =>
    Response.json({error: {message: 'INVALID_ID_TOKEN'}}, {status: 400}),
  );
  const response = await handler.fetch(new Request('https://planarity.xyz/api/entitlements', {
    headers: {Authorization: 'Bearer invalid-token'},
  }));
  assert.equal(response.status, 401);
  assert.equal(lookup.mock.callCount(), 1);
});

test('reports billing separately from Plus access', async (t) => {
  process.env.FIREBASE_WEB_API_KEY = 'firebase-key';
  process.env.REVENUECAT_API_KEY = 'revenue-cat-key';
  const future = new Date(Date.now() + 60_000).toISOString();
  const past = '2020-01-01T00:00:00Z';
  let subscriber;
  t.mock.method(globalThis, 'fetch', async (url) =>
    String(url).includes('identitytoolkit.googleapis.com')
      ? Response.json({users: [{localId: 'verified-account'}]})
      : Response.json({subscriber}),
  );
  const request = new Request('https://planarity.xyz/api/entitlements', {
    headers: {Authorization: 'Bearer firebase-token'},
  });
  const subscription = {
    store: 'app_store', ownership_type: 'PURCHASED', period_type: 'normal',
    expires_date: future, unsubscribe_detected_at: null,
    billing_issues_detected_at: null, refunded_at: null,
  };
  const entitlement = {product_identifier: 'monthly', expires_date: future};
  for (const [name, plus, subscriptions, active, billing] of [
    ['renews', entitlement, {monthly: subscription}, true,
      {appStoreManaged: true, state: 'renews', periodEnd: future}],
    ['ends', entitlement, {monthly: {...subscription, unsubscribe_detected_at: past}}, true,
      {appStoreManaged: true, state: 'ends', periodEnd: future}],
    ['grace period', {...entitlement, expires_date: past, grace_period_expires_date: future},
      {monthly: {...subscription, expires_date: past, billing_issues_detected_at: past}}, true,
      {appStoreManaged: true, state: 'billingIssue'}],
    ['missing match', entitlement, {annual: subscription}, true, undefined],
    ['mismatched date', entitlement, {monthly: {...subscription, expires_date: past}}, true,
      {appStoreManaged: true, state: 'unknown'}],
    ['family shared', entitlement, {monthly: {...subscription, ownership_type: 'FAMILY_SHARED'}}, true,
      {appStoreManaged: false, state: 'unknown'}],
    ['promotional', {...entitlement, expires_date: null},
      {monthly: {...subscription, store: 'promotional'}}, true,
      {appStoreManaged: false, state: 'unknown'}],
    ['expired', {...entitlement, expires_date: past}, {monthly: subscription}, false, undefined],
  ]) {
    subscriber = {entitlements: {plus}, subscriptions};
    const data = await (await handler.fetch(request)).json();
    assert.equal(data.plus, active, name);
    assert.deepEqual(data.plusBilling, billing, name);
  }
});
