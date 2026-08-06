-- KPI 1: Total Sales
SELECT SUM(sales) AS total_sales
FROM fact_orders;

-- KPI 2: Total Profit
SELECT SUM(profit_per_order) AS total_profit
FROM fact_orders;

-- KPI 3: Profit Margin %
SELECT ROUND((SUM(profit_per_order)/SUM(sales))*100, 2) AS profit_margin
FROM fact_orders;

-- KPI 4: Total Orders
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM fact_orders;

-- KPI 5: Average Delivery Delay
SELECT ROUND(AVG(delivery_delay), 2) AS avg_delivery_delay
FROM fact_orders;

-- KPI 6: Late Delivery Rate %
SELECT ROUND(AVG(late_delivery_risk) * 100, 2) AS late_delivery_rate
FROM fact_orders;