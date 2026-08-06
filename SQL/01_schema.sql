CREATE TABLE dim_customers(
    customer_id INT PRIMARY KEY,
    customer_segment VARCHAR(50),
    customer_city VARCHAR(100),
    customer_state VARCHAR(100),
    customer_country VARCHAR(100)
);

CREATE TABLE dim_products(
    product_id INT PRIMARY KEY,
    product_name TEXT,
    category_name VARCHAR(100),
    department_name VARCHAR(100),
    product_price NUMERIC(12,2) 
);

CREATE TABLE dim_date(
    date DATE PRIMARY KEY,
    year INT,
    quarter INT,
    month INT,
    month_name VARCHAR(20),
    day INT,
    weekday VARCHAR(20)
);

CREATE TABLE dim_fulfillment_center(
    center_id VARCHAR(10) PRIMARY KEY,
    center_name VARCHAR(100),
    capacity INT
);

CREATE TABLE fact_orders (
    order_id INT,
    customer_id INT,
    product_id INT,
    order_date TIMESTAMP,
    quantity INT,
    sales NUMERIC(12,2),
    profit_per_order NUMERIC(12,2),
    discount NUMERIC(12,2),
    product_price NUMERIC(12,2),
    shipping_mode VARCHAR(50),
    delivery_delay INT,
    late_delivery_risk INT,
    real_shipping_days INT,
    scheduled_shipping_days INT,
    order_status VARCHAR(50),
    delivery_status VARCHAR(50),
    market VARCHAR(50),
    order_region VARCHAR(100),
    order_city VARCHAR(100),
    order_state VARCHAR(100),
    order_country VARCHAR(100),
    center_id VARCHAR(10),

    FOREIGN KEY (customer_id) REFERENCES dim_customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES dim_products(product_id),
    FOREIGN KEY (center_id) REFERENCES dim_fulfillment_center(center_id)
);

CREATE TABLE fact_inventory_snapshot (
    snapshot_date DATE,
    product_id INT,
    center_id VARCHAR(10),
    stock_level INT,
    reorder_point INT,
    safety_stock INT,

    PRIMARY KEY (snapshot_date, product_id, center_id),

    FOREIGN KEY (product_id) REFERENCES dim_products(product_id),
    FOREIGN KEY (center_id) REFERENCES dim_fulfillment_center(center_id)
);

SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public';