import { after, before, beforeEach, test } from 'node:test';
import { readFileSync } from 'node:fs';
import { initializeTestEnvironment, assertFails, assertSucceeds } from '@firebase/rules-unit-testing';
import { doc, setDoc, updateDoc, deleteField, arrayUnion } from 'firebase/firestore';

const profile = {
  displayName: 'Ada', currentLevel: 1, friends: [], lastPlayed: '',
  lifetimeScore: 0, locked: false, score: 0,
};
let environment;
before(async () => {
  environment = await initializeTestEnvironment({
    projectId: 'demo-planarity',
    firestore: { rules: readFileSync(new URL('../../firestore.rules', import.meta.url), 'utf8') },
  });
});
beforeEach(async () => environment.clearFirestore());
after(async () => environment?.cleanup());
const user = (uid = 'ada') => doc(environment.authenticatedContext(uid).firestore(), 'users', 'ada');

test('legacy clients can create and update documents without app_version', async () => {
  await assertSucceeds(setDoc(user(), profile));
  await assertSucceeds(updateDoc(user(), { score: 15 }));
});
test('owners can create with a version and later record an older client', async () => {
  await assertSucceeds(setDoc(user(), { ...profile, app_version: '1.4.0' }));
  await assertSucceeds(updateDoc(user(), { app_version: '1.3.0' }));
  await assertSucceeds(updateDoc(user(), { score: 20 }));
});
test('new metadata can be merged into an existing legacy document', async () => {
  await assertSucceeds(setDoc(user(), profile));
  await assertSucceeds(updateDoc(user(), { app_version: '1.4.0' }));
});
test('invalid versions fail both create and update validation', async () => {
  for (const value of [null, 14, true, '', 'x'.repeat(65), [], {}]) {
    await assertFails(setDoc(user(), { ...profile, app_version: value }));
  }
  await assertSucceeds(setDoc(user(), profile));
  for (const value of [null, 14, true, '', 'x'.repeat(65), [], {}]) {
    await assertFails(updateDoc(user(), { app_version: value }));
  }
});
test('non-owners and unauthenticated clients cannot record versions', async () => {
  await assertSucceeds(setDoc(user(), { ...profile, app_version: '1.4.0' }));
  await assertFails(updateDoc(user('grace'), { app_version: '2.0.0' }));
  await assertFails(updateDoc(doc(environment.unauthenticatedContext().firestore(), 'users', 'ada'), { app_version: '2.0.0' }));
});
test('friend updates preserve metadata and cannot piggyback version changes', async () => {
  await assertSucceeds(setDoc(user(), { ...profile, app_version: '1.4.0' }));
  await assertFails(updateDoc(user('grace'), { friends: arrayUnion('grace'), app_version: '2.0.0' }));
  await assertSucceeds(updateDoc(user('grace'), { friends: arrayUnion('grace') }));
});
test('metadata cannot bypass required fields or the strict schema', async () => {
  await assertSucceeds(setDoc(user(), { ...profile, app_version: '1.4.0' }));
  await assertFails(updateDoc(user(), { score: deleteField(), app_version: '2.0.0' }));
  await assertFails(updateDoc(user(), { isAdmin: true, app_version: '2.0.0' }));
});
