SELECT
	c.customer_id,
    c.name,
    SUM(p.price * oi.quantity) AS lifetime_value
FROM customers c
JOIN orders o
	USING(customer_id)
JOIN order_items oi
	USING(order_id)
JOIN products p
	USING(product_id)
GROUP BY c.customer_id, c.name
ORDER BY lifetime_value DESC;