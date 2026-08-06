# 🌍 Global Order Fulfillment Analytics Dashboard

An end-to-end Business Intelligence project that analyzes global order fulfillment performance using **PostgreSQL**, **Python**, and **Power BI**. The project transforms raw supply chain data into an interactive executive dashboard, providing insights into sales performance, profitability, product demand, and logistics efficiency.

---

## 📖 Project Overview

Businesses operating across multiple regions need visibility into sales, customer demand, and fulfillment performance to optimize operations.

This project demonstrates a complete analytics workflow:

- Data cleaning and preprocessing using Python
- Data warehouse design using PostgreSQL (Star Schema)
- SQL-based transformations and analysis
- Interactive dashboard development in Power BI
- Business KPI tracking using DAX measures

---

# 🚀 Dashboard Preview

## Executive Overview

![Executive Overview](Images/executive-overview.png)

---

## Fulfillment & Logistics

![Fulfillment & Logistics](Images/fulfillment-logistics.png)

---

# 🏗️ Project Architecture

```
Raw Dataset
      │
      ▼
Python (Pandas)
Data Cleaning & Preprocessing
      │
      ▼
PostgreSQL
Star Schema Data Warehouse
      │
      ▼
SQL Analysis
      │
      ▼
Power BI
Data Model + DAX Measures
      │
      ▼
Interactive Dashboard
```

---

# 🛠 Tech Stack

| Category | Tools |
|----------|-------|
| Programming | Python |
| Data Processing | Pandas, NumPy |
| Database | PostgreSQL |
| Query Language | SQL |
| Data Visualization | Power BI |
| Analytics | DAX |
| Version Control | Git & GitHub |

---

# 📂 Repository Structure

```
global-order-fulfillment-project/
│
├── Dashboards/
│   └── Global_Order_Fulfillment_Dashboard.pbix
│
├── Data/
│   ├── raw/
│   └── processed/
│
├── Images/
│   ├── executive-overview.png
│   ├── fulfillment-logistics.png
│   └── data-model.png
│
├── Notebooks/
│   └── 01_data_preprocessing.ipynb
│
├── SQL/
│   ├── 01_create_schema.sql
│   ├── 02_load_data.sql
│   ├── 03_kpi_queries.sql
│   └── 04_analysis_queries.sql
│
└── README.md
```

---

# 🗄 Data Warehouse Design

The project follows a **Star Schema** architecture.

### Fact Tables

- Fact Orders
- Fact Inventory Snapshot

### Dimension Tables

- Customers
- Products
- Date
- Fulfillment Centers

---

## Data Model

![Data Model](Images/data-model.png)

---

# 📊 Dashboard Pages

## 1. Executive Overview

Provides a high-level business summary through:

- Total Sales
- Total Profit
- Profit Margin
- Total Orders
- Average Delivery Delay
- Late Delivery Rate
- Monthly Sales Trend
- Top Product Categories by Sales

---

## 2. Fulfillment & Logistics

Focuses on operational efficiency:

- Average Shipping Duration
- Orders by Shipping Mode
- Delivery Status Breakdown
- Global Sales Distribution
- Interactive filters by:
  - Year
  - Order Region
  - Shipping Mode

---

# 📈 Key Business Insights

- Standard Class handled the highest number of orders.
- First Class achieved the fastest average delivery time.
- More than half of all deliveries experienced delays, highlighting opportunities for logistics optimization.
- Fishing and Cleats generated the highest sales among product categories.
- Sales were distributed globally, with stronger concentration across Europe and North America.

---

# ⚡ DAX Measures

Key measures created include:

- Total Sales
- Total Profit
- Total Orders
- Profit Margin
- Average Delivery Delay
- Late Delivery Rate

---

# ⚙️ How to Run

1. Clone the repository

```bash
git clone https://github.com/yourusername/global-order-fulfillment-project.git
```

2. Restore the PostgreSQL database using the SQL scripts.

3. Open the Power BI report:

```
Dashboards/Global_Order_Fulfillment_Dashboard.pbix
```

4. Update the PostgreSQL connection if required.

5. Refresh the dataset.

---

# 📚 Dataset

This project uses the **DataCo Global Supply Chain Dataset** for educational and portfolio purposes.

If the dataset is not included in this repository, it can be obtained from its original public source.

---

# 🎯 Skills Demonstrated

- Data Cleaning
- Exploratory Data Analysis
- Data Warehousing
- Star Schema Modeling
- SQL Querying
- PostgreSQL
- Power BI
- DAX
- Dashboard Design
- Business Intelligence
- Data Visualization

---

# 🚀 Future Improvements

- Predictive demand forecasting
- Customer segmentation
- Inventory optimization
- Geographic drill-through pages
- Power BI Service deployment with scheduled refresh

---

## 👨‍💻 Author

**Gaurav Sankhla**

- LinkedIn: https://www.linkedin.com/in/gaurav-sankhla007/
- GitHub: https://github.com/GauravSankhla007
