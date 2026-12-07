-- Management wants to identify the three highest-revenue product categories within every shopping mall.
WITH category_sales AS (
SELECT shopping_mall,category,
SUM(quantity * price) AS total_revenue
FROM customer_transactions
GROUP BY shopping_mall, category
),
category_ranking AS (
SELECT shopping_mall,category,total_revenue,
DENSE_RANK() OVER (
PARTITION BY shopping_mall
ORDER BY total_revenue DESC ) AS category_rank
FROM category_sales
)
SELECT *
FROM category_ranking
WHERE category_rank <= 3
ORDER BY shopping_mall, category_rank;

-- Which single product category generates the highest revenue in each mall?
WITH category_sales AS ( 
SELECT shopping_mall,category,
SUM(quantity * price) AS total_revenue
FROM customer_transactions
GROUP BY shopping_mall, category
),
ranked_categories AS (
SELECT shopping_mall,category,total_revenue,
ROW_NUMBER() OVER (
PARTITION BY shopping_mall
ORDER BY total_revenue DESC, category) AS row_num
FROM category_sales
)
SELECT shopping_mall,category,total_revenue
FROM ranked_categories
WHERE row_num = 1
ORDER BY total_revenue DESC;

-- Which shopping mall ranks first in overall sales performance?
WITH mall_sales AS (
SELECT shopping_mall,SUM(quantity * price) AS total_revenue
FROM customer_transactions
GROUP BY shopping_mall
)
SELECT shopping_mall,total_revenue,
RANK() OVER (
ORDER BY total_revenue DESC) AS revenue_rank
FROM mall_sales;

-- Which product category has the second-highest revenue?

-- Q9: Second-highest revenue category

WITH category_sales AS (
SELECT category,SUM(quantity * price) AS total_revenue
FROM customer_transactions
GROUP BY category
),
category_ranking AS (
SELECT category,total_revenue,
DENSE_RANK() OVER (
ORDER BY total_revenue DESC ) AS revenue_rank
FROM category_sales )
SELECT category,total_revenue
FROM category_ranking
WHERE revenue_rank = 2;

-- Which shopping malls generate more revenue than the average mall revenue?
WITH mall_sales AS (
SELECT shopping_mall,SUM(quantity * price) AS total_revenue
FROM customer_transactions
GROUP BY shopping_mall
)
SELECT shopping_mall,total_revenue
FROM mall_sales
WHERE total_revenue > (
SELECT AVG(total_revenue)
FROM mall_sales
)
ORDER BY total_revenue DESC;