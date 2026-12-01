-- Overall compliance: <=10, delivered-only denominator
SELECT ROUND(SUM(within_sla)*100.0/COUNT(delivery_minutes),2) AS compliance_pct FROM orders;
-- Strict <10 comparison
SELECT ROUND(COUNT(*)*100.0/(SELECT COUNT(delivery_minutes) FROM orders),2) AS strict_pct
FROM orders WHERE delivery_minutes<10;
-- Compliance by city
SELECT ds.city,ROUND(SUM(o.within_sla)*100.0/COUNT(o.delivery_minutes),2) compliance_pct
FROM orders o INNER JOIN dark_stores ds ON o.store_id=ds.store_id
WHERE o.status='Delivered' GROUP BY ds.city;
-- Compliance by cluster
SELECT ds.cluster,ROUND(SUM(o.within_sla)*100.0/COUNT(o.delivery_minutes),2) compliance_pct
FROM orders o INNER JOIN dark_stores ds ON o.store_id=ds.store_id
WHERE o.status='Delivered' GROUP BY ds.cluster ORDER BY compliance_pct;
-- Compliance by hour band
SELECT h.band,ROUND(SUM(o.within_sla)*100.0/COUNT(o.delivery_minutes),2) compliance_pct
FROM orders o INNER JOIN hour_bands h ON STRFTIME('%H',o.order_ts)=h.hour_text
WHERE o.status='Delivered' GROUP BY h.band ORDER BY compliance_pct;
-- Compliance by category; >1000 delivered orders only
SELECT category,COUNT(delivery_minutes) delivered_orders,
ROUND(SUM(within_sla)*100.0/COUNT(delivery_minutes),2) compliance_pct
FROM orders WHERE status='Delivered' GROUP BY category
HAVING COUNT(delivery_minutes)>1000 ORDER BY compliance_pct;
-- Left join retains stores with no orders
SELECT ds.store_id,ds.store_name,COUNT(o.order_id) orders_handled
FROM dark_stores ds LEFT JOIN orders o ON ds.store_id=o.store_id
GROUP BY ds.store_id,ds.store_name ORDER BY orders_handled,ds.store_id;
