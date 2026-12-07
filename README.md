# Retail Customer & Sales Data Analysis Using SQL

## 1. Project Overview

This project focuses on analysing retail customer transaction data using MySQL to identify sales trends, customer purchasing patterns, product category performance, and shopping mall revenue.

The goal is to transform raw transaction data into meaningful business insights using SQL queries and analytical techniques.

## 2. Project Objectives

- Analyse overall retail sales performance.
- Identify the highest-revenue product categories.
- Compare sales performance across shopping malls.
- Understand purchasing patterns across gender and age groups.
- Analyse customer payment method preferences.
- Identify monthly revenue trends.
- Generate business insights and recommendations from the data.

## 3. Dataset Description

The project uses a retail customer transaction dataset containing **99,457 records** and 10 columns.

| Column | Description |
|---|---|
| invoice_no | Unique transaction invoice number |
| customer_id | Customer identification number |
| gender | Customer gender |
| age | Customer age |
| category | Product category |
| quantity | Number of items purchased |
| price | Unit price of the product |
| payment_method | Payment method used |
| invoice_date | Date of the transaction |
| shopping_mall | Shopping mall where the purchase occurred |

**Dataset period:** January 2021 – March 2023

**Note:** The currency unit is not specified in the dataset. Revenue is calculated as quantity multiplied by unit price.

## 4. Tools & Technologies

- **Database:** MySQL
- **SQL Environment:** MySQL Workbench
- **Language:** SQL
- **Version Control:** Git and GitHub

## 5. Project Workflow

### Step 1: Database Setup
- Created the `retail_sales_db` database.
- Created the `customer_transactions` table.
- Imported the retail customer CSV dataset into MySQL.
- Verified the imported record count.

### Step 2: Data Cleaning
- Checked for missing and NULL values.
- Identified duplicate records.
- Checked duplicate invoice numbers and customer IDs.
- Validated age, quantity, and price values.
- Checked categorical columns for blank values.
- Validated and converted transaction dates.

### Step 3: Basic SQL Analysis
- Calculated total transactions and revenue.
- Calculated average transaction value.
- Analysed total quantity sold.
- Identified the highest and lowest transaction values.
- Analysed revenue by product category, gender, payment method, and shopping mall.

### Step 4: Intermediate SQL Analysis
- Used GROUP BY and HAVING for business analysis.
- Analysed age groups using CASE WHEN.
- Calculated category revenue contribution percentages.
- Analysed monthly sales trends.
- Used subqueries to compare category performance.
- Performed conditional aggregation.

### Step 5: Advanced SQL Analysis
- Used Common Table Expressions (CTEs).
- Applied window functions such as ROW_NUMBER, RANK, and DENSE_RANK.
- Used LAG and LEAD to analyse monthly revenue trends.
- Calculated cumulative revenue.
- Identified top-performing categories within each shopping mall.
- Ranked shopping malls based on revenue.

## 6. SQL Concepts Used

- SELECT, WHERE, ORDER BY, DISTINCT
- GROUP BY and HAVING
- Aggregate functions: SUM, COUNT, AVG, MIN, MAX
- String, numeric, and date functions
- CASE WHEN and conditional aggregation
- INNER JOIN, LEFT JOIN, and other join concepts where applicable
- Subqueries and correlated subqueries
- Common Table Expressions (CTEs)
- Window functions
- ROW_NUMBER, RANK, DENSE_RANK
- LAG and LEAD
- Running totals and cumulative calculations
- Data cleaning and validation queries

## 7. Key Business Insights

### Overall Sales Performance
- Total transactions: **99,457**
- Total revenue: **251,505,794.25**
- Total quantity sold: **298,712**
- Average transaction value: **2,528.79**

### Product Category Performance
- Clothing generated the highest revenue of approximately **113.99 million**.
- Shoes contributed approximately **66.55 million**.
- Technology generated approximately **57.86 million**.
- The top three categories contributed approximately **94.80%** of total revenue.

### Shopping Mall Performance
- Mall of Istanbul recorded the highest revenue of approximately **50.87 million**.
- Kanyon followed with approximately **50.55 million**.
- Metrocity generated approximately **37.30 million**.

### Gender Analysis
- Female transactions contributed approximately **59.72%** of total revenue.
- Male transactions contributed approximately **40.28%**.
- The higher female revenue contribution is associated with a higher number of female transactions.

### Payment Method Analysis
- Cash was the most frequently used payment method.
- Credit cards were the second most frequently used.
- Debit cards accounted for the remaining transactions.

### Age Group Analysis
- Customers aged 41–60 generated the highest total revenue among the defined age groups.
- This group also recorded the highest transaction count.

### Monthly Sales Trends
- July 2021 recorded the highest monthly revenue in the dataset.
- October 2022 and October 2021 were also among the strongest revenue months.

## 8. Business Recommendations

1. **Focus on Top Categories:** Maintain product availability and develop suitable promotions for Clothing, Shoes, and Technology, which contribute most of the revenue.
2. **Improve Mall Performance:** Study the strategies and product mix of high-revenue malls to identify practices that could help other locations.
3. **Optimise Payment Options:** Continue supporting cash, credit card, and debit card payments based on their observed usage.
4. **Target Customer Segments:** Use age-group and gender sales patterns to guide relevant product promotions.
5. **Monitor Monthly Trends:** Track monthly revenue to identify seasonal patterns and support inventory and promotional planning.

## 9. Important Dataset Limitations

- Each customer ID appears only once in this dataset. Therefore, repeat-purchase behaviour, customer retention, and customer lifetime value cannot be reliably analysed.
- The dataset does not specify the currency unit.
- The dataset ends in March 2023, so 2023 is only a partial year and should not be directly compared with complete years.
- The analysis describes patterns in the available transactions; it does not establish the causes behind those patterns.

## 10. Repository Structure

```text
Retail-Customer-Sales-Analysis/
│
├── dataset/
│   └── customer.csv
│
├── SQL/
│   ├── 01_database_setup.sql
│   ├── 02_data_cleaning.sql
│   ├── 03_basic_analysis.sql
│   ├── 04_intermediate_analysis.sql
│   ├── 05_advanced_analysis.sql
|
│
├── screenshots/
│
└── README.md
```

*Include the dataset in the repository only if its source licence permits redistribution. Otherwise, provide the original dataset source link.*

## 11. How to Run the Project

1. Install MySQL Server and MySQL Workbench.
2. Download or clone this repository.
3. Open MySQL Workbench and connect to your database server.
4. Execute the SQL scripts in numerical order.
5. Review the query results to understand the business analysis and findings.

## 12. Conclusion

This project demonstrates the use of SQL for retail sales data analysis, from database creation and data cleaning to advanced analytical queries and business insights.

It provides practical experience in applying SQL concepts to real-world-style business problems and demonstrates how structured data analysis can support better business decisions.

---

**Project:** Retail Customer & Sales Data Analysis Using SQL  
**Database:** MySQL  
**Author:** Mohanaprasanth M
