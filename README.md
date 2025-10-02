📦 E-Commerce Database
📖 Overview

This repository contains an E-commerce database schema and a set of SQL views designed to demonstrate how views can be used for:

Abstraction → Hiding query complexity.

Security → Restricting access to sensitive data.

The project is suitable for students, beginners, and developers who want to learn practical SQL database design and view usage.

🗂️ Database Schema

The database includes the following main tables:

users → Stores user information.

products → Stores product details.

categories → Stores product categories.

orders → Stores order details.

order_items → Stores products linked to orders.

👀 Views Implemented
1. user_total_spending

Shows each user’s total amount spent and total number of orders.

CREATE OR REPLACE VIEW user_total_spending AS
SELECT u.user_id,
       u.username,
       SUM(o.total_amount) AS total_spent,
       COUNT(o.order_id) AS total_orders
FROM users u
JOIN orders o ON u.user_id = o.user_id
GROUP BY u.user_id, u.username;


➡️ Use Case: Managers can quickly check customer value without writing complex queries.

2. product_catalog

Provides a simplified catalog with product details and category names.

CREATE OR REPLACE VIEW product_catalog AS
SELECT p.product_id,
       p.name AS product_name,
       p.price,
       c.name AS category
FROM products p
JOIN categories c ON p.category_id = c.category_id;


➡️ Use Case: Easy for staff to browse available products without worrying about table joins.

3. user_public_info

Exposes only non-sensitive user data.

CREATE OR REPLACE VIEW user_public_info AS
SELECT user_id, username, email, created_at
FROM users;


➡️ Use Case: Provides safe access for analysts or interns by hiding password-related fields.

🚀 How to Use

Clone the repository:

git clone https://github.com/<your-username>/<your-repo-name>.git


Import the SQL schema into your MySQL/MariaDB database.

Run the SQL scripts to create views.

Query views just like normal tables:

SELECT * FROM user_total_spending WHERE total_spent > 5000;
SELECT * FROM product_catalog ORDER BY category;
SELECT * FROM user_public_info;

🛡️ Benefits of Views

🔒 Security – Restrict access to sensitive data (e.g., passwords).

🎯 Abstraction – Simplify complex queries with joins and aggregations.

🔄 Reusability – Views can be reused in multiple queries.

🛠️ Maintainability – Changes in schema don’t affect end users.
