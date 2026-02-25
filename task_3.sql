BEGIN;
	DELETE FROM order_items
	WHERE product_name = 'Book' AND order_id = 2;

	DELETE FROM customers
	WHERE id = 3;

	SAVEPOINT p1;

	DELETE FROM customers
	WHERE id = 10;

	ROLLBACK TO p1;

COMMIT;
