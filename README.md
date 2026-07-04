# 🛍️ Retail Analytics Dashboard

An end-to-end **Retail Analytics Project** built using **Python, MySQL, SQL, Power BI, and Excel**. This project demonstrates the complete data analytics workflow—from raw data extraction and cleaning to database management, SQL analysis, and interactive dashboard creation.

---

# 📌 Project Overview

This project analyzes retail sales data to uncover business insights related to:

- 📈 Sales Performance
- 👥 Customer Behavior
- 🛒 Product Performance
- 💳 Payment Methods
- 🌍 State-wise Revenue
- 📦 Order Trends

The project follows a complete ETL pipeline and presents insights through professional Power BI and Excel dashboards.

---

# 🏗️ Project Architecture

![Project Architecture](architecture/project_architecture.png)

---

# 🔄 Project Workflow

```
Raw CSV Files
        │
        ▼
Python ETL
(Extract • Clean • Transform • Feature Engineering)
        │
        ▼
Clean Dataset (final_data.csv)
        │
        ▼
MySQL Database
        │
        ▼
SQL Analysis
        │
        ├──────────────┐
        ▼              ▼
Power BI         Excel Dashboard
```

---

# 🛠️ Tech Stack

| Tool | Purpose |
|------|---------|
| 🐍 Python | Data Cleaning & ETL |
| Pandas | Data Transformation |
| NumPy | Data Processing |
| MySQL | Database Storage |
| SQL | Business Analysis |
| Power BI | Interactive Dashboards |
| Excel | Dashboard & Reporting |
| Power Query | Data Cleaning |
| Power Pivot | Data Modeling |
| VBA | Dashboard Automation |

---

# 📂 Project Structure

```
Retail-Analytics-Project
│
├── architecture/
│   └── project_architecture.png
│
├── raw_data/
│   ├── olist_customers_dataset.csv
│   ├── olist_orders_dataset.csv
│   ├── olist_products_dataset.csv
│   ├── olist_order_items_dataset.csv
│   ├── olist_order_payments_dataset.csv
│   ├── olist_order_reviews_dataset.csv
│   ├── olist_sellers_dataset.csv
│   └── product_category_name_translation.csv
│
├── cleaned_data/
│   └── final_data.csv
│
├── python_etl/
│   ├── extract.py
│   ├── transform.py
│   ├── load.py
│   └── main_pipeline.py
│
├── sql_scripts/
│   ├── schema.sql
│   ├── analysis_queries.sql
│   ├── views.sql
│   └── procedures.sql
│
├── powerbi/
│   └── Retail_Analytics_Dashboard.pbix
│
├── excel_reports/
│   └── Executive_Dashboard.xlsm
│
├── dashboard_images/
│   ├── executive_overview.png
│   ├── customer_insights.png
│   ├── product_performance.png
│   └── excel_dashboard.png
│
└── README.md
```

---

# 📊 Power BI Dashboards

## 1️⃣ Executive Overview

### KPIs

- Total Revenue
- Total Orders
- Total Customers
- Average Order Value

### Visuals

- Monthly Revenue Trend
- Top Product Categories
- Payment Type Distribution
- Revenue by State

---

## 2️⃣ Customer Insights

### KPIs

- Total Customers
- Orders per Customer
- Average Customer Spend
- High Value Customers

### Visuals

- Top Customers by Revenue
- Customer Segmentation
- Customer Growth Trend
- Customer Distribution by State

---

## 3️⃣ Product Performance

### KPIs

- Average Product Price
- Total Products Sold
- Total Revenue
- Average Freight Cost

### Visuals

- Top Product Categories
- Revenue Share by Category
- Monthly Category Sales
- Price vs Freight Analysis

---

# 📈 Excel Dashboard

Interactive dashboard built using:

- Power Query
- Power Pivot
- Pivot Tables
- Pivot Charts
- Slicers
- Advanced Excel Formulas
- VBA Refresh Automation

### Dashboard KPIs

- Total Revenue
- Total Orders
- Total Customers
- Average Order Value

---

# 🐍 Python ETL Pipeline

### Extract

- Read multiple CSV files

### Transform

- Remove duplicates
- Handle missing values
- Convert data types
- Create Month & Year
- Calculate Delivery Days
- Feature Engineering

### Load

- Export cleaned dataset
- Load into MySQL

---

# 🗄️ SQL Analysis

Implemented:

- Aggregate Functions
- GROUP BY
- HAVING
- JOINS
- Views
- Stored Procedures
- Indexes

Business analysis includes:

- Monthly Sales
- Customer Revenue
- Payment Analysis
- Product Performance
- State Revenue

---

# 📊 Key Business Insights

- Credit Card is the dominant payment method.
- São Paulo generates the highest revenue.
- A small percentage of customers contribute a large share of total revenue.
- Revenue varies significantly across product categories.
- Monthly sales reveal seasonal trends.

---

# 🚀 How to Run the Project

## 1. Clone Repository

```bash
git clone https://github.com/YOUR_USERNAME/Retail-Analytics-Dashboard.git
```

## 2. Install Python Dependencies

```bash
pip install pandas numpy matplotlib sqlalchemy pymysql
```

## 3. Run ETL Pipeline

```bash
python python_etl/main_pipeline.py
```

## 4. Import Cleaned Data into MySQL

Execute:

- schema.sql
- analysis_queries.sql
- views.sql
- procedures.sql

## 5. Open Dashboards

- Open `Retail_Analytics_Dashboard.pbix` in Power BI Desktop.
- Open `Executive_Dashboard.xlsm` in Microsoft Excel and enable macros.

---

# 📷 Dashboard Screenshots

## Executive Overview

![Executive Overview](dashboard_images/executive_overview.png)

---

## Customer Insights

![Customer Insights](dashboard_images/customer_insights.png)

---

## Product Performance

![Product Performance](dashboard_images/product_performance.png)

---

## Excel Dashboard

![Excel Dashboard](dashboard_images/excel_dashboard.png)

---

# 🎯 Future Enhancements

- Real-time database integration
- Sales forecasting using Machine Learning
- Customer churn prediction
- Inventory optimization
- Cloud deployment using Azure or AWS

---

# 👩‍💻 Author

**Namrita Singh**

- MSc Statistics
- Data Analyst | Python | SQL | Power BI | Excel
- GitHub: https://github.com/namritasingh1218

---
