-- =========================================
-- TASK 2: DATA ANALYSIS (SQL)
-- Database: ecommerce_analysis
-- Table: cleaned_dataset_staging
-- =========================================
-- Setup: remove commas/quotes from sales values
SET SQL_SAFE_UPDATES = 0;

UPDATE ecommerce_analysis.cleaned_dataset_staging
SET sales = REPLACE(REPLACE(sales, ',', ''), '"', '');

SET SQL_SAFE_UPDATES = 1;
-- Analysis 1: Top 10 Profitable Products

SELECT
    product_name,
    SUM(CAST(profit AS DECIMAL(15,2))) AS total_profit
FROM ecommerce_analysis.cleaned_dataset_staging
WHERE profit IS NOT NULL
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10;


-- Analysis 2: Top 10 Customers by Sales

SELECT
    customer_name,
    SUM(CAST(sales AS DECIMAL(15,2))) AS total_sales
FROM ecommerce_analysis.cleaned_dataset_staging
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;

-- Analysis 3: Region-wise Total Sales

SELECT
    region,
    SUM(CAST(sales AS DECIMAL(15,2))) AS total_sales
FROM ecommerce_analysis.cleaned_dataset_staging
GROUP BY region
ORDER BY total_sales DESC;

-- Analysis 4: Category-wise Average Profit

SELECT
    category,
    AVG(CAST(profit AS DECIMAL(15,2))) AS average_profit
FROM ecommerce_analysis.cleaned_dataset_staging
WHERE profit IS NOT NULL
GROUP BY category
ORDER BY average_profit DESC;

-- Analysis 5: Highest Discount Category

SELECT
    category,
    AVG(CAST(discount AS DECIMAL(10,4))) AS average_discount
FROM ecommerce_analysis.cleaned_dataset_staging
GROUP BY category
ORDER BY average_discount DESC;

-- Analysis 6: Orders with Negative Profit

SELECT
    order_id,
    order_date,
    customer_name,
    product_name,
    quantity,
    profit
FROM ecommerce_analysis.cleaned_dataset_staging
WHERE CAST(profit AS DECIMAL(12,2)) < 0
ORDER BY CAST(profit AS DECIMAL(12,2)) ASC;

-- Analysis 7: Monthly Sales Trend

SELECT
    YEAR(STR_TO_DATE(order_date, '%d/%m/%Y')) AS order_year,
    MONTH(STR_TO_DATE(order_date, '%d/%m/%Y')) AS order_month,
    SUM(CAST(sales AS DECIMAL(15,2))) AS monthly_sales
FROM ecommerce_analysis.cleaned_dataset_staging
GROUP BY order_year, order_month
ORDER BY order_year, order_month;

-- Analysis 8: Market-wise Revenue Analysis

SELECT
    market,
    SUM(CAST(sales AS DECIMAL(15,2))) AS total_revenue
FROM ecommerce_analysis.cleaned_dataset_staging
GROUP BY market
ORDER BY total_revenue DESC;

-- Analysis 9: Top-performing Sub-categories

SELECT
    sub_category,
    SUM(CAST(profit AS DECIMAL(15,2))) AS total_profit
FROM ecommerce_analysis.cleaned_dataset_staging
WHERE profit IS NOT NULL
GROUP BY sub_category
ORDER BY total_profit DESC
LIMIT 10;

-- Analysis 10: Ship Mode Usage Analysis

SELECT
    ship_mode,
    COUNT(DISTINCT order_id) AS total_orders
FROM ecommerce_analysis.cleaned_dataset_staging
GROUP BY ship_mode
ORDER BY total_orders DESC;

SELECT COUNT(*), SUM(CAST(sales AS DECIMAL(15,2)))
FROM ecommerce_analysis.cleaned_dataset_staging;

-- Extra: Top 10 Loss-Making Products
SELECT product_name,
       SUM(CAST(profit AS DECIMAL(15,2))) AS total_loss
FROM ecommerce_analysis.cleaned_dataset_staging
WHERE CAST(profit AS DECIMAL(15,2)) < 0
GROUP BY product_name
ORDER BY total_loss ASC
LIMIT 10;

SELECT SUM(CAST(profit AS DECIMAL(15,2)))
FROM ecommerce_analysis.cleaned_dataset_staging
WHERE profit < 0;
