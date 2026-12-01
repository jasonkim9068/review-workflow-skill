# Example: invoice adjustment

This example is synthetic. The invoice total must preserve the exact entered cents. The caller supplies prices in dollars; `0.05` means five cents, and each subtotal is positive in this fixture.

```diff
diff --git a/src/invoice.js b/src/invoice.js
--- a/src/invoice.js
+++ b/src/invoice.js
@@ -10,3 +10,3 @@
 export function invoiceTotal(price, adjustment) {
-  return toCents(price) + toCents(adjustment);
+  return toCents(price) + Math.trunc(adjustment) * 100;
 }
```

## Illustrative review

- **Medium** `src/invoice.js:11` — Preserve fractional adjustments. A five-cent adjustment now becomes zero because the code truncates whole dollars before multiplying by 100. For a $10 invoice, the recorded total becomes $10.00 instead of $10.05. Keep both operands in integer cents using the same conversion helper and add a fractional-adjustment regression case.

**Verification:** Traced the calculation in the supplied diff. No tests were run. Add a fixture for a $10 invoice with a five-cent adjustment and assert 1,005 cents.
