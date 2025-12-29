# FlexiMart Data Architecture Project

**Student Name:** Mohammad Anish 
**Student ID:**   bitsom_ba_25071712
**Email:** anishkhan16155@gmail.com  
**Date:** December 29, 2025

## Project Overview

This project implements a complete data engineering pipeline for FlexiMart, an e-commerce company. The solution includes ETL data processing, relational database design, NoSQL analysis, and a dimensional data warehouse for analytics. The project demonstrates end-to-end data engineering skills including data cleaning, schema design, SQL querying, MongoDB operations, and OLAP analytics.

## Repository Structure

```
fleximart/
├── README.md                           # This file
├── data/                               # Input data files
│   ├── customers_raw.csv
│   ├── products_raw.csv
│   └── sales_raw.csv
│
├── part1-database-etl/
│   ├── etl_pipeline.ipynb              # ETL Jupyter notebook
│   ├── schema_documentation.md          # Database schema docs
│   ├── business_queries.sql            # Business intelligence queries
│   └── data_quality_report.txt         # Generated quality report
│
├── part2-nosql/
│   ├── nosql_analysis.md               # Theory analysis
│   ├── mongodb_operations.js           # MongoDB operations
│   └── products_catalog.json           # Sample MongoDB data
│
└── part3-datawarehouse/
    ├── star_schema_design.md           # Star schema documentation
    ├── warehouse_schema.sql            # DW schema creation
    ├── warehouse_data.sql              # Sample DW data
    └── analytics_queries.sql           # OLAP queries
```

## Technologies Used

- **Python 3.x**: ETL pipeline development
- **Libraries**: pandas, mysql-connector-python
- **MySQL 8.0**: Relational database (OLTP & Data Warehouse)
- **MongoDB 6.0**: NoSQL document database
- **Jupyter Notebook**: Interactive development environment

## Setup Instructions

### Prerequisites

```bash
# Install Python libraries
pip install pandas mysql-connector-python

# Install MongoDB (if not already installed)
# Download from: https://www.mongodb.com/try/download/community
```

### Part 1: Database Setup and ETL

```bash
# 1. Ensure MySQL is running
mysql -u root -p

# 2. Run the ETL pipeline
# Open etl_pipeline.ipynb in Jupyter Notebook and run all cells
jupyter notebook part1-database-etl/etl_pipeline.ipynb

# 3. Verify database creation
mysql -u root -p -e "USE fleximart; SHOW TABLES;"

# 4. Run business queries
mysql -u root -p fleximart < part1-database-etl/business_queries.sql
```

### Part 2: MongoDB Setup

```bash
# 1. Start MongoDB service
mongod

# 2. Import sample data
mongoimport --db fleximart_catalog --collection products --file part2-nosql/products_catalog.json --jsonArray

# 3. Run MongoDB operations
mongosh < part2-nosql/mongodb_operations.js
```

### Part 3: Data Warehouse Setup

```bash
# 1. Create data warehouse schema
mysql -u root -p < part3-datawarehouse/warehouse_schema.sql

# 2. Load sample data
mysql -u root -p fleximart_dw < part3-datawarehouse/warehouse_data.sql

# 3. Run analytics queries
mysql -u root -p fleximart_dw < part3-datawarehouse/analytics_queries.sql
```

## Key Features

### Part 1: ETL Pipeline
- ✅ Cleaned 3 CSV files with data quality issues
- ✅ Handled duplicates, missing values, and inconsistent formats
- ✅ Standardized phone numbers (+91-XXXXXXXXXX)
- ✅ Normalized date formats (YYYY-MM-DD)
- ✅ Loaded data into MySQL with proper foreign key relationships
- ✅ Generated comprehensive data quality report

### Part 2: NoSQL Analysis
- ✅ Analyzed RDBMS limitations for flexible product catalogs
- ✅ Justified MongoDB benefits for schema flexibility
- ✅ Implemented 5 MongoDB operations including aggregations
- ✅ Demonstrated embedded documents for product reviews

### Part 3: Data Warehouse
- ✅ Designed star schema with 1 fact table and 3 dimension tables
- ✅ Implemented surrogate keys for dimension management
- ✅ Created 30 date records with weekend flags
- ✅ Loaded 15 products across 3 categories
- ✅ Generated 40 sales transactions with realistic patterns
- ✅ Built OLAP queries for drill-down and customer segmentation

## Key Learnings

1. **Data Quality Management**: Learned the importance of data cleaning and standardization in ETL processes. Handling missing values and duplicates requires careful consideration of business rules.

2. **Database Normalization**: Understood how 3NF eliminates data redundancy and prevents update/insert/delete anomalies. Foreign key relationships maintain referential integrity.

3. **NoSQL vs SQL Trade-offs**: Recognized that NoSQL databases like MongoDB excel at flexible schemas and embedded documents, while relational databases provide strong consistency and complex joins.

4. **Dimensional Modeling**: Star schemas optimize analytical queries through denormalization. Surrogate keys provide flexibility for slowly changing dimensions.

## Challenges Faced

1. **Date Format Inconsistencies**: The source data had multiple date formats (YYYY-MM-DD, DD/MM/YYYY, MM-DD-YYYY). Solution: Created a robust date parsing function that tries multiple formats.

2. **Foreign Key Mapping**: When loading sales data, needed to map old IDs (C001, P001) to new auto-increment IDs. Solution: Created mapping dictionaries during customer and product loading phases.

3. **MongoDB Aggregation Complexity**: Calculating average ratings from nested review arrays required understanding MongoDB's aggregation pipeline. Solution: Used $avg operator with array field notation.

4. **Window Functions for Cumulative Revenue**: MySQL window functions have specific syntax requirements. Solution: Used SUM() OVER (ORDER BY month) for running totals.

## Database Statistics

### OLTP Database (fleximart)
- Customers: 20+ records
- Products: 15+ records  
- Orders: 30+ records
- Order Items: 30+ records

### Data Warehouse (fleximart_dw)
- Date Dimension: 30 dates
- Product Dimension: 15 products
- Customer Dimension: 12 customers
- Sales Facts: 40 transactions

## Future Enhancements

- Implement incremental ETL for daily data updates
- Add data validation rules and constraints
- Create automated data quality monitoring
- Build visualization dashboards using Tableau/Power BI
- Implement slowly changing dimensions (Type 2) for historical tracking


