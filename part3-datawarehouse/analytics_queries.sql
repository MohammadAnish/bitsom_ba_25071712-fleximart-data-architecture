
-- OLAP Analytics Queries for FlexiMart Data Warehouse


USE fleximart_dw;


-- Query 1: Monthly Sales Drill-Down Analysis

-- Business Scenario: The CEO wants to see sales performance broken down by 
-- time periods. Start with yearly total, then quarterly, then monthly sales 
-- for 2024. This demonstrates drill-down (Year → Quarter → Month).

SELECT 
    d.year,
    d.quarter,
    d.month_name,
    SUM(f.total_amount) AS total_sales,
    SUM(f.quantity_sold) AS total_quantity,
    COUNT(DISTINCT f.sale_key) AS transaction_count
FROM 
    fact_sales f
    INNER JOIN dim_date d ON f.date_key = d.date_key
WHERE 
    d.year = 2024
GROUP BY 
    d.year, d.quarter, d.month, d.month_name
ORDER BY 
    d.year, d.month;


-- Query 2: Product Performance Analysis

-- Business Scenario: The product manager needs to identify top-performing 
-- products. Show the top 10 products by revenue, along with their category, 
-- total units sold, and revenue contribution percentage.

SELECT 
    p.product_name,
    p.category,
    SUM(f.quantity_sold) AS units_sold,
    SUM(f.total_amount) AS revenue,
    ROUND(
        (SUM(f.total_amount) / (SELECT SUM(total_amount) FROM fact_sales)) * 100, 
        2
    ) AS revenue_percentage
FROM 
    fact_sales f
    INNER JOIN dim_product p ON f.product_key = p.product_key
GROUP BY 
    p.product_key, p.product_name, p.category
ORDER BY 
    revenue DESC
LIMIT 10;


-- Query 3: Customer Segmentation Analysis

-- Business Scenario: Marketing wants to target high-value customers. Segment 
-- customers into 'High Value' (>₹50,000 spent), 'Medium Value' (₹20,000-₹50,000), 
-- and 'Low Value' (<₹20,000). Show count of customers and total revenue in each 
-- segment.

SELECT 
    CASE 
        WHEN total_spending > 50000 THEN 'High Value'
        WHEN total_spending >= 20000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_segment,
    COUNT(DISTINCT customer_key) AS customer_count,
    SUM(total_spending) AS total_revenue,
    ROUND(AVG(total_spending), 2) AS avg_revenue_per_customer
FROM (
    SELECT 
        c.customer_key,
        c.customer_name,
        SUM(f.total_amount) AS total_spending
    FROM 
        fact_sales f
        INNER JOIN dim_customer c ON f.customer_key = c.customer_key
    GROUP BY 
        c.customer_key, c.customer_name
) AS customer_totals
GROUP BY 
    customer_segment
ORDER BY 
    CASE customer_segment
        WHEN 'High Value' THEN 1
        WHEN 'Medium Value' THEN 2
        WHEN 'Low Value' THEN 3
    END;