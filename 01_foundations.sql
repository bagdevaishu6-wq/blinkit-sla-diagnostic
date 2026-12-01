-- (a) WHERE: stores in Mumbai
SELECT * FROM dark_stores WHERE city='Mumbai';
-- (b) DISTINCT: clusters
SELECT DISTINCT cluster FROM dark_stores ORDER BY cluster;
-- (c) LIKE: store names beginning with Powai
SELECT * FROM dark_stores WHERE store_name LIKE 'Powai%';
-- (d) Five slowest delivered orders; ties by order_id
SELECT order_id,delivery_minutes FROM orders WHERE delivery_minutes IS NOT NULL
ORDER BY delivery_minutes DESC,order_id ASC LIMIT 5;
-- (e) Delivered orders taking 11–15 minutes inclusive
SELECT * FROM orders WHERE status='Delivered' AND delivery_minutes BETWEEN 11 AND 15;
-- (f) Orders without delivery time
SELECT * FROM orders WHERE delivery_minutes IS NULL;
-- (g) Temporary calculated column
SELECT order_id,delivery_minutes,delivery_minutes-10 AS minutes_over_sla
FROM orders WHERE status='Delivered';
