COPY dim_customers
FROM 'C:/Users/Gaurav Sankhla/Desktop/New folder (2)/Coding/global-order-fulfillment-project/Data/processed/dim_customers.csv'
DELIMITER ','
CSV HEADER;

COPY dim_products
FROM 'C:/Users/Gaurav Sankhla/Desktop/New folder (2)/Coding/global-order-fulfillment-project/Data/processed/dim_products.csv'
DELIMITER ','
CSV HEADER;

COPY dim_date
FROM 'C:/Users/Gaurav Sankhla/Desktop/New folder (2)/Coding/global-order-fulfillment-project/Data/processed/dim_date.csv'
DELIMITER ','
CSV HEADER;

COPY dim_fulfillment_center
FROM 'C:/Users/Gaurav Sankhla/Desktop/New folder (2)/Coding/global-order-fulfillment-project/Data/processed/dim_fulfillment_center.csv'
DELIMITER ','
CSV HEADER;

COPY fact_inventory_snapshot
FROM 'C:/Users/Gaurav Sankhla/Desktop/New folder (2)/Coding/global-order-fulfillment-project/Data/processed/fact_inventory_snapshot.csv'
DELIMITER ','
CSV HEADER;

COPY fact_orders
FROM 'C:/Users/Gaurav Sankhla/Desktop/New folder (2)/Coding/global-order-fulfillment-project/Data/processed/fact_orders.csv'
DELIMITER ','
CSV HEADER;

SELECT COUNT(*) FROM dim_customers;
SELECT COUNT(*) FROM dim_products;
SELECT COUNT(*) FROM dim_date;
SELECT COUNT(*) FROM dim_fulfillment_center;
SELECT COUNT(*) FROM fact_inventory_snapshot;
SELECT COUNT(*) FROM fact_orders;

SELECT 
    fo.order_id,
    dc.customer_segment,
    dp.product_name,
    dfc.center_name
FROM fact_orders fo
JOIN dim_customers dc ON fo.customer_id = dc.customer_id
JOIN dim_products dp ON fo.product_id = dp.product_id
JOIN dim_fulfillment_center dfc ON fo.center_id = dfc.center_id
LIMIT 5;

SELECT COUNT(*) 
FROM fact_orders
WHERE customer_id IS NULL
   OR product_id IS NULL
   OR center_id IS NULL;

SELECT snapshot_date, product_id, center_id, COUNT(*)
FROM fact_inventory_snapshot
GROUP BY snapshot_date, product_id, center_id
HAVING COUNT(*) > 1;  


