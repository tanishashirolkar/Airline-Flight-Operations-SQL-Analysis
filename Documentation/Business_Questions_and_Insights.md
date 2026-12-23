# Business Questions and Insights
## Airline Flight Operations & Performance Analysis Using SQL

## Project Overview

This document presents the 12 business questions analyzed in the Airline Flight Operations SQL Case Study.

The analysis uses a synthetic dataset containing 575 flight records across five airlines, covering January to March 2026.

Each business question includes its objective, SQL concepts, key findings, and business interpretation.

---

## Q1. Overall Flight Statistics

**Business Question:** What is the overall performance of the airline network?

**Objective:**
- Calculate the total number of flights.
- Identify on-time, delayed, cancelled, and diverted flights.
- Calculate the percentage of each flight status.

**SQL Concepts Used:**
- SELECT DISTINCT
- COUNT()
- SUM()
- CASE WHEN
- ROUND()
- Conditional Aggregation

**Key Findings:**

| Flight Status | Flights | Percentage |
|---|---:|---:|
| On Time | 395 | 68.70% |
| Delayed | 142 | 24.70% |
| Cancelled | 28 | 4.87% |
| Diverted | 10 | 1.74% |
| **Total** | **575** | **100% approximately** |

**Business Insight:**

Approximately 68.70% of flights operated on time, while 24.70% were delayed. Flight delays represent an important area for operational improvement.

---

## Q2. Airline-wise Flight Volume

**Business Question:** Which airlines operate the highest number of flights?

**Objective:**
- Count the total flights operated by each airline.
- Compare airline-wise flight activity.
- Arrange airlines from highest to lowest flight volume.

**SQL Concepts Used:**
- INNER JOIN
- GROUP BY
- COUNT()
- ORDER BY

**Key Findings:**

| Airline | Total Flights |
|---|---:|
| Northwind Connect | 206 |
| Skylark Regional | 152 |
| Harbor Jet | 77 |
| Meridale Air | 74 |
| Bluecrest Airways | 66 |

**Business Insight:**

Northwind Connect has the highest flight volume with 206 flights, while Bluecrest Airways has the lowest with 66 flights.

This comparison helps understand the distribution of flight operations across airlines.

---

## Q3. Airline-wise Flight Delay Analysis

**Business Question:** Which airlines experience higher departure and arrival delays?

**Objective:**
- Count delayed flights for each airline.
- Calculate average departure delay.
- Calculate average arrival delay.
- Compare airline delay performance.

**SQL Concepts Used:**
- INNER JOIN
- GROUP BY
- COUNT()
- AVG()
- CASE WHEN
- ROUND()
- ORDER BY

**Key Findings:**

| Airline | Avg. Departure Delay (min) | Avg. Arrival Delay (min) |
|---|---:|---:|
| Skylark Regional | 115.70 | 114.09 |
| Northwind Connect | 103.55 | 102.53 |
| Bluecrest Airways | 99.69 | 98.50 |
| Meridale Air | 64.44 | 63.19 |
| Harbor Jet | 52.92 | 52.92 |

**Business Insight:**

Skylark Regional has the highest average departure and arrival delays among the airlines. Harbor Jet has the lowest average delays in this analysis.

These results can help management identify airlines that may need closer operational review.

---

## Q4. Flight Cancellation Analysis

**Business Question:** Which airlines have the highest cancellation rates, and what are the common cancellation reasons?

**Objective:**
- Calculate total cancellations per airline.
- Calculate airline-wise cancellation percentages.
- Identify the most common cancellation reasons.

**SQL Concepts Used:**
- INNER JOIN
- GROUP BY
- CASE WHEN
- SUM()
- COUNT()
- ROUND()
- ORDER BY

**Key Findings – Airline-wise Cancellation:**

| Airline | Cancelled Flights | Cancellation Rate |
|---|---:|---:|
| Bluecrest Airways | 6 | 9.09% |
| Meridale Air | 4 | 5.41% |
| Skylark Regional | 8 | 5.26% |
| Harbor Jet | 4 | 5.19% |
| Northwind Connect | 6 | 2.91% |

**Key Findings – Cancellation Reasons:**

| Cancellation Reason | Total |
|---|---:|
| Weather | 11 |
| Maintenance | 8 |
| Crew | 5 |
| Air Traffic | 4 |

**Business Insight:**

Bluecrest Airways has the highest cancellation rate at 9.09%. Weather is the most common cancellation reason, followed by maintenance.

Management can use these findings to identify cancellation patterns and review operational planning.

---

## Q5. Route Performance Analysis

**Business Question:** Which routes have the highest flight activity, and what distances do they cover?

**Objective:**
- Display route origin and destination.
- Calculate the number of flights on each route.
- Compare route activity and distance.

**SQL Concepts Used:**
- INNER JOIN
- LEFT JOIN
- GROUP BY
- COUNT()
- ORDER BY

**Key Finding:**

- Route ID 23, from TPK to LYN, has the highest flight volume with 30 flights.

**Business Insight:**

Route-level flight volume helps identify frequently used routes. These routes may require closer attention when planning operational resources and schedules.

---

## Q6. Airport Congestion Analysis

**Business Question:** Which airports have higher congestion factors and departure activity?

**Objective:**
- Display airport details and congestion factors.
- Count departing flights from each airport.
- Calculate average departure delay.

**SQL Concepts Used:**
- LEFT JOIN
- AVG()
- COUNT()
- GROUP BY
- ORDER BY

**Key Findings:**

- KVR has a congestion factor of 1.45.
- KVR has 118 departing flights.
- BRQ has 99 departing flights.

**Business Insight:**

KVR has the highest confirmed congestion factor in the reported findings and also has substantial departure activity. Airport congestion and departure delays are useful factors to monitor when evaluating operational performance.

---

## Q7. Flight Delay Cause Analysis

**Business Question:** What are the major causes of flight delays?

**Objective:**
- Identify different delay causes.
- Count delayed flights for each cause.
- Calculate average delay minutes for each cause.

**SQL Concepts Used:**
- WHERE
- GROUP BY
- COUNT()
- AVG()
- ORDER BY

**Key Findings:**

| Delay Cause | Delayed Flights |
|---|---:|
| Carrier | 51 |
| Late Aircraft | 47 |
| Air Traffic | 30 |
| Weather | 11 |
| Security | 3 |

**Business Insight:**

Carrier-related issues are the most common recorded delay cause, followed by late aircraft. Airlines can investigate these areas to identify opportunities for improving operational efficiency.

---

## Q8. Monthly Flight Performance Analysis

**Business Question:** How does flight activity and delay performance change month by month?

**Objective:**
- Calculate monthly flight volume.
- Count delayed flights.
- Count cancelled flights.
- Calculate average arrival delay.

**SQL Concepts Used:**
- DATE_FORMAT()
- COUNT()
- SUM()
- AVG()
- CASE WHEN
- GROUP BY
- ORDER BY

**Key Findings:**

| Month | Total Flights | Delayed | Cancelled | Avg. Arrival Delay (min) |
|---|---:|---:|---:|---:|
| January 2026 | 205 | 49 | 11 | 25.86 |
| February 2026 | 179 | 46 | 9 | 28.08 |
| March 2026 | 191 | 47 | 8 | 26.96 |

**Business Insight:**

January has the highest flight volume, while February has the highest average arrival delay among the three months.

Monthly analysis helps management monitor changes in flight activity and delay performance.

---

## Q9. Airline Performance Ranking

**Business Question:** Which airlines have the lowest average arrival delays?

**Objective:**
- Calculate average arrival delay for each airline.
- Rank airlines based on average arrival delay.
- Identify airlines with better delay performance.

**SQL Concepts Used:**
- Common Table Expression (CTE)
- AVG()
- RANK()
- OVER()
- ORDER BY
- Window Functions

**Key Findings:**

| Rank | Airline | Avg. Arrival Delay (min) |
|---:|---|---:|
| 1 | Harbor Jet | 10.48 |
| 2 | Meridale Air | 16.16 |
| 3 | Bluecrest Airways | 27.93 |
| 4 | Northwind Connect | 28.14 |
| 5 | Skylark Regional | 38.33 |

**Business Insight:**

Harbor Jet ranks first with the lowest average arrival delay of 10.48 minutes. Skylark Regional has the highest average arrival delay of 38.33 minutes.

**Note:** This ranking uses all available non-NULL arrival delay values, not only flights whose status is delayed.

---

## Q10. Routes with Above-Average Arrival Delays

**Business Question:** Which routes have average arrival delays higher than the overall network average?

**Objective:**
- Calculate average arrival delay for each route.
- Compare route averages with the overall average arrival delay.
- Identify routes performing above the network average delay.

**SQL Concepts Used:**
- Subquery
- AVG()
- GROUP BY
- HAVING
- ORDER BY

**Key Findings:**

| Route ID | Route | Avg. Arrival Delay (min) |
|---:|---|---:|
| 19 | BRQ–SLW | 58.75 |
| 5 | KVR–DNH | 56.93 |
| 20 | SLW–BRQ | 51.12 |
| 17 | KVR–OKM | 49.32 |
| 2 | BRQ–KVR | 44.04 |
| 7 | BRQ–MRV | 36.06 |
| 13 | SLW–FWD | 35.72 |
| 1 | KVR–BRQ | 32.60 |
| 3 | KVR–SLW | 30.47 |
| 14 | FWD–SLW | 28.52 |

**Business Insight:**

Route BRQ–SLW has the highest average arrival delay among the identified above-average routes, at 58.75 minutes.

These routes can be prioritized for further operational investigation.

---

## Q11. Worst-performing Route per Airline

**Business Question:** Which route has the highest average arrival delay for each airline?

**Objective:**
- Calculate average arrival delay for each airline's routes.
- Rank routes within each airline.
- Identify the route with the highest average delay for each airline.

**SQL Concepts Used:**
- Common Table Expressions (CTEs)
- ROW_NUMBER()
- PARTITION BY
- JOIN
- AVG()
- GROUP BY

**Key Findings:**

| Airline | Route | Avg. Arrival Delay (min) |
|---|---|---:|
| Northwind Connect | BRQ–SLW | 58.75 |
| Skylark Regional | KVR–DNH | 56.93 |
| Bluecrest Airways | KVR–BRQ | 32.60 |
| Meridale Air | KVR–ASC | 18.46 |
| Harbor Jet | ASC–KVR | 14.95 |

**Business Insight:**

The analysis identifies one highest-delay route for each airline. Management can use this information to investigate route-specific operational issues.

---

## Q12. Final Airline Performance Summary

**Business Question:** How do all airlines compare across overall flight performance?

**Objective:**
- Calculate total flights per airline.
- Count on-time, delayed, cancelled, and diverted flights.
- Calculate on-time percentages.
- Calculate average departure and arrival delays.

**SQL Concepts Used:**
- Multiple INNER JOINs
- CASE WHEN
- SUM()
- COUNT()
- AVG()
- GROUP BY
- ROUND()
- Conditional Aggregation

**Key Findings:**

| Airline | Total Flights | On-Time Flights | On-Time % | Avg. Arrival Delay (min) |
|---|---:|---:|---:|---:|
| Harbor Jet | 77 | 58 | 75.32% | 52.92 |
| Meridale Air | 74 | 53 | 71.62% | 63.19 |
| Northwind Connect | 206 | 146 | 70.87% | 102.53 |
| Bluecrest Airways | 66 | 43 | 65.15% | 98.50 |
| Skylark Regional | 152 | 95 | 62.50% | 114.09 |

**Business Insight:**

Harbor Jet has the highest on-time percentage at 75.32%, while Skylark Regional has the lowest at 62.50%.

This consolidated report provides management with an overall comparison of airline operational performance.

---

## Overall Project Insights

The SQL analysis highlights the following findings:

1. Approximately 68.70% of all flights operated on time.
2. Northwind Connect recorded the highest flight volume.
3. Skylark Regional had the highest average delays among delayed flights.
4. Bluecrest Airways had the highest cancellation rate.
5. Weather was the most common recorded cancellation reason.
6. Route TPK–LYN recorded the highest flight volume.
7. Carrier-related issues were the most common recorded delay cause.
8. February recorded the highest average arrival delay.
9. Harbor Jet ranked first in the average arrival delay ranking.
10. Route BRQ–SLW recorded the highest average arrival delay among the above-average routes.
11. Each airline had a different highest-delay route.
12. Harbor Jet recorded the highest on-time percentage in the final airline summary.

## Final Conclusion

This business case study demonstrates how SQL can be used to analyze airline operations from multiple business perspectives.

The 12 business questions help evaluate flight status, airline performance, cancellations, delays, route activity, airport congestion, and monthly trends.

The findings provide a structured view of operational performance and demonstrate practical SQL skills through real-world-style business questions using a synthetic dataset.