# Data Warehouse and Analytics Project

Welcome to the **Data Warehouse and Analytics Project** repository! 🚀  
This project demonstrates a comprehensive data warehousing and analytics solution, from building a modern data warehouse in SQL Server to generating actionable insights. Designed as a portfolio project, it highlights industry best practices in data engineering and analytics.

You take raw files from two systems, a CRM and an ERP, and build one data warehouse in SQL Server. At the end, the data is clean and ready for analysis.

---
[LinkedIn](https://www.linkedin.com/in/ali-zafar-sec1/) | [GitHub](https://github.com/alizafarsec1)

## 📂 Repository Structure

```text
sql-data-warehouse-project/
├── 01_datasets/            # Six source CSV files (CRM and ERP)
│   ├── source_crm/         # Three files from the CRM system
│   └── source_erp/         # Three files from the ERP system
├── 02_docs/                # Project requirements, architecture diagrams, and data catalog
├── 03_scripts/             # SQL scripts organized by layer
│   ├── init_database.sql   # Creates the database and schemas (run first)
│   ├── bronze/             # Loads raw files into SQL Server
│   ├── silver/             # Cleans, standardizes, and prepares the data
│   └── gold/               # Builds star schema views/tables for analysis
└── 04_tests/               # Data quality and validation checks for Silver and Gold
```
 

##🏗️ Data Architecture
The data architecture for this project follows Medallion Architecture with Bronze, Silver, and Gold layers:

Bronze Layer: Stores raw data as-is from the source systems. Data is ingested from CSV files into the SQL Server database.

Silver Layer: Includes data cleansing, standardization, and normalization processes to prepare data for analysis.

Gold Layer: Houses business-ready data modeled into a star schema required for reporting and analytics.

##📖 Project Overview
In this project, you:

Design the Architecture: Build a modern data warehouse with three layers—Bronze, Silver, and Gold.

Build the ETL Pipelines: Load source CSV files and move data smoothly through each layer using SQL Server stored procedures.

Model the Data: Create dimension and fact views (dim_customers, dim_products, fact_sales) ready for reporting.

Analyze the Data: Answer business questions and generate insights using SQL queries.

##🛠️ Tools & Technologies
SQL Server & SSMS: Database engine and management interface for querying and ETL execution.

Git & GitHub: Version control and portfolio repository hosting.

Draw.io: Used for designing the high-level architecture, data flow, and star schema diagrams.

##🚀 Project Requirements
Building the Data Warehouse (Data Engineering)
Objective
Develop a modern data warehouse using SQL Server to consolidate sales data, enabling analytical reporting and informed decision-making.

Specifications
Data Sources: Import data from two source systems (ERP and CRM) provided as CSV files.

Data Quality: Cleanse and resolve data quality issues prior to analysis.

Integration: Combine both sources into a single, user-friendly data model designed for analytical queries.

Scope: Focus on the latest dataset only; historization of data is not required.

Documentation: Provide clear documentation of the data model to support both business stakeholders and analytics teams.

(For more details, refer to 02_docs/requirements.md.)

##BI: Analytics & Reporting (Data Analysis)
Objective
Develop SQL-based analytics to deliver detailed insights into:

Customer Behavior
 
Product Performance

Sales Trends

These insights empower stakeholders with key business metrics, enabling strategic decision-making.

🛡️ License
This project is licensed under the MIT License. You are free to use, modify, and share this project with proper attribution.

🌟 About Me
Hi, I'm Ali Zafar — a Data Engineering and SQL enthusiast passionate about building end-to-end ETL pipelines, scalable data warehouses, and clean analytical data models using SQL Server and Python. 

[![LinkedIn](https://shields.io)](https://www.linkedin.com/in/ali-zafar-sec1/)
[![GitHub](https://shields.io)](https://github.com/alizafarsec1)
