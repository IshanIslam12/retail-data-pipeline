-- Clean customers
CREATE TABLE customers_clean AS
SELECT DISTINCT
    customer_id,
    customer_name,
    segment,
    region
FROM raw_customers;

-- Clean products
CREATE TABLE products_clean AS
SELECT DISTINCT
    product_id,
    product_name,
    category,
    price
FROM raw_products;

-- Clean orders
CREATE TABLE orders_clean AS
SELECT
    order_id,
    customer_id,
    product_id,
    quantity,
    order_date
FROM raw_orders
WHERE quantity > 0;