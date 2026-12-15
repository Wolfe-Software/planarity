import { ErrorCode, Purchases } from "@revenuecat/purchases-js";
import { createBridge } from "./bridge.mjs";

globalThis.planarityRevenueCat = createBridge({
  configure: (config) => Purchases.configure(config),
  cancelledCode: ErrorCode.UserCancelledError,
  pendingCode: ErrorCode.PaymentPendingError,
  document: globalThis.document,
});
