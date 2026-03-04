START TRANSACTION;
	DELETE FROM order_items
	WHERE product_name = 'Book' AND order_id = 2;

	DELETE FROM customers
	WHERE id = 3;
	 	
	DO $$
	BEGIN	
		DELETE FROM customers
		WHERE id = 10;
	EXCEPTION WHEN OTHERS
	THEN
		RAISE NOTICE 'Failed to delete client.';
	END;
	$$;
COMMIT;
