BEGIN;


INSERT INTO raw_customers (raw_customer_id, name, email, metadata, created_at) VALUES
('CUST_001','Alice Johnson','alice@example.com', '{"source":"web","loyalty":true}', '2025-01-10T09:15:00Z'),
('CUST_002','Bob Lee','bob@example.com', '{"source":"mobile_app","loyalty":false}', '2025-02-05T11:30:00Z'),
('CUST_003','Carla Gomez','carla@example.com', '{"source":"web","loyalty":false}', '2025-03-20T14:00:00Z');


INSERT INTO raw_orders (raw_order_id, raw_customer_id, amount, currency, status, details, created_at) VALUES
('ORD_1001','CUST_001', 49.99, 'USD', 'completed', '{"items":[{"sku":"SKU-AAA","qty":1}],"note":"first order"}', '2025-01-10T10:00:00Z'),
('ORD_1002','CUST_002', 19.50, 'USD', 'pending', '{"items":[{"sku":"SKU-BBB","qty":2}],"note":"gift"}', '2025-02-05T12:00:00Z'),
('ORD_1003','CUST_001', 5.00, 'USD', 'refunded', '{"items":[{"sku":"SKU-CCC","qty":1}],"reason":"return"}', '2025-02-15T08:20:00Z'),
('ORD_1004','CUST_003',120.00, 'USD', 'completed', '{"items":[{"sku":"SKU-DDD","qty":3}],"note":"bulk"}', '2025-03-20T15:45:00Z'),
('ORD_1005','CUST_002', 7.25, 'USD', 'completed', '{"items":[{"sku":"SKU-EEE","qty":1}],"note":"promo"}', '2025-04-01T09:00:00Z');


COMMIT;