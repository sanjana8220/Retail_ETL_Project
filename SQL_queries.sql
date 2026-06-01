-- ============================================
-- RETAIL ETL PROJECT - SQL ANALYSIS QUERIES
-- ============================================


-- ============================================
-- QUERY 1 - TOTAL REVENUE GENERATED
-- ============================================

-- This query calculates the total revenue
-- generated from all retail transactions

SELECT 
    SUM(revenue) AS total_revenue
FROM assignment.default.final_retail_dataset;



-- ============================================
-- QUERY 2 - REVENUE BY PRODUCT CATEGORY
-- ============================================

-- This query calculates revenue generated
-- by each product category

SELECT
    master_category,
    SUM(revenue) AS total_revenue
FROM final_retail_dataset

GROUP BY master_category

ORDER BY total_revenue DESC;



-- ============================================
-- QUERY 3 - REVENUE BY CITY
-- ============================================

-- This query calculates revenue generated
-- from each city

SELECT
    city,
    SUM(revenue) AS total_revenue
FROM final_retail_dataset

GROUP BY city

ORDER BY total_revenue DESC;



-- ============================================
-- QUERY 4 - TOP SELLING PRODUCTS
-- ============================================

-- This query identifies products with
-- highest quantity sold

SELECT
    master_product_name,
    SUM(quantity) AS total_quantity_sold
FROM final_retail_dataset

GROUP BY master_product_name

ORDER BY total_quantity_sold DESC;



-- ============================================
-- QUERY 5 - PAYMENT STATUS ANALYSIS
-- ============================================

-- This query counts successful and failed
-- payment transactions

SELECT
    payment_status,
    COUNT(*) AS total_transactions
FROM final_retail_dataset

GROUP BY payment_status;



-- ============================================
-- QUERY 6 - REVENUE BY PAYMENT METHOD
-- ============================================

-- This query calculates revenue generated
-- using different payment methods

SELECT
    payment_method,
    SUM(revenue) AS total_revenue
FROM final_retail_dataset

GROUP BY payment_method

ORDER BY total_revenue DESC;



-- ============================================
-- QUERY 7 - AVERAGE REVENUE PER TRANSACTION
-- ============================================

-- This query calculates average revenue
-- earned from each transaction

SELECT
    AVG(revenue) AS avg_transaction_revenue
FROM final_retail_dataset;



-- ============================================
-- QUERY 8 - TOP REVENUE GENERATING CITY
-- ============================================

-- This query identifies the city with
-- highest total revenue

SELECT
    city,
    SUM(revenue) AS total_revenue
FROM final_retail_dataset

GROUP BY city

ORDER BY total_revenue DESC

LIMIT 1;