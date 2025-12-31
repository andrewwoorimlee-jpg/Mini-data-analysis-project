SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS month,
    SUM(oi.quantity * p.price)
    - IFNULL(SUM(CASE
                WHEN r.order_item_id IS NOT NULL
                THEN oi.quantity * p.price
                ELSE 0 END),0) AS net_revenue
FROM orders o
JOIN order_items oi 
	USING(order_id)
JOIN products p 
	USING(product_id)
LEFT JOIN returns r 
	USING(order_item_id)
GROUP BY month
ORDER BY month;