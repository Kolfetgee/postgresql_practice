BEGIN;

UPDATE order_items
SET quantity = 2
WHERE product_name = 'Phone'
AND order_id = 3;

UPDATE orders
SET total = (SELECT SUM(quantity * unit_price) FROM order_items WHERE order_id = 3)
WHERE id = 3;

COMMIT;

SELECT * FROM orders
WHERE id = 3
ORDER BY id;

SELECT * FROM order_items
WHERE product_name = 'Phone'
AND order_id = 3;
