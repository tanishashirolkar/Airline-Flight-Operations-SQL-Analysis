# Airline Flight Operations & Performance Analysis Using SQL

## 1. Project Overview

This project analyzes airline flight operations using SQL and MySQL
Workbench. The objective is to understand flight performance, identify
delay and cancellation patterns, compare airline performance, and
highlight routes that may require operational improvement.

The analysis uses a **synthetic flight operations dataset** containing
fictional airlines, airports, routes, and flight records. It covers the
period from **January 1, 2026 to March 31, 2026**.

The project focuses on practical SQL querying, data quality validation,
joins, aggregations, subqueries, Common Table Expressions (CTEs), and
window functions.

## 2. Project Objectives

-   Understand the overall flight status distribution.
-   Compare flight volumes across airlines.
-   Analyze departure and arrival delays.
-   Identify airline-wise cancellation rates and cancellation reasons.
-   Analyze route activity and airport congestion.
-   Identify the major causes of flight delays.
-   Compare monthly flight performance.
-   Rank airlines by average arrival delay.
-   Identify routes with above-average delays.
-   Find the worst-performing route for each airline.
-   Prepare a consolidated airline performance summary.

## 3. Tools & Technologies

  Tool / Technology   Purpose
  ------------------- --------------------------------------------------
  MySQL               Relational database management
  MySQL Workbench     SQL development and query execution
  SQL                 Data validation and business analysis
  GitHub              Project version control and portfolio publishing

### Database Schema

The database is named `airline_case_study` and contains four tables:

  -----------------------------------------------------------------------
  Table                               Description
  ----------------------------------- -----------------------------------
  `airlines`                          Airline details, designator, and
                                      fleet size

  `airports`                          Airport code, city, size class, and
                                      congestion factor

  `routes`                            Airline routes, origin,
                                      destination, and distance

  `flights`                           Flight date, route, status, and
                                      delay/cancellation details
  -----------------------------------------------------------------------

**Relationships**

-   `routes.airline_id` references `airlines.id`.
-   `flights.route_id` references `routes.id`.
-   `routes.origin` and `routes.destination` are matched with
    `airports.code` for airport analysis.

## 4. Dataset Description

The dataset contains **614 records across four tables**.

  Table         Number of Records
  ----------- -------------------
  Airlines                      5
  Airports                     10
  Routes                       24
  Flights                     575
  **Total**               **614**

**Dataset period:** January 2026 -- March 2026

**Important:** This is a synthetic dataset created for SQL practice and
business case study purposes. Airline, airport, and flight records
should not be interpreted as real-world operational data.

### Database Tables

![Database Tables](screenshots/01_database_tables.png)

### Record Count Verification

![Record Count
Verification](screenshots/02_record_count_verification.png)

## 5. Project Workflow

1.  Created the `airline_case_study` database.
2.  Imported the airline dataset into MySQL Workbench.
3.  Verified the four database tables and their record counts.
4.  Performed data quality checks for duplicates, missing values,
    invalid relationships, and numeric values.
5.  Wrote SQL queries to answer 12 business questions.
6.  Executed the queries and reviewed the results.
7.  Captured query outputs for project documentation.
8.  Prepared the project for GitHub publishing.

### Data Quality Validation

The `03_data_cleaning.sql` file contains checks for:

-   Total records in all four tables.
-   Duplicate primary key values.
-   Missing values in important columns.
-   Invalid airline and route relationships.
-   Invalid airport codes in routes.
-   Flight status distribution.
-   Missing delay and cancellation information.
-   Flight date range.
-   Invalid route distances, fleet sizes, and congestion factors.

The checks did not identify duplicate primary keys, orphan
relationships, or invalid numeric values. Some delay and cancellation
fields contain `NULL` values because those fields are not applicable to
every flight status. These values were retained rather than
automatically replaced.

### SQL Business Analysis

The main analysis is documented in `04_airline_sql_analysis.sql`. The 12
business questions are:

  ------------------------------------------------------------------------
                           No. Business Question     SQL Concepts
  ---------------------------- --------------------- ---------------------
                             1 What is the overall   `COUNT()`, `SUM()`,
                               flight performance?   `CASE WHEN`,
                                                     `ROUND()`

                             2 Which airlines        `INNER JOIN`,
                               operate the highest   `GROUP BY`,
                               number of flights?    `ORDER BY`

                             3 Which airlines        `JOIN`, `AVG()`,
                               experience higher     `CASE`, `GROUP BY`
                               departure and arrival 
                               delays?               

                             4 Which airlines have   `JOIN`, conditional
                               the highest           aggregation,
                               cancellation rates,   `GROUP BY`
                               and what are the      
                               common cancellation   
                               reasons?              

                             5 Which routes have the `JOIN`, `LEFT JOIN`,
                               highest flight        `COUNT()`, `GROUP BY`
                               activity, and what    
                               distances do they     
                               cover?                

                             6 How do airport        `LEFT JOIN`, `AVG()`,
                               congestion factors    `COUNT()`, `GROUP BY`
                               and departing flights 
                               compare?              

                             7 What are the major    `WHERE`, `GROUP BY`,
                               causes of flight      `COUNT()`, `AVG()`
                               delays?               

                             8 How does flight       `DATE_FORMAT()`,
                               performance change    `CASE`, aggregation
                               month by month?       

                             9 How do airlines rank  CTE, `AVG()`,
                               by average arrival    `RANK()`, `OVER()`
                               delay?                

                            10 Which routes have     Subquery, `AVG()`,
                               above-average arrival `GROUP BY`, `HAVING`
                               delays?               

                            11 What is the           CTE, `ROW_NUMBER()`,
                               worst-performing      `PARTITION BY`
                               route for each        
                               airline?              

                            12 What does a           Multiple joins,
                               consolidated airline  conditional
                               performance           aggregation, `AVG()`,
                               comparison show?      `GROUP BY`
  ------------------------------------------------------------------------

### Key SQL Analysis Results

#### Q1. Overall Flight Statistics

  Flight Status     Flights           Percentage
  --------------- --------- --------------------
  On-time               395               68.70%
  Delayed               142               24.70%
  Cancelled              28                4.87%
  Diverted               10                1.74%
  **Total**         **575**   **100% (rounded)**

![Overall Flight
Statistics](screenshots/04_overall_flight_statistics.png)

#### Q2. Airline-wise Flight Volume

  Airline               Total Flights
  ------------------- ---------------
  Northwind Connect               206
  Skylark Regional                152
  Harbor Jet                       77
  Meridale Air                     74
  Bluecrest Airways                66

#### Q3. Airline-wise Delay Analysis

Average delays below are calculated for delayed flights.

  Airline               Avg. Departure Delay (min)   Avg. Arrival Delay (min)
  ------------------- ---------------------------- --------------------------
  Skylark Regional                          115.70                     114.09
  Northwind Connect                         103.55                     102.53
  Bluecrest Airways                          99.69                      98.50
  Meridale Air                               64.44                      63.19
  Harbor Jet                                 52.92                      52.92

![Airline-wise Performance](screenshots/05_airline_wise_performance.png)

#### Q4. Flight Cancellation Analysis

Bluecrest Airways recorded the highest cancellation percentage at
**9.09%**. Northwind Connect recorded the lowest at **2.91%**.

  Cancellation Reason     Cancellations
  --------------------- ---------------
  Weather                            11
  Maintenance                         8
  Crew                                5
  Air traffic                         4

![Airline Cancellation
Analysis](screenshots/08_flight_cancellation_analysis.png)

#### Q5. Route Performance Analysis

The route-volume analysis identified **TPK--LYN (Route 23)** as the
busiest route, with 30 flights. The query also includes route distance
to support route comparisons.

![Route-wise Delay
Analysis](screenshots/06_route_wise_delay_analysis.png)

#### Q6. Airport Congestion Analysis

The airport congestion query compares airport congestion factors with
the number of departing flights and average departure delay. KVR
recorded the highest congestion factor of **1.45** and 118 departing
flights in the query results.

#### Q7. Flight Delay Causes

  Delay Cause       Delayed Flights
  --------------- -----------------
  Carrier                        51
  Late aircraft                  47
  Air traffic                    30
  Weather                        11
  Security                        3

![Flight Delay Causes](screenshots/09_flight_delay_causes.png)

#### Q8. Monthly Flight Performance

  ---------------------------------------------------------------------------
  Month             Total      On-time      Delayed    Cancelled Avg. Arrival
                  Flights      Flights      Flights      Flights  Delay (min)
  ---------- ------------ ------------ ------------ ------------ ------------
  January             205          141           49           11        25.86
  2026                                                           

  February            179          121           46            9        28.08
  2026                                                           

  March 2026          191          133           47            8        26.96
  ---------------------------------------------------------------------------

![Monthly Flight
Performance](screenshots/07_monthly_flight_performance.png)

#### Q9. Airline Performance Ranking

Average arrival delay is calculated using available non-NULL arrival
delay values.

    Rank Airline               Avg. Arrival Delay (min)
  ------ ------------------- --------------------------
       1 Harbor Jet                               10.48
       2 Meridale Air                             16.16
       3 Bluecrest Airways                        27.93
       4 Northwind Connect                        28.14
       5 Skylark Regional                         38.33

#### Q10. Routes with Above-average Delays

The query compares each route's average arrival delay with the overall
average arrival delay and returns routes above that benchmark. The
highest result shown was **BRQ--SLW**, with an average arrival delay of
**58.75 minutes**.

#### Q11. Worst-performing Route per Airline

  Airline             Route        Avg. Arrival Delay (min)
  ------------------- ---------- --------------------------
  Northwind Connect   BRQ--SLW                        58.75
  Skylark Regional    KVR--DNH                        56.93
  Bluecrest Airways   KVR--BRQ                        32.60
  Meridale Air        KVR--ASC                        18.46
  Harbor Jet          ASC--KVR                        14.95

![Worst Route per Airline](screenshots/11_worst_route_per_airline.png)

#### Q12. Final Airline Performance Summary

  -----------------------------------------------------------------------
  Airline            Flights        On-time      On-time %   Avg. Arrival
                                    Flights                   Delay (min)
  ----------- -------------- -------------- -------------- --------------
  Harbor Jet              77             58         75.32%          52.92

  Meridale                74             53         71.62%          63.19
  Air                                                      

  Northwind              206            146         70.87%         102.53
  Connect                                                  

  Bluecrest               66             43         65.15%          98.50
  Airways                                                  

  Skylark                152             95         62.50%         114.09
  Regional                                                 
  -----------------------------------------------------------------------

![Final Airline Performance
Summary](screenshots/12_final_airline_performance_summary.png)

## 6. Key Business Insights

-   **Overall operations:** 68.70% of the 575 flights were on time,
    while 24.70% were delayed.
-   **Flight volume:** Northwind Connect operated the highest number of
    flights (206).
-   **Delay performance:** Skylark Regional had the highest average
    arrival delay among delayed flights in the airline-wise delay
    analysis.
-   **Cancellations:** Bluecrest Airways had the highest cancellation
    percentage (9.09%).
-   **Cancellation reasons:** Weather was the most frequently recorded
    cancellation reason (11 cases).
-   **Delay causes:** Carrier-related issues were the most frequently
    recorded delay cause (51 flights), followed by late aircraft (47).
-   **Monthly trend:** February had the highest average arrival delay
    (28.08 minutes) among the three months.
-   **Airline ranking:** Harbor Jet had the lowest average arrival delay
    in the ranking query (10.48 minutes).
-   **Route-level performance:** The worst-route analysis identified one
    highest-delay route for each airline.

These findings describe the synthetic dataset and should not be
generalized to real airline operations.

## 7. Project Folder Structure

``` text
Airline-Flight-Operations-Analysis/
│
├── dataset/
│   ├── raw/
│   └── processed/
│
├── Documentation/
│
├── PowerBi_Dashboard/
│
├── screenshots/
│   ├── 01_database_tables.png
│   ├── 02_record_count_verification.png
│   ├── 03_flight_status_distribution.png
│   ├── 04_overall_flight_statistics.png
│   ├── 05_airline_wise_performance.png
│   ├── 06_route_wise_delay_analysis.png
│   ├── 07_monthly_flight_performance.png
│   ├── 08_flight_cancellation_analysis.png
│   ├── 09_flight_delay_causes.png
│   ├── 10_airline_performance_ranking.png
│   ├── 11_worst_route_per_airline.png
│   └── 12_final_airline_performance_summary.png
│
└── sql/
    ├── 01_create_database.sql
    ├── 02_import_dataset.sql
    ├── 03_data_cleaning.sql
    ├── 04_airline_sql_analysis.sql
    └── airline_dataset_mysql.sql
```

## 8. Project Outcome

This project demonstrates the use of SQL to validate a relational
dataset and answer business questions about airline flight operations.
It applies joins, aggregate functions, conditional logic, subqueries,
CTEs, and window functions to analyze flight status, airline
performance, delays, cancellations, routes, and monthly trends.

## 9. Future Improvements

-   Build an interactive Power BI dashboard for airline and route
    performance.
-   Add more time periods and operational records for deeper trend
    analysis.
-   Explore additional airport and route-level performance measures.
-   Extend the analysis with more detailed operational data when
    available.
