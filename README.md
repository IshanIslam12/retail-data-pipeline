# Retail Data Pipeline & Analytics Project

## Overview

This project demonstrates an end-to-end data pipeline built using
**Python, PostgreSQL, and SQL**.\
The pipeline ingests raw retail transaction data from CSV files, loads
it into a PostgreSQL database, performs data validation and
transformations, and generates analytical insights using SQL.

The goal of this project is to simulate a real-world **data engineering
and analytics workflow**, including data ingestion, transformation, and
business analysis.

------------------------------------------------------------------------

## Technologies Used

-   Python
-   PostgreSQL
-   Pandas
-   SQLAlchemy
-   VS Code
-   SQL

------------------------------------------------------------------------

## Project Architecture

CSV Files\
↓\
Python ETL Pipeline\
↓\
PostgreSQL Raw Tables\
↓\
SQL Data Validation\
↓\
SQL Transformations\
↓\
Analytics Queries

------------------------------------------------------------------------

## Project Structure

retail-data-pipeline │ ├── data │ ├── customers.csv │ ├── products.csv │
└── orders.csv │ ├── python │ ├── load_data.py │ └──
db_config_example.py │ ├── sql │ ├── validation_checks.sql │ ├──
transformations.sql │ └── analytics_queries.sql │ ├── README.md └──
.gitignore

------------------------------------------------------------------------

## Pipeline Steps

### 1. Data Extraction

Raw retail data is stored as CSV files containing information about: -
Customers - Products - Orders

### 2. Data Loading

A Python ETL script (`load_data.py`) loads the CSV files into PostgreSQL
using **SQLAlchemy** and **Pandas**.

Raw tables created: - raw_customers - raw_products - raw_orders

### 3. Data Validation

SQL validation checks ensure data quality by identifying: - Duplicate
records - Missing values - Invalid quantities - Data consistency issues

Example query:

SELECT \* FROM raw_orders WHERE quantity \<= 0;

### 4. Data Transformation

Raw tables are cleaned and transformed into structured analytical
tables.

Clean tables created: - customers_clean - products_clean - orders_clean

### 5. Analytical Queries

SQL queries generate business insights such as: - Monthly revenue
trends - Top-selling products - Regional sales performance - Customer
lifetime value

Example query:

SELECT p.product_name, SUM(o.quantity \* p.price) AS revenue FROM
orders_clean o JOIN products_clean p ON o.product_id = p.product_id
GROUP BY p.product_name ORDER BY revenue DESC LIMIT 10;

------------------------------------------------------------------------

## Setup Instructions

### 1. Install Dependencies

pip install pandas sqlalchemy psycopg2

### 2. Configure Database Credentials

Rename: db_config_example.py

to: db_config.py

Then add your PostgreSQL credentials.

### 3. Create the PostgreSQL Database

CREATE DATABASE RetailDB;

### 4. Run the ETL Pipeline

python python/load_data.py

This will load the CSV data into PostgreSQL.

### 5. Run SQL Scripts

Execute the SQL files in this order: 1. validation_checks.sql 2.
transformations.sql 3. analytics_queries.sql

------------------------------------------------------------------------

## Skills Demonstrated

This project demonstrates experience with: - Building ETL pipelines -
Data ingestion with Python - PostgreSQL database design - Writing
advanced SQL queries - Data validation and cleaning - Analytical
reporting

------------------------------------------------------------------------

## Future Improvements

Potential improvements include: - Automating the pipeline with Airflow -
Adding data visualization dashboards - Implementing a data warehouse
star schema - Adding automated data validation tests

------------------------------------------------------------------------

## Author

Ishan Islam\
Computer Science \| Data Analytics \| Machine Learning
