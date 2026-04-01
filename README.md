# 🛒 Zepto Inventory Analysis | SQL + Power BI Project

## 📌 Project Overview

This project focuses on analyzing inventory data from Zepto using SQL Server and Power BI.
The goal was to build a complete data pipeline from raw data ingestion to dashboard visualization.

The project demonstrates:

* Data Cleaning & Transformation
* Data Modeling (Star Schema)
* SQL-based Business Analysis
* Interactive Dashboard in Power BI

---

## 📂 Dataset

Dataset sourced from Kaggle:
🔗 https://www.kaggle.com/datasets/palvinder2006/zepto-inventory-dataset

---

## 🛠️ Tools & Technologies

* SQL Server (T-SQL)
* Power BI
* Excel (for CSV handling)

---

## ⚙️ Project Workflow

### 1. Data Ingestion

* Loaded raw CSV data into SQL Server using `BULK INSERT`
* Stored in staging table: `zepto_raw`

### 2. Data Transformation

* Converted data types (NVARCHAR → INT/DECIMAL)
* Cleaned invalid values
* Created structured table: `zepto`

### 3. Data Quality Checks

* Null value validation
* Price consistency checks
* Stock validation
* Duplicate detection

### 4. Data Modeling (Star Schema)

Created the following tables:

* `products` → Product details
* `dim_category` → Category dimension
* `product_category` → Bridge table
* `fact_inventory` → Fact table (metrics)

---

## 📊 Dashboard Features (Power BI)

* KPI Cards:

  * Total Products
  * Out of Stock Count
  * Average Discount %

* Visualizations:

  * Products by Category
  * Average Price by Category
  * Top Expensive Products
  * Stock Availability (Donut Chart)

---

## 📊 Dashboard Preview

![Dashboard](dashboard/dashboard_screenshot.png)

---

## 📈 Key Insights

* Personal Care and Paan Corner categories have higher average prices
* Cooking Essentials and Munchies dominate product count
* ~12% products are out of stock
* Average discount is ~7.6%
* High-value products are concentrated in specific categories

---

## 📁 Repository Structure

```bash
zepto-inventory-analysis/
│
├── dataset/
│   ├── zepto_v1.xlsx
│   ├── zepto_v2.csv
│
├── clean_csv_data/
│   ├── products.csv
│   ├── dim_category.csv
│   ├── fact_inventory.csv
│
├── sql_queries/
│   ├── 01_create_tables.sql
│   ├── 02_load_raw_data.sql
│   ├── 03_transform_clean_data.sql
│   ├── 04_data_quality_checks.sql
│   ├── 05_data_modeling.sql
│   ├── 06_analysis_queries.sql
│
├── dashboard/
│   ├── zepto_dashboard.pbix
│   ├── zepto_dashboard.pdf
│   ├── dashboard_screenshot.png
│
└── README.md
```

---

## 🚀 How to Use

### Option 1: SQL Setup

1. Run SQL scripts in order (01 → 06)
2. Load dataset into SQL Server
3. Connect Power BI to database

### Option 2: Direct Power BI

1. Use CSV files from `/clean_csv_data` folder
2. Load into Power BI
3. Build visuals directly

---

## 💡 Learnings

* Hands-on experience with ETL pipeline design
* Practical understanding of star schema modeling
* Improved SQL query optimization and analysis
* Built interactive dashboards for business insights

---

## ⭐ Project Highlights

* End-to-end data pipeline (Raw → Clean → Model → Visualize)
* Real-world dataset
* Business-focused analysis
* Clean and structured SQL code

---

## 👨‍💻 About Me

Hi, I'm Mandar Yangal — a data professional with 2 years of experience in data operations, validation, and backend processes. I have hands-on experience in SQL, Power BI, and Python, and have built end-to-end data projects involving data cleaning, transformation, modeling, and visualization.

Currently, I am expanding my skill set by learning Apache Spark (PySpark) on Databricks, focusing on big data processing and data engineering workflows. I am actively seeking opportunities in Data Analytics or Data Engineering roles where I can contribute to data-driven decision-making and continue growing in the data domain.

---

🔗 **Connect with me:**  

[![Portfolio](https://img.shields.io/badge/Portfolio-Visit-blue?style=for-the-badge)](https://my-portfolio-eight-lime-40.vercel.app/) [![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-blue?style=for-the-badge&logo=linkedin)](https://www.linkedin.com/in/mandar-yangal-a72098262) [![Instagram](https://img.shields.io/badge/Instagram-Follow-E4405F?style=for-the-badge&logo=instagram&logoColor=white)](https://www.instagram.com/mr.maddy150912/) [![Gmail](https://img.shields.io/badge/Gmail-Email-D14836?style=for-the-badge&logo=gmail&logoColor=white)](mailto:mandar.yangal15@gmail.com)

---

⭐ If you found this project useful, feel free to star the repository!
