USE sales_management;

-- 1. List all customers
SELECT * FROM customers ORDER BY full_name;

-- 2. Show each order with the customer who placed it
SELECT o.order_id, c.full_name, o.order_date, o.order_status
FROM orders o
INNER JOIN customers c ON c.customer_id = o.customer_id
ORDER BY o.order_date;

-- 3. Calculate the total value of each order
SELECT o.order_id,
       SUM(oi.quantity * oi.unit_price) AS order_total
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY o.order_id
ORDER BY order_total DESC;

-- 4. Find the top 5 customers by order value (excluding cancelled orders)
SELECT c.customer_id, c.full_name,
       SUM(oi.quantity * oi.unit_price) AS total_spent
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.order_status <> 'CANCELLED'
GROUP BY c.customer_id, c.full_name
ORDER BY total_spent DESC
LIMIT 5;

-- 5. Monthly sales revenue from non-cancelled orders
SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
       SUM(oi.quantity * oi.unit_price) AS revenue
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.order_status <> 'CANCELLED'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY sales_month;

-- 6. Products with stock below 10
SELECT product_name, stock_quantity
FROM products
WHERE stock_quantity < 10
ORDER BY stock_quantity;

-- 7. Products that have never been ordered
SELECT p.product_id, p.product_name
FROM products p
LEFT JOIN order_items oi ON oi.product_id = p.product_id
WHERE oi.product_id IS NULL;

-- 8. Customers who have never placed an order
SELECT c.customer_id, c.full_name
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL;

-- 9. Revenue by product category
SELECT cat.category_name,
       SUM(oi.quantity * oi.unit_price) AS category_revenue
FROM categories cat
JOIN products p ON p.category_id = cat.category_id
JOIN order_items oi ON oi.product_id = p.product_id
JOIN orders o ON o.order_id = oi.order_id
WHERE o.order_status <> 'CANCELLED'
GROUP BY cat.category_id, cat.category_name
ORDER BY category_revenue DESC;

-- 10. Average order value
SELECT AVG(order_total) AS average_order_value
FROM (
    SELECT o.order_id, SUM(oi.quantity * oi.unit_price) AS order_total
    FROM orders o
    JOIN order_items oi ON oi.order_id = o.order_id
    WHERE o.order_status <> 'CANCELLED'
    GROUP BY o.order_id
) AS order_totals;

-- 11. Orders with a total greater than 5,000
SELECT o.order_id, SUM(oi.quantity * oi.unit_price) AS order_total
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY o.order_id
HAVING order_total > 5000;

-- 12. Count orders by status
SELECT order_status, COUNT(*) AS order_count
FROM orders
GROUP BY order_status
ORDER BY order_count DESC;

-- 13. Successful payments by payment method
SELECT payment_method, COUNT(*) AS successful_transactions,
       SUM(amount) AS collected_amount
FROM payments
WHERE payment_status = 'SUCCESS'
GROUP BY payment_method;

-- 14. Customers with more than one order
SELECT c.customer_id, c.full_name, COUNT(o.order_id) AS order_count
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.full_name
HAVING COUNT(o.order_id) > 1;

-- 15. Products priced above the average product price
SELECT product_name, unit_price
FROM products
WHERE unit_price > (SELECT AVG(unit_price) FROM products)
ORDER BY unit_price DESC;
