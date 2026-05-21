# Retail Sales SQL Analysis Project

## Overview

This project demonstrates SQL-based data analysis using a retail sales dataset. The project covers:

* Database creation
* Data import from CSV
* Data cleaning
* Exploratory data analysis (EDA)
* Business-focused SQL queries
* Window functions and aggregations
* Common reporting queries used in retail analytics

The project is written in PostgreSQL-compatible SQL.

---

## Project Structure

```text
.
├── sqlproject1.sql       # Main SQL project file
├── retail_sales.csv      # Dataset used in the project
└── README.md             # Project documentation
```

---

## Database Schema

### Table: `retail_sales`

| Column          | Data Type   | Description              |
| --------------- | ----------- | ------------------------ |
| transactions_id | INT         | Unique transaction ID    |
| sale_date       | DATE        | Date of sale             |
| sale_time       | TIME        | Time of sale             |
| customer_id     | INT         | Customer identifier      |
| gender          | VARCHAR(15) | Customer gender          |
| age             | INT         | Customer age             |
| category        | VARCHAR(50) | Product category         |
| quantity        | INT         | Quantity sold            |
| price_per_unit  | FLOAT       | Price per unit           |
| cogs            | FLOAT       | Cost of goods sold       |
| total_sale      | FLOAT       | Total transaction amount |

---

## Features Implemented

### 1. Database and Table Creation

* Drops existing table if present
* Creates `retail_sales` table with proper schema

### 2. Data Import

* Imports CSV data using PostgreSQL `\copy`

### 3. Data Cleaning

* Detects NULL values
* Replaces missing age values using average age
* Removes rows with remaining NULL values

### 4. Exploratory Data Analysis

* Total number of sales
* Total customers
* Distinct product categories

### 5. Business Analysis Queries

The project solves several real-world business questions:

1. Sales on a specific date
2. Clothing transactions with quantity filters
3. Total sales by category
4. Average customer age by category
5. High-value transactions
6. Transactions grouped by gender and category
7. Best-selling month per year using window functions
8. Top 5 customers by sales
9. Unique customers per category
10. Order distribution by time of day

---

## SQL Concepts Used

* SELECT statements
* WHERE filters
* Aggregate functions (`SUM`, `AVG`, `COUNT`)
* GROUP BY
* ORDER BY
* Common Table Expressions (CTEs)
* Window Functions (`RANK()`)
* Date and time functions
* Data cleaning operations

---

## Example Queries

### Total Sales by Category

```sql
select category,
       sum(total_sale) as total_sales,
       count(*) as total_orders
from retail_sales
group by category;
```

### Top 5 Customers by Sales

```sql
select customer_id,
       sum(total_sale) as sale_sum
from retail_sales
group by customer_id
order by sale_sum desc
limit 5;
```

---

## How to Run

### 1. Create Database

```sql
CREATE DATABASE retail_db;
```

### 2. Connect to Database

```bash
psql -U postgres -d retail_db
```

### 3. Run SQL File

```bash
\i sqlproject1.sql
```

## Tech Stack

* PostgreSQL
* SQL
* psql

---

## Author

Aprotim Biswas

---

## License

This project is open-source and available under the MIT License.

