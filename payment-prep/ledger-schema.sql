-- Draft for isolated testing only. Not a production migration.
BEGIN;
CREATE TABLE payment_orders (
  order_id uuid PRIMARY KEY,
  provider_bill_id text UNIQUE,
  product_code text NOT NULL CHECK (product_code = 'START'),
  amount_minor bigint NOT NULL CHECK (amount_minor = 39900),
  currency text NOT NULL CHECK (currency = 'SAR'),
  created_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE payment_receipts (
  provider_transaction_id text PRIMARY KEY,
  order_id uuid NOT NULL UNIQUE REFERENCES payment_orders(order_id),
  amount_minor bigint NOT NULL CHECK (amount_minor = 39900),
  currency text NOT NULL CHECK (currency = 'SAR'),
  received_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE payment_settlement_events (
  event_id uuid PRIMARY KEY,
  provider_transaction_id text NOT NULL REFERENCES payment_receipts(provider_transaction_id),
  source_reference text NOT NULL UNIQUE,
  recorded_at timestamptz NOT NULL DEFAULT now()
);
COMMIT;
-- Application transaction, access controls, reconciliation and backup tests required before deployment.
