-- Find product categories generating revenue above 10 million
SELECT category,SUM(quantity * price) AS total_revenue
FROM customer_transactions
GROUP BY category
HAVING SUM(quantity * price) > 10000000
ORDER BY total_revenue DESC;

-- Calculate revenue and average spending by gender
SELECT gender,
COUNT(*) AS total_transactions,
SUM(quantity * price) AS total_revenue,
ROUND(AVG(quantity * price), 2) AS average_spending
FROM customer_transactions
GROUP BY gender
ORDER BY total_revenue DESC;

-- Create customer age groups using CASE WHEN
SELECT CASE
WHEN age < 25 THEN 'Young'
WHEN age BETWEEN 25 AND 40 THEN 'Adult'
WHEN age BETWEEN 41 AND 60 THEN 'Middle-aged'
ELSE 'Senior'
END AS age_group,
COUNT(*) AS total_transactions,
SUM(quantity * price) AS total_revenue,
ROUND(AVG(quantity * price), 2) AS average_spending
FROM customer_transactions
GROUP BY age_group
ORDER BY total_revenue DESC;

-- Find shopping malls with average transaction value above 3,000
SELECT shopping_mall,ROUND(AVG(quantity * price), 2) AS average_transaction_value
FROM customer_transactions
GROUP BY shopping_mall
HAVING AVG(quantity * price) > 3000
ORDER BY average_transaction_value DESC;

-- Which payment method contributes the highest revenue?
SELECT payment_method,
COUNT(*) AS total_transactions,
SUM(quantity * price) AS total_revenue,
ROUND(AVG(quantity * price), 2) AS average_transaction_value
FROM customer_transactions
GROUP BY payment_method
ORDER BY total_revenue DESC;

-- Identify product categories whose revenue is greater than the average revenue across all categories.
SELECT category,SUM(quantity * price) AS total_revenue
FROM customer_transactions
GROUP BY category
HAVING SUM(quantity * price) > 
( SELECT AVG(category_revenue) FROM ( SELECT SUM(quantity * price) AS category_revenue
FROM customer_transactions
GROUP BY category ) AS category_summary )
ORDER BY total_revenue DESC;

-- Management wants to know which product category generates the highest revenue inside each shopping mall.
SELECT shopping_mall,category,SUM(quantity * price) AS total_revenue
FROM customer_transactions
GROUP BY shopping_mall,category
ORDER BY shopping_mall,total_revenue DESC;

-- Which gender contributes more revenue within each product category?
SELECT category,
SUM(CASE
WHEN gender = 'Male' 
THEN quantity * price
ELSE 0
END) AS male_revenue,

SUM(CASE
WHEN gender = 'Female'
THEN quantity * price
ELSE 0
END) AS female_revenue,
SUM(quantity * price) AS total_revenue
FROM customer_transactions
GROUP BY category
ORDER BY total_revenue DESC;
