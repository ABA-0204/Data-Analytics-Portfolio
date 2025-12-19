-- Check table names
SELECT * FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_TYPE='BASE TABLE';

-- Check data in each table
SELECT TOP 10 * FROM customers;
SELECT TOP 10 * FROM orders;
SELECT TOP 10 * FROM order_items;
SELECT TOP 10 * FROM products;
---ttl revenue per product
SELECT 
    p.product_id,
    p.product_category_name,
    SUM(oi.price) AS total_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_category_name
ORDER BY total_revenue DESC;
---ttl revenue per customer 
SELECT 
    c.customer_id,
    c.customer_city,
    SUM(oi.price) AS total_spent
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_city
ORDER BY total_spent DESC;
---monthly sales 
SELECT 
    FORMAT(o.order_purchase_timestamp, 'yyyy-MM') AS month,
    SUM(oi.price) AS monthly_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY FORMAT(o.order_purchase_timestamp, 'yyyy-MM')
ORDER BY month;
---TOP 10 customers by revenue
SELECT TOP 10
    c.customer_id,
    SUM(oi.price) AS total_spent
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_id
ORDER BY total_spent DESC;
---customer segmentation(high-med-low)
SELECT
    c.customer_id,
    SUM(oi.price) AS total_spent,
    CASE
        WHEN SUM(oi.price) > 1000 THEN 'High'
        WHEN SUM(oi.price) BETWEEN 500 AND 1000 THEN 'Medium'
        ELSE 'Low'
    END AS segment
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_id
ORDER BY total_spent DESC;
