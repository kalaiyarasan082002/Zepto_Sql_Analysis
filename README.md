# Zepto_Sql_Analysis
Zepto E-commerce Data Analysis using PostgreSQL SQL
Zepto SQL Data Analysis Project

Project Overview

This project focuses on analyzing a Zepto e-commerce dataset using PostgreSQL SQL.

The main objective is to perform data exploration, data quality checks, data cleaning, and business analysis to generate meaningful insights related to products, pricing, discounts, inventory, and categories.

Objectives

- Explore the Zepto product dataset
- Understand product and category distribution
- Identify duplicate and invalid records
- Perform data quality checks
- Clean the dataset
- Analyze product discounts and pricing
- Analyze inventory availability
- Calculate estimated inventory value
- Answer business-related questions using SQL

Dataset

The dataset contains product-level information such as:

- SKU ID
- Category
- Product Name
- MRP
- Discount Percentage
- Available Quantity
- Discounted Selling Price
- Product Weight
- Stock Availability
- Quantity

Tools & Technologies

- PostgreSQL
- SQL
- GitHub

SQL Concepts Used

- SELECT
- WHERE
- GROUP BY
- HAVING
- ORDER BY
- DISTINCT
- COUNT()
- SUM()
- AVG()
- ROUND()
- CASE
- Subqueries
- UPDATE
- DELETE
- Window Functions
- ROW_NUMBER()
- PARTITION BY

Data Exploration

The following exploratory analysis was performed:

1. Previewed the dataset
2. Analyzed products in stock vs out of stock
3. Identified product names appearing multiple times
4. Calculated total number of products
5. Calculated total number of categories
6. Analyzed category-wise product count

Data Quality Checks

The dataset was checked for:

- NULL values
- Zero or negative prices
- Negative quantities
- Invalid product weights
- Invalid discount percentages
- Products where discounted selling price is greater than MRP

Data Cleaning

The following data cleaning steps were performed:

1. Identified products with zero price
2. Removed products with zero MRP
3. Converted product prices from paise to rupees
4. Identified duplicate records
5. Removed duplicate records using ROW_NUMBER()

Business Analysis

The following business questions were answered using SQL:

1. Top 3 Discounted Products in Each Category

Used "ROW_NUMBER()" and "PARTITION BY" to find the top 3 products with the highest discount in each category.

2. Top 10 Best-Value Products

Identified the top 10 products based on discount percentage.

3. Products with Highest Available Quantity

Found the products with the highest inventory availability.

4. High-MRP Products That Are Out of Stock

Identified products with MRP greater than ₹400 that are currently out of stock.

5. Top 10 Most Expensive Products

Identified products with the highest MRP.

6. Estimated Inventory Value by Category

Calculated inventory value using:

"Discounted Selling Price × Available Quantity"

7. High-MRP Products with Low Discount

Identified products with MRP greater than ₹500 and discount percentage below 10%.

8. Top 5 Categories with Highest Average Discount

Calculated the average discount percentage for each category and identified the top 5 categories.

9. Product Weight Classification

Products were classified into:

- Low: Less than 1000 grams
- Medium: 1000 to less than 5000 grams
- Bulk: 5000 grams or more

10. Total Inventory Weight by Category

Calculated the total inventory weight available for each category.

Key Insights

This project helps analyze:

- Product availability
- Discount patterns
- Pricing trends
- Inventory levels
- High-value inventory
- Out-of-stock products
- Category-wise product distribution
- Product weight categories

Project Structure

Zepto-SQL-Data-Analysis/
│
├── Zepto_SQL_Project.sql
└── README.md

How to Run

1. Install PostgreSQL
2. Create the "zepto" table
3. Import the Zepto dataset
4. Run the SQL queries from "Zepto_SQL_Project.sql"
5. Perform data exploration and cleaning
6. Execute the business analysis queries

Skills Demonstrated

- SQL Data Analysis
- PostgreSQL
- Data Exploration
- Data Cleaning
- Data Validation
- Aggregation
- Window Functions
- Ranking
- Business Analysis
- Inventory Analysis
- Pricing Analysis

Author

Kalaiyarasan

Aspiring Data Analyst

Skills: SQL | PostgreSQL | Python | Power BI | Excel
