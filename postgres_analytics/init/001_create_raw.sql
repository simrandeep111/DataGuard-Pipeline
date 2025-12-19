BEGIN;


CREATE TABLE IF NOT EXISTS raw_customers (
id SERIAL PRIMARY KEY,
raw_customer_id TEXT NOT NULL UNIQUE,
name TEXT,
email TEXT,
metadata JSONB,
created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);


CREATE INDEX IF NOT EXISTS idx_raw_customers_raw_customer_id ON raw_customers (raw_customer_id);


CREATE TABLE IF NOT EXISTS raw_orders (
id SERIAL PRIMARY KEY,
raw_order_id TEXT NOT NULL UNIQUE,
raw_customer_id TEXT,
amount NUMERIC(10,2),
currency VARCHAR(3) DEFAULT 'USD',
status TEXT,
details JSONB,
created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);


CREATE INDEX IF NOT EXISTS idx_raw_orders_raw_customer_id ON raw_orders (raw_customer_id);
CREATE INDEX IF NOT EXISTS idx_raw_orders_raw_order_id ON raw_orders (raw_order_id);


COMMIT;