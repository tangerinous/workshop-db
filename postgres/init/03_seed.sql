SET synchronous_commit = off;

-- USERS (5k)
INSERT INTO users (email, created_at)
SELECT
  'user_' || g || '@mail.com',
  now() - (random() * interval '365 days')
FROM generate_series(1, 5000) g;

-- ORDERS (50k)
INSERT INTO orders (user_id, status, total_amount, created_at)
SELECT
  (random() * 5000)::int + 1,
  CASE
    WHEN random() < 0.7 THEN 'PAID'
    WHEN random() < 0.9 THEN 'CREATED'
    ELSE 'CANCELLED'
  END,
  round((random() * 500)::numeric, 2),
  now() - (random() * interval '90 days')
FROM generate_series(1, 50000);

-- ORDER ITEMS (~2–3 per order)
INSERT INTO order_items (order_id, product_id, price, qty)
SELECT
  o.id,
  (random() * 100)::int + 1,
  round((random() * 100)::numeric, 2),
  (random() * 3)::int + 1
FROM orders o,
     generate_series(1, (random() * 3)::int + 1);

-- ORDER EVENTS (~2 per order)
INSERT INTO order_events (order_id, old_status, new_status, changed_at)
SELECT
  o.id,
  'CREATED',
  o.status,
  o.created_at + interval '1 hour'
FROM orders o
WHERE o.status <> 'CREATED';
