SELECT
	c.customer_id,
    c.name
FROM customers c
LEFT JOIN orders o
	USING(customer_id)
WHERE o.order_id IS NULL;