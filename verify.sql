-- Run after each completed file, including the initial seed.
DO $$
BEGIN
    IF EXISTS (
        SELECT o.id
        FROM orders o LEFT JOIN order_items i ON i.order_id = o.id
        GROUP BY o.id
        HAVING o.total IS DISTINCT FROM COALESCE(SUM(i.quantity * i.unit_price), 0)
    ) THEN
        RAISE EXCEPTION 'Order total does not match its line items';
    END IF;
END $$;
