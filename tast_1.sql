BEGIN;
	WITH inserted_customer AS (
		INSERT INTO customers (name, email) 
		VALUES ('Diana Price', 'diana@example.com') 
		RETURNING id
	),

	inserted_order AS (
		INSERT INTO orders (customer_id, order_date, total)
		SELECT id, '2023-10-10', 0.00
		FROM inserted_customer
		RETURNING id
	)
	
	INSERT INTO order_items (order_id, product_name, quantity, unit_price) 
	SELECT id, 'Headphones', 1, 150.00
	FROM inserted_order
	UNION ALL
	SELECT id, 'Charger', 2, 20.00
	FROM inserted_order;
COMMIT;
