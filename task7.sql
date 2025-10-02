CREATE OR REPLACE VIEW user_total_spending AS
SELECT u.user_id,
       u.username,
       SUM(o.total_amount) AS total_spent,
       COUNT(o.order_id) AS total_orders
FROM users u
JOIN orders o ON u.user_id = o.user_id
GROUP BY u.user_id, u.username;

-- SELECT * FROM user_total_spending WHERE total_spent > 5000;

CREATE OR REPLACE VIEW product_catalog AS
SELECT p.product_id, p.name AS product_name, p.price, c.name AS category
FROM products p
JOIN categories c ON p.category_id = c.category_id;

-- SELECT * FROM product_catalog;
CREATE OR REPLACE VIEW user_public_info AS
SELECT user_id, username, email, created_at
FROM users;

