CREATE DATABASE retail_sales_db;
USE retail_sales_db;

CREATE TABLE customer_transactions (
    invoice_no VARCHAR(20),
    customer_id VARCHAR(20),
    gender VARCHAR(10),
    age INT,
    category VARCHAR(50),
    quantity INT,
    price DECIMAL(10,2),
    payment_method VARCHAR(30),
    invoice_date VARCHAR(20),
    shopping_mall VARCHAR(100)
);

SHOW TABLES;

DESCRIBE customer_transactions;