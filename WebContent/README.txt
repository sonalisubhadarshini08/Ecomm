ECommerceApp - Mini project skeleton (JSP/Servlet/JDBC)

Setup steps:
1. Import this folder into Eclipse as 'Existing Dynamic Web Project' or create new Dynamic Web Project and copy files.
2. Add MySQL Connector/J JAR to project's WEB-INF/lib.
3. Create MySQL database 'ecommerce_db' and tables (users, products, orders, order_items).
4. Update DBConnection.java credentials.
5. Build and run on Tomcat.

Minimal SQL (example):
CREATE DATABASE ecommerce_db;
USE ecommerce_db;
CREATE TABLE users (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(100), email VARCHAR(100) UNIQUE, password VARCHAR(255), role VARCHAR(10));
INSERT INTO users (name,email,password,role) VALUES ('Admin','admin@shop.com','admin123','ADMIN');
CREATE TABLE products (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(100), description TEXT, price DECIMAL(10,2), image_url VARCHAR(255));
-- add sample products
