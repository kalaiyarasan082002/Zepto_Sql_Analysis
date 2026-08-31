=====================================================
-- ZEpto SQL DATA ANALYSIS PROJECT
-- =====================================================


-- DATABASE & TABLE CREATION

CREATE TABLE zepto(
    sku_id SERIAL PRIMARY KEY,
    category VARCHAR(120),
    name VARCHAR(150) NOT NULL,
    mrp NUMERIC(8,2),
    discountPercent NUMERIC(8,2),
    availableQuantity INT,
    discountedSellingPrice NUMERIC(8,2),
    weightinGms INT,
    outOfStock BOOL,
    quantity INT
);


-- DATA EXPLORATION / DATA UNDERSTANDING

-- 1. Preview the dataset
SELECT * FROM zepto LIMIT 10;


-- 2. Products in stock vs out of stock
SELECT
    COUNT(sku_id) AS product_count,
    outOfStock
FROM zepto
GROUP BY outOfStock;


-- 3. Product names appearing multiple times
SELECT
    name,
    COUNT(sku_id) AS product_count
FROM zepto
GROUP BY name
HAVING COUNT(sku_id) > 1
ORDER BY product_count DESC;


-- 4. Total Products
SELECT
    COUNT(*) AS total_products
FROM zepto;


-- 5. Total Categories
SELECT
    COUNT(DISTINCT category) AS total_categories
FROM zepto;


-- 6. Category-wise Product Count
SELECT
    category,
    COUNT(sku_id) AS product_count
FROM zepto
GROUP BY category
ORDER BY product_count DESC;


-- DATA QUALITY CHECKS

-- 7. Check NULL Values
SELECT *
FROM zepto
WHERE name IS NULL
   OR category IS NULL
   OR mrp IS NULL
   OR discountPercent IS NULL
   OR availableQuantity IS NULL
   OR discountedSellingPrice IS NULL
   OR weightinGms IS NULL
   OR outOfStock IS NULL
   OR quantity IS NULL;


-- 8. Price and Quantity Validation
SELECT *
FROM zepto
WHERE mrp <= 0
   OR discountedSellingPrice <= 0
   OR availableQuantity < 0
   OR quantity < 0
   OR weightinGms <= 0;


-- 9. Discount Validation
SELECT *
FROM zepto
WHERE discountPercent < 0
   OR discountPercent > 100;


-- 10. MRP vs Discounted Price Validation
SELECT *
FROM zepto
WHERE discountedSellingPrice > mrp;


-- DATA CLEANING

-- 1. Identify products with zero price
SELECT *
FROM zepto
WHERE mrp = 0
   OR discountedSellingPrice = 0;


-- 2. Remove products with zero MRP
DELETE FROM zepto
WHERE mrp = 0;


-- 3. Convert prices from paise to rupees
UPDATE zepto
SET mrp = mrp / 100.0,
    discountedSellingPrice = discountedSellingPrice / 100.0;


-- 4. Check duplicate records
SELECT
    category,
    name,
    mrp,
    discountPercent,
    availableQuantity,
    discountedSellingPrice,
    weightinGms,
    outOfStock,
    quantity,
    COUNT(*) AS duplicate_count
FROM zepto
GROUP BY
    category,
    name,
    mrp,
    discountPercent,
    availableQuantity,
    discountedSellingPrice,
    weightinGms,
    outOfStock,
    quantity
HAVING COUNT(*) > 1;


-- 5. Remove duplicate records
DELETE FROM zepto
WHERE sku_id IN (
    SELECT sku_id
    FROM (
        SELECT
            sku_id,
            ROW_NUMBER() OVER (
                PARTITION BY
                    category,
                    name,
                    mrp,
                    discountPercent,
                    availableQuantity,
                    discountedSellingPrice,
                    weightinGms,
                    outOfStock,
                    quantity
                ORDER BY sku_id
            ) AS rn
        FROM zepto
    ) AS t
    WHERE rn > 1
);


-- BUSINESS ANALYSIS

-- 1. What are the top 3 discounted products in each category?

SELECT *
FROM (
    SELECT
        category,
        name,
        discountPercent,
        ROW_NUMBER() OVER (
            PARTITION BY category
            ORDER BY discountPercent DESC
        ) AS rn
    FROM zepto
) AS ranked_products
WHERE rn <= 3
ORDER BY category, rn;


-- 2. Find the top 10 best-value products based on discount percentage

SELECT DISTINCT
    name,
    mrp,
    discountPercent
FROM zepto
ORDER BY discountPercent DESC
LIMIT 10;


-- 3. Which products have the highest available quantity?

SELECT
    name,
    availableQuantity
FROM zepto
ORDER BY availableQuantity DESC
LIMIT 10;


-- 4. Which products have high MRP but are out of stock?

SELECT DISTINCT
    name,
    mrp
FROM zepto
WHERE outOfStock = TRUE
  AND mrp > 400
ORDER BY mrp DESC;


-- 5. What are the top 10 most expensive products based on MRP?

SELECT
    name,
    mrp
FROM zepto
ORDER BY mrp DESC
LIMIT 10;


-- 6. Calculate estimated inventory value for each category

SELECT
    category,
    SUM(discountedSellingPrice * availableQuantity)
        AS total_inventory_value
FROM zepto
GROUP BY category
ORDER BY total_inventory_value DESC;


-- 7. Find products where MRP is greater than 500
-- and discount is less than 10%

SELECT DISTINCT
    name,
    mrp,
    discountPercent
FROM zepto
WHERE mrp > 500
  AND discountPercent < 10
ORDER BY mrp DESC, discountPercent DESC;


-- 8. Top 5 categories offering the highest average discount percentage

SELECT
    category,
    ROUND(AVG(discountPercent), 2) AS avg_discount
FROM zepto
GROUP BY category
ORDER BY avg_discount DESC
LIMIT 5;


-- 9. Group products into Low, Medium and Bulk based on weight

SELECT DISTINCT
    name,
    weightinGms,
    CASE
        WHEN weightinGms < 1000 THEN 'Low'
        WHEN weightinGms < 5000 THEN 'Medium'
        ELSE 'Bulk'
    END AS weight_category
FROM zepto;


-- 10. Total inventory weight per category

SELECT
    category,
    SUM(weightinGms * availableQuantity) AS total_weight
FROM zepto
GROUP BY category
ORDER BY total_weight DESC;
 