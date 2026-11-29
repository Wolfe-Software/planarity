# Firestore rules deployment — 2026-10-06

## Deployment

- Project: `planarity-xyz`
- Database: `(default)`, Standard edition, `nam5`
- Firebase CLI: `15.32.1`
- Release: `projects/planarity-xyz/releases/cloud.firestore`
- Published at: **2026-10-06 18:51:41.807716 UTC**
- Scope: Firestore rules only. The published web app remained **1.3.0+3**.

Command:

```sh
npx -y firebase-tools@latest deploy \
  --only firestore:rules \
  --project planarity-xyz \
  --config firebase.json
```

Production was exported before deployment and matched the repository's previous
rules exactly. The candidate differed only by adding optional `app_version` to
the user-document allowlist, validating a nonempty string of at most 64 characters,
and invoking that validation from `validUserDocument`.

## Production references

| | Before deployment | After deployment |
|---|---|---|
| Ruleset ID | `4ed4bc0a-211d-41bd-bf0e-cfb371493ee9` | `b4d8263a-7a4d-431e-8f6d-96fea74c8a53` |
| Source | `production-before.rules` | `production-after.rules` |
| Metadata | `production-before.json` | `production-after.json` |
| SHA-256 | `3cbcf6e70d0e648790db4e3676b66362548012ae3cf842fb4f5dafe1f70082a4` | `6f0a1054c59442fc6b72954de2f0857817bc4a3a61adebae2ed4385745a15e82` |

The active production release was checked immediately before deployment. After
deployment, its source was fetched independently and matched the tested local
`firestore.rules` byte-for-byte.

## Verification

- **7/7 emulator compatibility/security tests passed**, using the exact candidate
  and `demo-planarity`. The Firebase deployment also compiled the rules successfully.
- **7/7 authenticated production SDK checks passed**: legacy profile creation,
  sign-out/sign-in and profile loading, progress and display-name updates, version
  recording and downgrade, legacy updates on a versioned document, reciprocal
  friend add/remove, and denial of invalid/non-owner metadata writes.
- **4/4 published-app browser checks passed** at `https://play.planarity.xyz/`,
  confirmed to serve version **1.3.0+3**: sign-in/profile loading, display-name
  save/reload, reciprocal friend addition, and reciprocal friend removal.
- The legacy browser app preserved an existing valid `app_version` field, and
  its saved profile/friend data was verified independently through server reads.
- No browser `permission-denied` errors were observed during the passing run.
- All disposable Firebase Auth accounts and their Firestore profiles were
  deleted. No existing player documents were modified.

Evidence (disposable test account IDs are redacted):

- `smoke-results.json`: authenticated production SDK results and cleanup.
- `published-app-smoke-attempt-4.json`: successful published-app browser results,
  independent data verification, and cleanup.
- `published-app-smoke-results.json` and attempts 2–3 preserve earlier automation
  diagnostics. These failures were caused by Flutter semantic input focus and
  asynchronous profile loading in the test harness; they were resolved without
  changing the app or rules. Cleanup succeeded on every attempt.

Game-progress writes were checked through the authenticated SDK using legacy
fields; an actual graph solve was not performed in the browser smoke test.

## Rollback reference

The previous production source is retained in `production-before.rules`, with its
immutable ruleset reference in `production-before.json`. Restore that source using
the Firebase Console or a rules-only CLI configuration if rollback is required
before any 1.4/versioned documents exist.

If any real user documents contain `app_version`, a rollback must continue to
allow that optional field. Restoring the previous strict allowlist unchanged can
reject subsequent updates to those documents. No rollback was needed here.
