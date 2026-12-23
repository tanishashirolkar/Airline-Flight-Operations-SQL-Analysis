
USE airline_case_study;

-- Check all four tables
SHOW TABLES;

-- Check airline records
SELECT * FROM airlines;

-- Check airport records
SELECT * FROM airports;

-- Check route records
SELECT * FROM routes;

-- Check flight records
SELECT * FROM flights;




USE airline_case_study;

SELECT 'airlines' AS table_name, COUNT(*) AS total_records
FROM airlines

UNION ALL

SELECT 'airports', COUNT(*)
FROM airports

UNION ALL

SELECT 'routes', COUNT(*)
FROM routes

UNION ALL

SELECT 'flights', COUNT(*)
FROM flights;



-- ============================================================
-- PROJECT NAME : AIRLINE - FLIGHT OPERATIONS ANALYSIS
-- PROJECT TYPE : SQL BUSINESS CASE STUDY
-- DATABASE     : airline_case_study
-- TOOL         : MySQL Workbench
-- NOTE         : Analysis uses a synthetic sample dataset.
-- ============================================================


USE airline_case_study;


-- ============================================================
-- BUSINESS QUESTION 1: OVERALL FLIGHT STATISTICS
-- ============================================================
--
-- BUSINESS REQUIREMENT:
-- The airline management wants to understand the overall
-- performance of flight operations.
--
-- OBJECTIVE:
-- 1. Calculate total number of flights.
-- 2. Count on-time flights.
-- 3. Count delayed flights.
-- 4. Count cancelled flights.
-- 5. Count diverted flights.
-- 6. Calculate the percentage of each flight status.
--
-- SQL CONCEPTS USED:
-- COUNT(), SUM(), CASE WHEN, ROUND()
-- Conditional Aggregation
--
-- ============================================================


-- STEP 1: IDENTIFY ALL UNIQUE FLIGHT STATUSES
-- Purpose: Understand the different flight statuses
-- available in our dataset.

SELECT DISTINCT status
FROM flights;


-- STEP 2: CALCULATE OVERALL FLIGHT STATISTICS
-- Purpose: Count flights according to their status.

SELECT

    COUNT(*) AS total_flights,

    SUM(CASE
        WHEN status = 'on_time' THEN 1
        ELSE 0
    END) AS on_time_flights,

    SUM(CASE
        WHEN status = 'delayed' THEN 1
        ELSE 0
    END) AS delayed_flights,

    SUM(CASE
        WHEN status = 'cancelled' THEN 1
        ELSE 0
    END) AS cancelled_flights,

    SUM(CASE
        WHEN status = 'diverted' THEN 1
        ELSE 0
    END) AS diverted_flights

FROM flights;


-- STEP 3: CALCULATE FLIGHT STATUS PERCENTAGES
-- Purpose: Understand the percentage contribution
-- of each flight status to total flights.

SELECT

    COUNT(*) AS total_flights,

    ROUND(
        SUM(CASE WHEN status = 'on_time' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS on_time_percentage,

    ROUND(
        SUM(CASE WHEN status = 'delayed' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS delayed_percentage,

    ROUND(
        SUM(CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS cancelled_percentage,

    ROUND(
        SUM(CASE WHEN status = 'diverted' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS diverted_percentage

FROM flights;


-- ============================================================
-- BUSINESS INSIGHTS:
--
-- 1. Total flights recorded: 575
-- 2. On-time flights: 395
-- 3. Delayed flights: 142
-- 4. Cancelled flights: 28
-- 5. Diverted flights: 10
--
-- KEY FINDING:
-- Approximately 68.70% of flights operated on time.
-- Flight delays are an important area for operational
-- improvement in this sample dataset.
--
-- ============================================================
-- END OF BUSINESS QUESTION 1
-- ============================================================

-- ============================================================
-- AIRLINE: FLIGHT OPERATIONS ANALYSIS
-- PROJECT TYPE : SQL BUSINESS CASE STUDY
-- DATABASE     : airline_case_study
-- TOOL         : MySQL Workbench
-- ============================================================

USE airline_case_study;


-- ============================================================
-- BUSINESS QUESTION 2: AIRLINE PERFORMANCE ANALYSIS
-- ============================================================
--
-- BUSINESS REQUIREMENT:
-- Management wants to identify which airlines operate the
-- highest number of flights.
--
-- OBJECTIVE:
-- 1. Display airline names.
-- 2. Count flights operated by each airline.
-- 3. Arrange airlines from highest to lowest flight count.
--
-- SQL CONCEPTS:
-- INNER JOIN, GROUP BY, COUNT(), ORDER BY
--
-- RELATIONSHIP:
-- airlines -> routes -> flights
-- ============================================================

SELECT
    a.name AS airline_name,
    COUNT(f.id) AS total_flights

FROM airlines a

INNER JOIN routes r
    ON a.id = r.airline_id

INNER JOIN flights f
    ON r.id = f.route_id

GROUP BY
    a.id, a.name

ORDER BY
    total_flights DESC;


-- ============================================================
-- BUSINESS QUESTION 3: FLIGHT DELAY ANALYSIS
-- ============================================================
--
-- BUSINESS REQUIREMENT:
-- Management wants to identify airlines experiencing
-- higher departure and arrival delays.
--
-- OBJECTIVE:
-- 1. Calculate average departure delay.
-- 2. Calculate average arrival delay.
-- 3. Count delayed flights for each airline.
--
-- SQL CONCEPTS:
-- INNER JOIN, AVG(), COUNT(), CASE, GROUP BY, ORDER BY
--
-- NOTE:
-- AVG() ignores NULL values. Delay averages are calculated
-- using available delay records.
-- ============================================================

SELECT
    a.name AS airline_name,

    COUNT(CASE
        WHEN f.status = 'delayed' THEN 1
    END) AS delayed_flights,

    ROUND(AVG(CASE
        WHEN f.status = 'delayed'
        THEN f.dep_delay_min
    END), 2) AS avg_departure_delay,

    ROUND(AVG(CASE
        WHEN f.status = 'delayed'
        THEN f.arr_delay_min
    END), 2) AS avg_arrival_delay

FROM airlines a

INNER JOIN routes r
    ON a.id = r.airline_id

INNER JOIN flights f
    ON r.id = f.route_id

GROUP BY
    a.id, a.name

ORDER BY
    avg_arrival_delay DESC;


-- ============================================================
-- BUSINESS QUESTION 4: FLIGHT CANCELLATION ANALYSIS
-- ============================================================
--
-- BUSINESS REQUIREMENT:
-- Management wants to understand cancellation performance
-- and identify the most common cancellation reasons.
--
-- OBJECTIVE:
-- 1. Calculate total cancellations per airline.
-- 2. Calculate cancellation percentage.
-- 3. Identify common cancellation reasons.
--
-- SQL CONCEPTS:
-- JOIN, CASE, SUM(), COUNT(), GROUP BY, ORDER BY
-- CONDITIONAL AGGREGATION
-- ============================================================


-- STEP 1: AIRLINE-WISE CANCELLATION ANALYSIS

SELECT
    a.name AS airline_name,

    COUNT(f.id) AS total_flights,

    SUM(CASE
        WHEN f.status = 'cancelled' THEN 1
        ELSE 0
    END) AS cancelled_flights,

    ROUND(
        SUM(CASE
            WHEN f.status = 'cancelled' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(f.id), 2
    ) AS cancellation_percentage

FROM airlines a

INNER JOIN routes r
    ON a.id = r.airline_id

INNER JOIN flights f
    ON r.id = f.route_id

GROUP BY
    a.id, a.name

ORDER BY
    cancellation_percentage DESC;


-- STEP 2: MOST COMMON CANCELLATION REASONS

SELECT
    cancel_reason,
    COUNT(*) AS total_cancellations

FROM flights

WHERE status = 'cancelled'
  AND cancel_reason IS NOT NULL

GROUP BY cancel_reason

ORDER BY total_cancellations DESC;


-- ============================================================
-- BUSINESS QUESTION 5: ROUTE PERFORMANCE ANALYSIS
-- ============================================================
--
-- BUSINESS REQUIREMENT:
-- Management wants to identify busy routes and understand
-- the distance covered by different flight routes.
--
-- OBJECTIVE:
-- 1. Calculate total flights on each route.
-- 2. Display origin and destination airports.
-- 3. Compare route distance alongside flight volume.
--
-- SQL CONCEPTS:
-- JOIN, COUNT(), GROUP BY, ORDER BY
-- ============================================================

SELECT
    r.id AS route_id,
    r.origin AS origin_airport,
    r.destination AS destination_airport,
    a.name AS airline_name,

    r.distance_miles,

    COUNT(f.id) AS total_flights

FROM routes r

INNER JOIN airlines a
    ON r.airline_id = a.id

LEFT JOIN flights f
    ON r.id = f.route_id

GROUP BY
    r.id,
    r.origin,
    r.destination,
    a.name,
    r.distance_miles

ORDER BY
    total_flights DESC,
    r.distance_miles DESC;


-- ============================================================
-- BUSINESS QUESTION 6: AIRPORT CONGESTION ANALYSIS
-- ============================================================
--
-- BUSINESS REQUIREMENT:
-- Management wants to understand airport congestion
-- and its relationship with departure delays.
--
-- OBJECTIVE:
-- 1. Display airport codes and cities.
-- 2. Display congestion factors.
-- 3. Count flights departing from each airport.
-- 4. Calculate average departure delay.
--
-- SQL CONCEPTS:
-- LEFT JOIN, AVG(), COUNT(), GROUP BY, ORDER BY
--
-- RELATIONSHIP:
-- airports.code = routes.origin
-- routes.id = flights.route_id
-- ============================================================

SELECT
    ap.code AS airport_code,
    ap.city AS airport_city,

    ap.size_class,
    ap.congestion_factor,

    COUNT(f.id) AS total_departing_flights,

    ROUND(AVG(f.dep_delay_min), 2)
        AS avg_departure_delay

FROM airports ap

LEFT JOIN routes r
    ON ap.code = r.origin

LEFT JOIN flights f
    ON r.id = f.route_id

GROUP BY
    ap.id,
    ap.code,
    ap.city,
    ap.size_class,
    ap.congestion_factor

ORDER BY
    ap.congestion_factor DESC;


-- ============================================================
-- BUSINESS QUESTION 7: FLIGHT DELAY CAUSE ANALYSIS
-- ============================================================
--
-- BUSINESS REQUIREMENT:
-- Management wants to identify the major reasons
-- responsible for flight delays.
--
-- OBJECTIVE:
-- 1. Identify different delay causes.
-- 2. Count delayed flights for each cause.
-- 3. Calculate average delay minutes.
--
-- SQL CONCEPTS:
-- WHERE, GROUP BY, COUNT(), AVG(), ORDER BY
-- ============================================================

SELECT
    delay_cause,

    COUNT(*) AS total_delayed_flights,

    ROUND(AVG(late_min), 2)
        AS avg_delay_minutes

FROM flights

WHERE status = 'delayed'
  AND delay_cause IS NOT NULL

GROUP BY delay_cause

ORDER BY total_delayed_flights DESC;


-- ============================================================
-- BUSINESS QUESTION 8: MONTHLY FLIGHT TREND ANALYSIS
-- ============================================================
--
-- BUSINESS REQUIREMENT:
-- Management wants to understand how flight activity
-- and delay performance change month-wise.
--
-- OBJECTIVE:
-- 1. Calculate monthly flight volume.
-- 2. Count on-time flights.
-- 3. Count delayed and cancelled flights.
-- 4. Calculate average arrival delay.
--
-- SQL CONCEPTS:
-- DATE_FORMAT(), COUNT(), SUM(), AVG(), GROUP BY
-- ============================================================

SELECT

    DATE_FORMAT(flight_date, '%Y-%m') AS flight_month,

    COUNT(*) AS total_flights,

    SUM(CASE
        WHEN status = 'on_time' THEN 1
        ELSE 0
    END) AS on_time_flights,

    SUM(CASE
        WHEN status = 'delayed' THEN 1
        ELSE 0
    END) AS delayed_flights,

    SUM(CASE
        WHEN status = 'cancelled' THEN 1
        ELSE 0
    END) AS cancelled_flights,

    ROUND(AVG(arr_delay_min), 2)
        AS avg_arrival_delay

FROM flights

GROUP BY
    DATE_FORMAT(flight_date, '%Y-%m')

ORDER BY flight_month;


-- ============================================================
-- BUSINESS QUESTION 9: TOP PERFORMING AIRLINES
-- ============================================================
--
-- BUSINESS REQUIREMENT:
-- Management wants to rank airlines based on their
-- average arrival delay.
--
-- OBJECTIVE:
-- 1. Calculate average arrival delay per airline.
-- 2. Rank airlines based on delay performance.
-- 3. Identify airlines with lower average delays.
--
-- SQL CONCEPTS:
-- CTE, AVG(), RANK(), OVER(), ORDER BY
-- WINDOW FUNCTIONS
--
-- NOTE:
-- Lower average arrival delay indicates better performance.
-- Average uses all non-NULL arrival-delay records, not only
-- flights whose status is delayed.
-- ============================================================

WITH airline_delay AS (

    SELECT
        a.id AS airline_id,
        a.name AS airline_name,

        AVG(f.arr_delay_min) AS avg_arrival_delay

    FROM airlines a

    INNER JOIN routes r
        ON a.id = r.airline_id

    INNER JOIN flights f
        ON r.id = f.route_id

    WHERE f.arr_delay_min IS NOT NULL

    GROUP BY
        a.id, a.name
)

SELECT

    airline_name,

    ROUND(avg_arrival_delay, 2)
        AS avg_arrival_delay,

    RANK() OVER (
        ORDER BY avg_arrival_delay ASC
    ) AS airline_rank

FROM airline_delay

ORDER BY airline_rank;


-- ============================================================
-- BUSINESS QUESTION 10: ROUTES WITH ABOVE-AVERAGE DELAYS
-- ============================================================
--
-- BUSINESS REQUIREMENT:
-- Management wants to identify routes where the average
-- arrival delay is higher than the overall network average.
--
-- OBJECTIVE:
-- 1. Calculate average arrival delay for each route.
-- 2. Compare it with the overall average.
-- 3. Identify routes with higher-than-average delays.
--
-- SQL CONCEPTS:
-- SUBQUERY, AVG(), GROUP BY, HAVING
-- ============================================================

SELECT

    r.id AS route_id,
    r.origin AS origin_airport,
    r.destination AS destination_airport,

    ROUND(AVG(f.arr_delay_min), 2)
        AS route_avg_delay

FROM routes r

INNER JOIN flights f
    ON r.id = f.route_id

WHERE f.arr_delay_min IS NOT NULL

GROUP BY
    r.id,
    r.origin,
    r.destination

HAVING AVG(f.arr_delay_min) > (

    SELECT AVG(arr_delay_min)
    FROM flights
    WHERE arr_delay_min IS NOT NULL

)

ORDER BY route_avg_delay DESC;



-- ============================================================
-- BUSINESS QUESTION 11: WORST-PERFORMING ROUTE PER AIRLINE
-- ============================================================
--
-- BUSINESS REQUIREMENT:
-- Identify the most problematic route for each airline.
--
-- OBJECTIVE:
-- 1. Calculate average arrival delay for each route.
-- 2. Rank routes within each airline.
-- 3. Identify the route with the highest average delay.
--
-- SQL CONCEPTS:
-- CTE, ROW_NUMBER(), PARTITION BY, JOIN
-- ============================================================

WITH route_performance AS (

    SELECT
        a.id AS airline_id,
        a.name AS airline_name,
        r.id AS route_id,
        r.origin AS origin_airport,
        r.destination AS destination_airport,

        AVG(f.arr_delay_min) AS avg_arrival_delay

    FROM airlines a

    INNER JOIN routes r
        ON a.id = r.airline_id

    INNER JOIN flights f
        ON r.id = f.route_id

    WHERE f.arr_delay_min IS NOT NULL

    GROUP BY
        a.id, a.name,
        r.id, r.origin, r.destination
),

ranked_routes AS (

    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY airline_id
            ORDER BY avg_arrival_delay DESC
        ) AS route_rank

    FROM route_performance
)

SELECT
    airline_name,
    route_id,
    origin_airport,
    destination_airport,
    ROUND(avg_arrival_delay, 2) AS avg_arrival_delay

FROM ranked_routes

WHERE route_rank = 1

ORDER BY avg_arrival_delay DESC;


-- ============================================================
-- BUSINESS QUESTION 12: FINAL AIRLINE PERFORMANCE SUMMARY
-- ============================================================
--
-- BUSINESS REQUIREMENT:
-- Management wants one consolidated report to compare
-- the operational performance of all airlines.
--
-- OBJECTIVE:
-- 1. Calculate total flights per airline.
-- 2. Count on-time, delayed and cancelled flights.
-- 3. Calculate on-time percentage.
-- 4. Calculate average departure and arrival delays.
--
-- SQL CONCEPTS:
-- MULTIPLE JOINS, CASE, SUM(), COUNT(), AVG(),
-- GROUP BY, ROUND(), CONDITIONAL AGGREGATION
--
-- PURPOSE:
-- This query provides a consolidated business report
-- for airline performance comparison.
-- ============================================================

SELECT

    a.name AS airline_name,

    COUNT(f.id) AS total_flights,

    SUM(CASE
        WHEN f.status = 'on_time' THEN 1
        ELSE 0
    END) AS on_time_flights,

    SUM(CASE
        WHEN f.status = 'delayed' THEN 1
        ELSE 0
    END) AS delayed_flights,

    SUM(CASE
        WHEN f.status = 'cancelled' THEN 1
        ELSE 0
    END) AS cancelled_flights,

    SUM(CASE
        WHEN f.status = 'diverted' THEN 1
        ELSE 0
    END) AS diverted_flights,

    ROUND(
        SUM(CASE
            WHEN f.status = 'on_time' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(f.id), 2
    ) AS on_time_percentage,

    ROUND(AVG(CASE
        WHEN f.status = 'delayed'
        THEN f.dep_delay_min
    END), 2) AS avg_departure_delay,

    ROUND(AVG(CASE
        WHEN f.status = 'delayed'
        THEN f.arr_delay_min
    END), 2) AS avg_arrival_delay

FROM airlines a

INNER JOIN routes r
    ON a.id = r.airline_id

INNER JOIN flights f
    ON r.id = f.route_id

GROUP BY
    a.id, a.name

ORDER BY
    on_time_percentage DESC;



-- ============================================================
-- END OF AIRLINE SQL BUSINESS CASE STUDY
-- ============================================================
