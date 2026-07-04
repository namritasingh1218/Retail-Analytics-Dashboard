-- =====================================================
-- RETAIL ANALYTICS PROJECT
-- ADVANCED SQL ANALYSIS QUERIES
-- =====================================================

-- Project:
-- Brazilian E-Commerce Analytics

-- Purpose:
-- Business analysis using SQL

-- Skills Demonstrated:
-- • Aggregations
-- • GROUP BY
-- • JOINS
-- • Window Functions
-- • Ranking
-- • CTEs
-- • Business KPIs
-- • Trend Analysis

-- =====================================================
-- USE DATABASE
-- =====================================================

USE retail_analytics;

-- =====================================================
-- QUERY 1: TOTAL SALES
-- =====================================================

-- Business Question:
-- What is the total revenue generated?

SELECT
ROUND(
    SUM(payment_value),
    2
) AS total_sales
FROM fact_sales;

-- =====================================================
-- QUERY 2: TOTAL ORDERS
-- =====================================================

-- Business Question:
-- How many total orders were placed?

SELECT
COUNT(DISTINCT order_id) AS total_orders
FROM fact_sales;

-- =====================================================
-- QUERY 3: AVERAGE ORDER VALUE
-- =====================================================

-- Business Question:
-- What is the average customer spending?

SELECT
ROUND(
    AVG(payment_value),
    2
) AS average_order_value
FROM fact_sales;

-- =====================================================
-- QUERY 4: TOP 10 CUSTOMERS
-- =====================================================

-- Business Question:
-- Which customers generate highest revenue?

SELECT
customer_unique_id,
ROUND(
    SUM(payment_value),
    2
) AS total_spent
FROM fact_sales
GROUP BY customer_unique_id
ORDER BY total_spent DESC
LIMIT 10;

-- =====================================================
-- QUERY 5: MONTHLY SALES TREND
-- =====================================================

-- Business Question:
-- How do sales change month-by-month?

SELECT
MONTH(order_purchase_timestamp) AS order_month,
ROUND(
    SUM(payment_value),
    2
) AS monthly_sales
FROM fact_sales
GROUP BY order_month
ORDER BY order_month;

-- =====================================================
-- QUERY 6: PAYMENT TYPE ANALYSIS
-- =====================================================

-- Business Question:
-- Which payment methods are most popular?

SELECT
payment_type,
COUNT(*) AS total_transactions,
ROUND(
    SUM(payment_value),
    2
) AS total_sales
FROM fact_sales
GROUP BY payment_type
ORDER BY total_sales DESC;

-- =====================================================
-- QUERY 7: CUSTOMER RANKING
-- WINDOW FUNCTION
-- =====================================================

-- Business Question:
-- Rank customers based on total spending.

SELECT
customer_unique_id,
ROUND(
    SUM(payment_value),
    2
) AS total_spent,

RANK() OVER(
    ORDER BY SUM(payment_value) DESC
) AS customer_rank
FROM fact_sales
GROUP BY customer_unique_id;

-- =====================================================
-- QUERY 8: TOP SELLING PRODUCTS
-- =====================================================

-- Business Question:
-- Which products generate highest revenue?

SELECT
product_category_name,
ROUND(
    SUM(payment_value),
    2
) AS total_sales
FROM fact_sales
GROUP BY product_category_name
ORDER BY total_sales DESC
LIMIT 10;

-- =====================================================
-- QUERY 9: CUSTOMER SEGMENTATION
-- =====================================================

-- Business Question:
-- Categorize customers based on spending.

SELECT
customer_unique_id,
ROUND(
    SUM(payment_value),
    2
) AS total_spent,
CASE

WHEN SUM(payment_value) >= 1000
THEN 'High Value Customer'

WHEN SUM(payment_value) >= 500
THEN 'Medium Value Customer'
ELSE 'Low Value Customer'

END AS customer_segment
FROM fact_sales
GROUP BY customer_unique_id;

-- =====================================================
-- QUERY 10: COMMON TABLE EXPRESSION (CTE)
-- =====================================================

-- Business Question:
-- Find customers spending above average.

WITH customer_spending AS (
    SELECT
     customer_unique_id,
    SUM(payment_value) AS total_spent
    FROM fact_sales
    GROUP BY customer_unique_id
)
SELECT *
FROM customer_spending
WHERE total_spent >
(
    SELECT AVG(total_spent)
    FROM customer_spending
);

-- =====================================================
-- QUERY 11: DELIVERY PERFORMANCE
-- =====================================================

-- Business Question:
-- Average delivery time for orders.

SELECT
ROUND(
    AVG(
        DATEDIFF(
            order_delivered_customer_date,
            order_purchase_timestamp
        )
    ),
    2
) AS avg_delivery_days
FROM fact_sales;

-- =====================================================
-- QUERY 12: CREATE ANALYTICAL VIEW
-- =====================================================

CREATE VIEW monthly_sales_view AS
SELECT
MONTH(order_purchase_timestamp) AS order_month,
ROUND(
    SUM(payment_value),
    2
) AS monthly_sales
FROM fact_sales
GROUP BY order_month;

-- =====================================================
-- QUERY 13: STORED PROCEDURE
-- =====================================================

DELIMITER //

CREATE PROCEDURE GetTopCustomers()

BEGIN

SELECT

customer_unique_id,

ROUND(
    SUM(payment_value),
    2
) AS total_spent
FROM fact_sales
GROUP BY customer_unique_id
ORDER BY total_spent DESC
LIMIT 10;

END //

DELIMITER ;

-- =====================================================
-- BUSINESS CONCLUSION
-- =====================================================

-- Key Insights:
--
-- 1. Revenue shows seasonal monthly trends.
-- 2. High-value customers contribute significantly.
-- 3. Certain product categories dominate sales.
-- 4. Delivery performance impacts customer experience.
-- 5. Customer segmentation can improve marketing strategy.
--
-- Recommendations:
--
-- • Focus on top-performing months
-- • Improve low-performing categories
-- • Retain high-value customers
-- • Optimize logistics and delivery
-- • Use segmentation for targeted campaigns