SELECT * FROM superstore_sales_data.superstore;

# Check nulls
SELECT *
FROM superstore_sales_data.superstore
WHERE sales IS NULL OR profit IS NULL;

# Time transformation
SELECT 
    order_id,
    order_date,
    EXTRACT(YEAR FROM order_date) AS year,
    EXTRACT(MONTH FROM order_date) AS month
FROM superstore_sales_data.superstore;

# Profit Margin
SELECT 
    sales,
    profit,
    (profit / sales) AS profit_margin
FROM superstore_sales_data.superstore;

# Discount Level
SELECT 
    discount,
    CASE 
        WHEN discount < 0.1 THEN 'Low'
        WHEN discount BETWEEN 0.1 AND 0.3 THEN 'Medium'
        ELSE 'High'
    END AS discount_level
FROM superstore_sales_data.superstore;

# Overall KPIs
SELECT 
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS total_quantity
FROM superstore_sales_data.superstore;

# Profit margin percentage
SELECT 
    (SUM(profit) / SUM(sales)) * 100 AS profit_margin_percent
FROM superstore_sales_data.superstore;

# Sales Trend
SELECT 
    EXTRACT(YEAR FROM order_date) AS year,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore_sales_data.superstore
GROUP BY year
ORDER BY year;

# Category wise sales
SELECT 
    category,
    SUM(sales) AS total_sales
FROM superstore_sales_data.superstore
GROUP BY category
ORDER BY total_sales DESC;

# Region wise sales
SELECT 
    region,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore_sales_data.superstore
GROUP BY region;

# Top 10 Products
SELECT 
    product_name,
    SUM(sales) AS total_sales
FROM superstore_sales_data.superstore
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;

# Discount vs Profit
SELECT 
    discount,
    AVG(profit) AS avg_profit
FROM superstore_sales_data.superstore
GROUP BY discount
ORDER BY discount;

# Segment wise analysis
SELECT 
    segment,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore_sales_data.superstore
GROUP BY segment;

# Sub-category wise profit
SELECT 
    sub_category,
    SUM(profit) AS total_profit
FROM superstore_sales_data.superstore
GROUP BY sub_category
ORDER BY total_profit DESC;






