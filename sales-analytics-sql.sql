USE sales_project;
SELECT SUM(total_amount) AS total_revenue
FROM order_details;
SELECT COUNT(*) AS total_orders
FROM orders;
SELECT c.customer_name, SUM(od.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_details od ON o.order_id = od.order_id
GROUP BY c.customer_name
ORDER BY total_spent DESC
LIMIT 5;

SELECT p.product_name, SUM(od.quantity) AS total_sold
FROM products p
JOIN order_details od ON p.product_id = od.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC
LIMIT 5;

SELECT p.category, SUM(od.total_amount) AS revenue
FROM products p
JOIN order_details od ON p.product_id = od.product_id
GROUP BY p.category;

SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS month,
       SUM(od.total_amount) AS revenue
FROM orders o
JOIN order_details od ON o.order_id = od.order_id
GROUP BY month
ORDER BY month;

SELECT AVG(total_amount) AS avg_order_value
FROM order_details;

SELECT c.customer_name, COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name
HAVING COUNT(o.order_id) > 1;


SELECT MAX(total_amount) AS highest_order
FROM order_details;

SELECT c.customer_name,
       SUM(od.total_amount) AS total_spent,
       RANK() OVER (ORDER BY SUM(od.total_amount) DESC) AS rank_position
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_details od ON o.order_id = od.order_id
GROUP BY c.customer_name;

SELECT o.order_date, SUM(od.total_amount) AS daily_sales
FROM orders o
JOIN order_details od ON o.order_id = od.order_id
GROUP BY o.order_date
ORDER BY o.order_date;

SELECT category, product_name, total_sold
FROM (
    SELECT p.category,
           p.product_name,
           SUM(od.quantity) AS total_sold,
           RANK() OVER (PARTITION BY p.category ORDER BY SUM(od.quantity) DESC) AS rnk
    FROM products p
    JOIN order_details od ON p.product_id = od.product_id
    GROUP BY p.category, p.product_name
) ranked
WHERE rnk = 1;