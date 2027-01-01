-- Draft: execute with bound parameters inside a transaction at READ COMMITTED.
-- $1 provider bill reference, $2 transaction reference, $3 amount in minor units, $4 currency.
-- Caller must authenticate and validate the provider event before invoking.
INSERT INTO payment_receipts (provider_transaction_id, order_id, amount_minor, currency)
SELECT $2, order_id, $3, $4 FROM payment_orders
WHERE provider_bill_id = $1 AND amount_minor = $3 AND currency = $4
AND length($2) BETWEEN 1 AND 256
ON CONFLICT DO NOTHING
RETURNING provider_transaction_id, order_id;
-- If no row returned, execute a separate statement in the same transaction:
-- SELECT r.provider_transaction_id, r.order_id FROM payment_receipts r
-- JOIN payment_orders o ON o.order_id = r.order_id
-- WHERE o.provider_bill_id = $1 AND r.provider_transaction_id = $2
-- AND r.amount_minor = $3 AND r.currency = $4;
-- Only an exact existing receipt is an idempotent success. Otherwise reject and investigate.
-- Acknowledge only after commit. No fulfillment side effects in this draft.
