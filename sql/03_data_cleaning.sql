
-- ============================================================
-- PROJECT: AIRLINE FLIGHT OPERATIONS ANALYSIS
-- FILE: 03_data_cleaning.sql
-- DATABASE: airline_case_study
-- TOOL: MySQL Workbench
-- ============================================================

USE airline_case_study;


-- ============================================================
-- SECTION 1: CHECK TOTAL RECORDS
-- ============================================================
-- OBJECTIVE:
-- Verify the number of records available in all four tables.
--
-- SQL CONCEPTS:
-- UNION ALL, COUNT(), GROUP BY is not required here.
-- ============================================================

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
-- SECTION 2: CHECK DUPLICATE RECORDS
-- ============================================================
-- OBJECTIVE:
-- Check whether primary key IDs contain duplicates.
--
-- SQL CONCEPTS:
-- GROUP BY, HAVING, COUNT()
--
-- EXPECTED RESULT:
-- No records should be returned.
-- ============================================================

-- Check duplicate airline IDs

SELECT id, COUNT(*) AS duplicate_count
FROM airlines
GROUP BY id
HAVING COUNT(*) > 1;


-- Check duplicate airport IDs

SELECT id, COUNT(*) AS duplicate_count
FROM airports
GROUP BY id
HAVING COUNT(*) > 1;


-- Check duplicate route IDs

SELECT id, COUNT(*) AS duplicate_count
FROM routes
GROUP BY id
HAVING COUNT(*) > 1;


-- Check duplicate flight IDs

SELECT id, COUNT(*) AS duplicate_count
FROM flights
GROUP BY id
HAVING COUNT(*) > 1;


-- ============================================================
-- SECTION 3: CHECK MISSING VALUES
-- ============================================================
-- OBJECTIVE:
-- Identify NULL values in important columns.
--
-- SQL CONCEPTS:
-- IS NULL, COUNT(), SUM()
-- ============================================================

-- Check missing values in airlines

SELECT
    SUM(id IS NULL) AS missing_id,
    SUM(name IS NULL) AS missing_name,
    SUM(designator IS NULL) AS missing_designator,
    SUM(fleet_size IS NULL) AS missing_fleet_size
FROM airlines;


-- Check missing values in airports

SELECT
    SUM(id IS NULL) AS missing_id,
    SUM(code IS NULL) AS missing_code,
    SUM(city IS NULL) AS missing_city,
    SUM(size_class IS NULL) AS missing_size_class,
    SUM(congestion_factor IS NULL) AS missing_congestion
FROM airports;


-- Check missing values in routes

SELECT
    SUM(id IS NULL) AS missing_id,
    SUM(origin IS NULL) AS missing_origin,
    SUM(destination IS NULL) AS missing_destination,
    SUM(airline_id IS NULL) AS missing_airline_id,
    SUM(distance_miles IS NULL) AS missing_distance
FROM routes;


-- Check missing values in flights

SELECT
    SUM(id IS NULL) AS missing_id,
    SUM(route_id IS NULL) AS missing_route_id,
    SUM(flight_number IS NULL) AS missing_flight_number,
    SUM(flight_date IS NULL) AS missing_flight_date,
    SUM(status IS NULL) AS missing_status
FROM flights;


-- ============================================================
-- SECTION 4: CHECK FOREIGN KEY RELATIONSHIPS
-- ============================================================
-- OBJECTIVE:
-- Verify that route and airline relationships are valid.
--
-- RELATIONSHIPS:
-- routes.airline_id -> airlines.id
-- flights.route_id -> routes.id
-- ============================================================

-- Check routes without a matching airline

SELECT r.*
FROM routes r

LEFT JOIN airlines a
    ON r.airline_id = a.id

WHERE a.id IS NULL;


-- Check flights without a matching route

SELECT f.*
FROM flights f

LEFT JOIN routes r
    ON f.route_id = r.id

WHERE r.id IS NULL;


-- Check routes with invalid airport codes

SELECT r.*
FROM routes r

LEFT JOIN airports ap1
    ON r.origin = ap1.code

LEFT JOIN airports ap2
    ON r.destination = ap2.code

WHERE ap1.code IS NULL
   OR ap2.code IS NULL;


-- ============================================================
-- SECTION 5: CHECK FLIGHT STATUS VALUES
-- ============================================================
-- OBJECTIVE:
-- Identify all unique flight statuses and their frequency.
--
-- SQL CONCEPTS:
-- DISTINCT, GROUP BY, COUNT()
-- ============================================================

SELECT
    status,
    COUNT(*) AS total_flights

FROM flights

GROUP BY status

ORDER BY total_flights DESC;


-- ============================================================
-- SECTION 6: CHECK MISSING DELAY INFORMATION
-- ============================================================
-- OBJECTIVE:
-- Understand missing values in delay-related columns.
--
-- IMPORTANT:
-- NULL does not automatically mean incorrect data.
-- For example, a cancelled flight may not have delay values.
-- ============================================================

SELECT

    COUNT(*) AS total_flights,

    SUM(dep_delay_min IS NULL)
        AS missing_departure_delay,

    SUM(arr_delay_min IS NULL)
        AS missing_arrival_delay,

    SUM(delay_cause IS NULL)
        AS missing_delay_cause,

    SUM(cancel_reason IS NULL)
        AS missing_cancel_reason

FROM flights;


-- ============================================================
-- SECTION 7: CHECK CANCELLATION AND DELAY INFORMATION
-- ============================================================
-- OBJECTIVE:
-- Check cancellation reasons and delay causes separately.
-- ============================================================

-- Cancellation reason distribution

SELECT
    cancel_reason,
    COUNT(*) AS total_records

FROM flights

WHERE status = 'cancelled'

GROUP BY cancel_reason;


-- Delay cause distribution

SELECT
    delay_cause,
    COUNT(*) AS total_records

FROM flights

WHERE status = 'delayed'

GROUP BY delay_cause;


-- ============================================================
-- SECTION 8: CHECK FLIGHT DATE RANGE
-- ============================================================
-- OBJECTIVE:
-- Identify the earliest and latest flight dates.
--
-- SQL CONCEPTS:
-- MIN(), MAX()
-- ============================================================

SELECT
    MIN(flight_date) AS earliest_flight_date,
    MAX(flight_date) AS latest_flight_date

FROM flights;


-- ============================================================
-- SECTION 9: CHECK INVALID NUMERIC VALUES
-- ============================================================
-- OBJECTIVE:
-- Identify potentially invalid operational values.
--
-- NOTE:
-- Negative delay values can represent early departures
-- or arrivals. Therefore, they are not automatically errors.
-- ============================================================

-- Check invalid distances

SELECT *
FROM routes
WHERE distance_miles <= 0;


-- Check invalid fleet sizes

SELECT *
FROM airlines
WHERE fleet_size <= 0;


-- Check invalid congestion factors

SELECT *
FROM airports
WHERE congestion_factor <= 0;


-- ============================================================
-- SECTION 10: FINAL DATA QUALITY SUMMARY
-- ============================================================
-- OBJECTIVE:
-- Review the results of all data quality checks.
--
-- EXPECTED:
-- 1. No duplicate primary keys.
-- 2. No orphan foreign key relationships.
-- 3. No missing mandatory fields.
-- 4. Valid flight statuses.
-- 5. No invalid distances or fleet sizes.
--
-- IMPORTANT:
-- Do not modify original data unless a genuine issue
-- is identified and verified.
-- ============================================================


-- END OF DATA QUALITY CHECKS
-- ============================================================
