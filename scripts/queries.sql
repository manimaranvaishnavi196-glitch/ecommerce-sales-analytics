-- Query 1: Total sales and profit by region
SELECT 
    Region,
    COUNT(*) AS total_orders,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit,
    ROUND(AVG(Sales), 2) AS avg_order_value
FROM orders_raw
GROUP BY Region
ORDER BY total_sales DESC;

-- Query 2: Rank products by total sales within each category
SELECT 
    Category,
    "Product Name",
    SUM(Sales) AS product_sales,
    RANK() OVER (PARTITION BY Category ORDER BY SUM(Sales) DESC) AS sales_rank_in_category
FROM orders_raw
GROUP BY Category, "Product Name"
ORDER BY Category, sales_rank_in_category
LIMIT 30;

-- Query 3: Find orders that performed above the overall average sales
SELECT 
    "Order ID",
    Region,
    Category,
    Sales,
    Profit
FROM orders_raw
WHERE Sales > (SELECT AVG(Sales) FROM orders_raw)
ORDER BY Sales DESC
LIMIT 20;