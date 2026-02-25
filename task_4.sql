EXPLAIN ANALYZE 
SELECT 	c.name,
	COUNT(o) AS order_count,
	ROUND(AVG(o.total), 2) AS avg_total_order
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
GROUP BY c.name
ORDER BY avg_total_order;
