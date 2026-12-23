# Airline Flight Operations & Performance Analysis Using SQL

## 1. Project Overview

This project focuses on analyzing airline flight operations and performance using SQL. The main purpose is to understand flight operations, evaluate airline performance, identify flight delays and cancellations, and analyze route and airport-level performance.

The project uses a **synthetic airline operations dataset** containing airline, airport, route, and flight information.

The dataset covers the period from **January 1, 2026, to March 31, 2026**.

SQL queries are used to transform the raw operational data into meaningful business insights that can help understand airline performance and operational challenges.

## 2. Problem Statement

Airline operations involve multiple factors such as flight delays, cancellations, airport congestion, route performance, and airline efficiency.

Analyzing these factors manually can be difficult when dealing with multiple related datasets.

This project uses SQL to analyze airline operational data and answer important business questions, helping identify performance trends and areas that may require operational improvement.

## 3. Project Objectives

- Analyze overall flight performance and flight status distribution.
- Compare flight volumes across different airlines.
- Identify airlines experiencing higher departure and arrival delays.
- Analyze airline-wise cancellation rates and cancellation reasons.
- Evaluate route performance and airport congestion.
- Identify the major causes of flight delays.
- Analyze monthly flight performance trends.
- Rank airlines based on average arrival delays.
- Identify routes with above-average arrival delays.
- Compare the overall operational performance of different airlines.

## 4. Dataset Description

The project uses a synthetic dataset containing four relational tables.

| Table Name | Description | Records |
|---|---|---:|
| airlines | Contains airline details such as name, designator, and fleet size. | 5 |
| airports | Contains airport details such as airport code, city, size category, and congestion factor. | 10 |
| routes | Contains route information, including origin, destination, airline, and distance. | 24 |
| flights | Contains flight-level information such as flight date, route, status, delays, and cancellation details. | 575 |
| **Total** | **Total records across all four tables** | **614** |

### Dataset Period

January 1, 2026 – March 31, 2026.

### Important Note

The dataset is synthetic and is used for SQL learning and business case study purposes. It does not represent actual airline operational records.

## 5. Database Schema and Relationships

The project uses a relational database named `airline_case_study`.

The database contains four tables connected through primary and foreign key relationships.

### Table Relationships

- `airlines.id` is related to `routes.airline_id`.
- `routes.id` is related to `flights.route_id`.
- `routes.origin` and `routes.destination` correspond to airport codes in `airports.code`.

### Relationship Flow

Airlines → Routes → Flights

Airports are also connected to Routes through the origin and destination airport codes.

These relationships allow information from multiple tables to be combined using SQL JOIN operations.

## 6. Data Validation and Quality Checks

Before performing business analysis, data validation checks were carried out using the `03_data_cleaning.sql` file.

The purpose was to check the quality, consistency, and reliability of the dataset.

The following checks were performed:

1. **Record Count Verification:** Checked the total number of records in all four tables.
2. **Duplicate Record Checks:** Checked whether primary key IDs contained duplicate records.
3. **Missing Value Checks:** Identified NULL values in important columns.
4. **Relationship Validation:** Checked foreign key relationships between airlines, routes, and flights.
5. **Flight Status Validation:** Reviewed the available flight statuses and their frequency.
6. **Delay Information Checks:** Examined missing departure delay, arrival delay, and delay cause information.
7. **Cancellation Checks:** Reviewed cancellation reasons separately.
8. **Date Range Validation:** Identified the earliest and latest flight dates.
9. **Invalid Numeric Value Checks:** Checked for invalid route distances, fleet sizes, and airport congestion factors.

### Data Validation Findings

- No duplicate primary key records were identified.
- No invalid airline-route or route-flight relationships were identified.
- No invalid airport codes were identified in route records.
- No missing mandatory fields were identified in the fields checked.
- The flight data covers January to March 2026.
- No invalid route distances, fleet sizes, or congestion factors were identified by the checks.

Some delay and cancellation-related columns contain NULL values. These were retained because NULL values can be legitimate when certain information does not apply to a flight's status. They were not automatically replaced.

**Conclusion:** The validation checks did not identify any issues requiring corrective data cleaning.

## 7. Tools and Technologies Used

| Tool / Technology | Purpose |
|---|---|
| MySQL | Database management and SQL analysis |
| MySQL Workbench | Database creation, query execution, and result verification |
| SQL | Data validation, querying, and business analysis |
| GitHub | Project version control and portfolio publishing |

## 8. SQL Concepts Used

The project demonstrates the use of the following SQL concepts:

- SELECT and WHERE statements
- ORDER BY
- GROUP BY and HAVING
- Aggregate functions: COUNT(), SUM(), AVG(), MIN(), MAX()
- INNER JOIN and LEFT JOIN
- CASE WHEN statements
- Conditional aggregation
- DISTINCT
- ROUND()
- DATE_FORMAT()
- Common Table Expressions (CTEs)
- Subqueries
- Window functions
- ROW_NUMBER()
- PARTITION BY

These concepts are used to filter, combine, summarize, compare, and analyze airline operational data.

## 9. Project Workflow

The project follows these steps:

1. Collected and organized the synthetic airline dataset.
2. Created the `airline_case_study` database in MySQL.
3. Imported the four dataset tables.
4. Performed data validation and quality checks.
5. Established relationships between the tables.
6. Wrote SQL queries to answer 12 business questions.
7. Analyzed query results to identify operational trends.
8. Prepared result tables and documented key findings.
9. Organized the project files for GitHub publication.

## 10. Project Files

The project is organized into the following main sections:

- **Raw dataset:** Contains the original SQL dataset file.
- **sql:** Contains database creation, dataset import, data validation, and business analysis SQL scripts.
- **Documentation:** Contains project documentation and business questions with insights.
- **result_tables:** Contains visual representations of SQL query results.
- **PowerBi_Dashboard:** Reserved for the Power BI dashboard component of the project.
- **screenshots:** Contains supporting screenshots from the SQL analysis process.

## 11. Conclusion

This project demonstrates how SQL can be used to analyze airline flight operations and convert structured data into meaningful business insights.

Through data validation, table relationships, joins, aggregate functions, CTEs, subqueries, and window functions, the project evaluates airline performance, flight delays, cancellations, route activity, and monthly trends.

The project provides practical experience in relational database analysis and demonstrates the application of SQL to business-oriented data analysis problems.