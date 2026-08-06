SELECT
SUM(fact_orders.sales) AS total_sales,
dim_products.category_name
FROM fact_orders
JOIN dim_products ON fact_orders.product_id = dim_products.product_id
GROUP BY dim_products.category_name 
ORDER BY total_sales DESC
LIMIT 10

SELECT
SUM(fact_orders.profit_per_order) AS total_profit,
dim_products.category_name
FROM fact_orders
JOIN dim_products ON fact_orders.product_id = dim_products.product_id
GROUP BY dim_products.category_name 
ORDER BY total_profit DESC
LIMIT 10

SELECT
    dim_products.category_name,
    ROUND(
        (SUM(fact_orders.profit_per_order) / SUM(fact_orders.sales)) * 100,
        2
    ) AS profit_margin
FROM fact_orders
JOIN dim_products
    ON fact_orders.product_id = dim_products.product_id
GROUP BY dim_products.category_name
ORDER BY profit_margin DESC
LIMIT 10;

SELECT fact_orders.order_region,
SUM(fact_orders.sales) AS total_sales
FROM fact_orders
GROUP BY order_region
ORDER BY total_sales DESC
LIMIT 10;

SELECT
    DATE_TRUNC('month', order_date) AS month,
    ROUND(SUM(sales), 2) AS total_sales
FROM fact_orders
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY month;