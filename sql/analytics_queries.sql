
--monthly revenue
SELECT
    DATE_TRUNC('month', order_date::timestamp) AS month,
    SUM(sales) AS revenue,
    SUM(profit) AS profit,
    COUNT(order_id) AS orders
FROM fact_sales
GROUP BY 1
ORDER BY 1;

--top 10 products by revenue
SELECT
    p.product_name,
    SUM(f.sales) AS revenue
FROM fact_sales f
JOIN dim_products p
ON f.product_id = p.product_id
GROUP BY p.product_name
ORDER BY revenue DESC
LIMIT 10;

--regional sales performance
SELECT
    c.region,
    SUM(f.sales) AS total_sales,
    SUM(f.profit) AS total_profit
FROM fact_sales f
JOIN dim_customers c
ON f.customer_id = c.customer_id
GROUP BY c.region
ORDER BY total_sales DESC;


--customer lifetime value
SELECT
    customer_id,
    SUM(sales) AS lifetime_value,
    COUNT(order_id) AS total_orders
FROM fact_sales
GROUP BY customer_id
ORDER BY lifetime_value DESC;




--window function for running total of sales by product
SELECT
    product_id,
    order_date,
    sales,
    SUM(sales) OVER(
        PARTITION BY product_id
        ORDER BY order_date
    ) AS running_sales
FROM fact_sales;