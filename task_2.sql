BEGIN;
	WITH total_orders AS (
		SELECT order_id, SUM(unit_price) AS total
		FROM order_items
		WHERE order_id IN (1, 4)
		GROUP BY order_id
	)
	UPDATE orders 
	SET total = (
		SELECT total 
		FROM total_orders
		WHERE total_orders.order_id = orders.id
	)
	WHERE orders.id IN (SELECT order_id FROM total_orders);


	UPDATE order_items
	SET quantity = 2
	WHERE product_name = 'Phone' AND order_id = (
		SELECT id
		FROM orders
		WHERE customer_id = (
			SELECT id
			FROM customers
			WHERE name = 'Bob Smith'
		)
		LIMIT 1
	);
COMMIT;
