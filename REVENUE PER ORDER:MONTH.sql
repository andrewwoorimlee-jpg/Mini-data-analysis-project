SELECT
	o.order_id,
    o.order_date,
    SUM(p.price * oi.quantity) AS order_revenue
FROM orders o
JOIN order_items oi 
	USING(order_id)
JOIN products p
	USING(product_id)
GROUP BY o.order_id, o.order_date;

SELECT
	DATE_FORMAT(o.order_date, '%Y-%m') AS month,
    SUM(p.price * oi.quantity) AS monthly_revenue
FROM orders o
JOIN order_items oi
	USING(order_id)
JOIN products p
	USING(product_id)
GROUP BY month
ORDER BY month;