
/* 
  Star Schema Query: Total Orders, Revenue, and Average Order Value by Product Category
*/
SELECT
    p.category,
    COUNT(f.order_id)           AS total_orders,
    SUM(f.gross_revenue)        AS total_revenue,
    ROUND(AVG(f.gross_revenue), 2) AS avg_order_value
FROM marts.fact_orders f
JOIN marts.dim_products p ON f.product_sk = p.product_sk
WHERE f.status = 'completed'
GROUP BY p.category
ORDER BY total_revenue DESC;

/* 
  Star Schema Query: Monthly Revenue and Order Count for Completed Orders
*/
SELECT
    d.year,
    d.month,
    d.month_name,
    SUM(f.gross_revenue)   AS monthly_revenue,
    COUNT(f.order_id)      AS order_count
FROM marts.fact_orders f
JOIN marts.dim_date d ON f.date_key = d.date_key
WHERE f.status = 'completed'
GROUP BY d.year, d.month, d.month_name
ORDER BY d.year, d.month;

/* 
  Star Schema Query: Customer Lifetime Value (LTV) Analysis + order frequency
*/
SELECT
    c.full_name,
    c.country,
    f.order_id,
    f.gross_revenue,
    f.customer_order_number,        -- which order is this for them
    f.customer_cumulative_revenue,  -- running total per customer
    f.prev_order_revenue            -- what they spent last time
FROM marts.fact_orders f
JOIN marts.dim_customers c ON f.customer_sk = c.customer_sk
ORDER BY c.full_name, f.customer_order_number;

/* 
  Star Schema Query: Top Customers by Revenue
*/
SELECT
    c.full_name,
    c.country,
    COUNT(f.order_id)        AS total_orders,
    SUM(f.gross_revenue)     AS lifetime_revenue,
    ROUND(AVG(f.gross_revenue), 2) AS avg_order_value,
    MIN(f.order_id)          AS first_order,
    MAX(f.order_id)          AS latest_order
FROM marts.fact_orders f
JOIN marts.dim_customers c ON f.customer_sk = c.customer_sk
WHERE f.status = 'completed'
GROUP BY c.full_name, c.country
ORDER BY lifetime_revenue DESC;