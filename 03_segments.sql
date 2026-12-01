-- Cell segmentation and rankings
WITH cells AS (
 SELECT ds.city, ds.cluster, h.band, ds.cluster || ' - ' || h.band AS cell_label,
 COUNT(o.delivery_minutes) delivered_orders, SUM(o.within_sla) within_sla_orders,
 ROUND(SUM(o.within_sla)*100.0/COUNT(o.delivery_minutes),2) compliance_pct,
 ROUND(AVG(o.delivery_minutes),2) avg_minutes
 FROM orders o JOIN dark_stores ds ON o.store_id=ds.store_id
 JOIN hour_bands h ON STRFTIME('%H',o.order_ts)=h.hour_text
 WHERE o.status='Delivered'
 GROUP BY ds.city,ds.cluster,h.band
 HAVING COUNT(o.delivery_minutes)>=150
)
SELECT city,cluster,band,cell_label,delivered_orders,within_sla_orders,
 compliance_pct,avg_minutes,
 RANK() OVER(PARTITION BY city ORDER BY compliance_pct ASC) rank_in_city,
 RANK() OVER(ORDER BY compliance_pct ASC) rank_overall
FROM cells ORDER BY rank_overall;
