USE sales_management;

-- VIEW: reusable order summary
CREATE OR REPLACE VIEW vw_order_summary AS
SELECT o.order_id, o.order_date, o.order_status,
       c.full_name AS customer_name,
       COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS order_total
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
LEFT JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY o.order_id, o.order_date, o.order_status, c.full_name;

-- Query the view
SELECT * FROM vw_order_summary ORDER BY order_date DESC;

-- CTE: rank customers by total non-cancelled order value
WITH customer_spend AS (
    SELECT c.customer_id, c.full_name,
           SUM(oi.quantity * oi.unit_price) AS total_spent
    FROM customers c
    JOIN orders o ON o.customer_id = c.customer_id
    JOIN order_items oi ON oi.order_id = o.order_id
    WHERE o.order_status <> 'CANCELLED'
    GROUP BY c.customer_id, c.full_name
)
SELECT customer_id, full_name, total_spent,
       DENSE_RANK() OVER (ORDER BY total_spent DESC) AS spending_rank
FROM customer_spend;

-- Stored procedure: retrieve orders for a customer
DELIMITER //
CREATE PROCEDURE GetCustomerOrders(IN p_customer_id INT)
BEGIN
    SELECT order_id, order_date, order_status
    FROM orders
    WHERE customer_id = p_customer_id
    ORDER BY order_date DESC;
END //
DELIMITER ;

-- Example call
CALL GetCustomerOrders(1);

-- Trigger: prevent an order item from exceeding available stock.
-- This is a validation example; a production inventory workflow should
-- also deduct stock transactionally and handle concurrent purchases.
DELIMITER //
CREATE TRIGGER trg_check_stock_before_order_item
BEFORE INSERT ON order_items
FOR EACH ROW
BEGIN
    DECLARE available_stock INT;
    SELECT stock_quantity INTO available_stock
    FROM products
    WHERE product_id = NEW.product_id
    FOR UPDATE;

    IF available_stock IS NULL OR available_stock < NEW.quantity THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Insufficient stock for this product';
    END IF;
END //
DELIMITER ;

-- Transaction example: demonstrate safe manual stock adjustment
START TRANSACTION;
UPDATE products
SET stock_quantity = stock_quantity - 1
WHERE product_id = 1 AND stock_quantity >= 1;
-- Check the affected row count in your SQL client before committing.
COMMIT;
