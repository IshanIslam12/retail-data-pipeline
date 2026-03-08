
--customer dimnension
CREATE TABLE dim_customers AS
SELECT DISTINCT
    customer_id,
    customer_name,
    segment,
    region
FROM raw_customers
WHERE customer_id IS NOT NULL;


--product dimension
CREATE TABLE dim_products AS
SELECT DISTINCT
    product_id,
    product_name,
    category,
    sub_category
FROM raw_products
WHERE product_id IS NOT NULL;

--fact sales
CREATE TABLE fact_sales AS
SELECT
    order_id,
    order_date,
    customer_id,
    product_id,
    quantity,
    sales,
    profit
FROM raw_orders
WHERE sales >= 0
AND quantity > 0;