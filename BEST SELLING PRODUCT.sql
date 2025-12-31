SELECT
	p.product_name,
    SUM(oi.quantity) AS total_sold
FROM order_items oi
JOIN products p
	USING(product_id)
GROUP BY p.product_name
ORDER BY total_sold DESC
LIMIT 1;