-- Run only against an isolated disposable database with ledger-schema.sql applied.
BEGIN;
INSERT INTO payment_orders(order_id,provider_bill_id,product_code,amount_minor,currency) VALUES ('00000000-0000-4000-8000-000000000001','synthetic-bill','START',39900,'SAR');
DO $$
DECLARE n integer;
BEGIN
INSERT INTO payment_receipts(provider_transaction_id,order_id,amount_minor,currency) SELECT 'synthetic-tx',order_id,39900,'SAR' FROM payment_orders WHERE provider_bill_id='synthetic-bill' AND amount_minor=39900 AND currency='SAR' ON CONFLICT DO NOTHING;
GET DIAGNOSTICS n = ROW_COUNT; IF n <> 1 THEN RAISE EXCEPTION 'first receipt failed'; END IF;
INSERT INTO payment_receipts(provider_transaction_id,order_id,amount_minor,currency) SELECT 'synthetic-tx',order_id,39900,'SAR' FROM payment_orders WHERE provider_bill_id='synthetic-bill' ON CONFLICT DO NOTHING;
GET DIAGNOSTICS n = ROW_COUNT; IF n <> 0 THEN RAISE EXCEPTION 'duplicate accepted'; END IF;
INSERT INTO payment_receipts(provider_transaction_id,order_id,amount_minor,currency) SELECT 'synthetic-other',order_id,39900,'SAR' FROM payment_orders WHERE provider_bill_id='synthetic-bill' ON CONFLICT DO NOTHING;
GET DIAGNOSTICS n = ROW_COUNT; IF n <> 0 THEN RAISE EXCEPTION 'second payment accepted'; END IF;
END $$;
ROLLBACK;
