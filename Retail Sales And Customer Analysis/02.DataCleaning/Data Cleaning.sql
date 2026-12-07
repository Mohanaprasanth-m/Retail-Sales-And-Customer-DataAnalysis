-- Checing a null values in every column
SELECT
    COUNT(*) AS total_records,
    SUM(CASE WHEN invoice_no IS NULL THEN 1 ELSE 0 END) AS null_invoice,
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS null_customer,
    SUM(CASE WHEN gender IS NULL THEN 1 ELSE 0 END) AS null_gender,
    SUM(CASE WHEN age IS NULL THEN 1 ELSE 0 END) AS null_age,
    SUM(CASE WHEN category IS NULL THEN 1 ELSE 0 END) AS null_category,
    SUM(CASE WHEN quantity IS NULL THEN 1 ELSE 0 END) AS null_quantity,
    SUM(CASE WHEN price IS NULL THEN 1 ELSE 0 END) AS null_price,
    SUM(CASE WHEN payment_method IS NULL THEN 1 ELSE 0 END) AS null_payment,
    SUM(CASE WHEN invoice_date IS NULL THEN 1 ELSE 0 END) AS null_date,
    SUM(CASE WHEN shopping_mall IS NULL THEN 1 ELSE 0 END) AS null_mall
FROM customer_transactions;

-- Check Duplicates in evry column
SELECT COUNT(*) AS duplicate_rows
FROM (
    SELECT invoice_no, customer_id, gender, age,
           category, quantity, price, payment_method,
           invoice_date, shopping_mall
    FROM customer_transactions
    GROUP BY invoice_no, customer_id, gender, age,
             category, quantity, price, payment_method,
             invoice_date, shopping_mall
    HAVING COUNT(*) > 1
) AS duplicates;

-- Check Invalid Values in Age , Quantity , Price
SELECT *
FROM customer_transactions
WHERE age < 18
   OR age > 100
   OR quantity <= 0
   OR price <= 0;

-- Check inconsistent text values in every categorical column
SELECT DISTINCT gender
FROM customer_transactions;

SELECT DISTINCT category
FROM customer_transactions;

SELECT DISTINCT payment_method
FROM customer_transactions;

SELECT DISTINCT shopping_mall
FROM customer_transactions;

-- Check for a blank string 
SELECT *
FROM customer_transactions
WHERE TRIM(gender) = ''
   OR TRIM(category) = ''
   OR TRIM(payment_method) = ''
   OR TRIM(shopping_mall) = '';
   
-- Check whether its convert date to string
SELECT invoice_date,
STR_TO_DATE(invoice_date, '%d-%m-%Y') AS converted_date
FROM customer_transactions
LIMIT 10;

-- Find invalid dates 
SELECT *
FROM customer_transactions
WHERE STR_TO_DATE(invoice_date, '%d-%m-%Y') IS NULL;


