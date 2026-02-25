EXPLAIN ANALYZE 
WITH total_order_items AS (
	SELECT 	order_id,
		SUM(quantity * unit_price) AS total
	FROM order_items
	GROUP BY order_id
)
SELECT 	c.name, 
	COUNT(o.customer_id) AS orders_count,
	SUM(toi.total) AS total
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.id
LEFT JOIN total_order_items toi ON toi.order_id = o.id
GROUP BY c.name
HAVING SUM(toi.total) > 500
ORDER BY total DESC;
