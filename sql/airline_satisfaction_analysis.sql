-- ============================================================
-- AIRLINE PASSENGER SATISFACTION ANALYSIS
-- ============================================================
-- Dataset: Airline Passenger Satisfaction (Kaggle)
-- Database: SQLite
-- Source table: train (103,904 records)
--
-- Objective:
-- Identify service attributes and passenger segments associated
-- with satisfaction, and examine the relationship between
-- flight delays and satisfaction.
--
-- Methodological notes:
-- 1. Only the train table is used for the main analysis.
-- 2. Service ratings of 0 ("Not Applicable") are excluded
--    from average rating calculations.
-- 3. Empty arrival-delay values are treated as missing,
--    not as zero-minute delays.
-- 4. All findings are descriptive and observational.
--    Associations do not establish causation.
-- ============================================================


-- ============================================================
-- DATA QUALITY CHECKS
-- ============================================================

-- Dataset size and satisfaction distribution

SELECT
    satisfaction,
    COUNT(*) AS total_passengers,
    ROUND(100.0 * COUNT(*) / (
        SELECT COUNT(*) FROM train
    ), 2) AS percentage
FROM train
GROUP BY satisfaction
ORDER BY total_passengers DESC;


-- Missing arrival-delay values by SQLite storage type

SELECT
    typeof("Arrival Delay in Minutes") AS data_type,
    COUNT(*) AS total_records
FROM train
GROUP BY typeof("Arrival Delay in Minutes");


-- Check missing values in key categorical variables

SELECT
    COUNT(*) AS total_records,
    SUM(CASE WHEN Gender IS NULL OR TRIM(Gender) = ''
        THEN 1 ELSE 0 END) AS gender_missing,
    SUM(CASE WHEN "Customer Type" IS NULL
                  OR TRIM("Customer Type") = ''
        THEN 1 ELSE 0 END) AS customer_type_missing,
    SUM(CASE WHEN Age IS NULL
        THEN 1 ELSE 0 END) AS age_missing,
    SUM(CASE WHEN "Type of Travel" IS NULL
                  OR TRIM("Type of Travel") = ''
        THEN 1 ELSE 0 END) AS travel_type_missing,
    SUM(CASE WHEN Class IS NULL OR TRIM(Class) = ''
        THEN 1 ELSE 0 END) AS class_missing,
    SUM(CASE WHEN satisfaction IS NULL
                  OR TRIM(satisfaction) = ''
        THEN 1 ELSE 0 END) AS satisfaction_missing
FROM train;


-- ============================================================
-- ANALYSIS 1: SERVICE RATINGS AND PASSENGER SATISFACTION
-- ============================================================
-- Business question:
-- Which service attributes are most strongly associated
-- with passenger satisfaction?
--
-- Compare average service ratings between satisfied and
-- neutral/dissatisfied passengers.
-- A larger difference indicates a stronger descriptive
-- separation between the two satisfaction groups.
-- ============================================================

SELECT
    'Inflight Wi-Fi' AS service,
    satisfaction,
    AVG("Inflight wifi service") AS avg_rating
FROM train
WHERE "Inflight wifi service" > 0
GROUP BY satisfaction

UNION ALL

SELECT
    'Departure/Arrival Time Convenience',
    satisfaction,
    AVG("Departure/Arrival time convenient")
FROM train
WHERE "Departure/Arrival time convenient" > 0
GROUP BY satisfaction

UNION ALL

SELECT
    'Ease of Online Booking',
    satisfaction,
    AVG("Ease of Online booking")
FROM train
WHERE "Ease of Online booking" > 0
GROUP BY satisfaction

UNION ALL

SELECT
    'Gate Location',
    satisfaction,
    AVG("Gate location")
FROM train
WHERE "Gate location" > 0
GROUP BY satisfaction

UNION ALL

SELECT
    'Food and Drink',
    satisfaction,
    AVG("Food and drink")
FROM train
WHERE "Food and drink" > 0
GROUP BY satisfaction

UNION ALL

SELECT
    'Online Boarding',
    satisfaction,
    AVG("Online boarding")
FROM train
WHERE "Online boarding" > 0
GROUP BY satisfaction

UNION ALL

SELECT
    'Seat Comfort',
    satisfaction,
    AVG("Seat comfort")
FROM train
WHERE "Seat comfort" > 0
GROUP BY satisfaction

UNION ALL

SELECT
    'Inflight Entertainment',
    satisfaction,
    AVG("Inflight entertainment")
FROM train
WHERE "Inflight entertainment" > 0
GROUP BY satisfaction

UNION ALL

SELECT
    'On-board Service',
    satisfaction,
    AVG("On-board service")
FROM train
WHERE "On-board service" > 0
GROUP BY satisfaction

UNION ALL

SELECT
    'Leg Room Service',
    satisfaction,
    AVG("Leg room service")
FROM train
WHERE "Leg room service" > 0
GROUP BY satisfaction

UNION ALL

SELECT
    'Baggage Handling',
    satisfaction,
    AVG("Baggage handling")
FROM train
WHERE "Baggage handling" > 0
GROUP BY satisfaction

UNION ALL

SELECT
    'Check-in Service',
    satisfaction,
    AVG("Checkin service")
FROM train
WHERE "Checkin service" > 0
GROUP BY satisfaction

UNION ALL

SELECT
    'Inflight Service',
    satisfaction,
    AVG("Inflight service")
FROM train
WHERE "Inflight service" > 0
GROUP BY satisfaction

UNION ALL

SELECT
    'Cleanliness',
    satisfaction,
    AVG("Cleanliness")
FROM train
WHERE "Cleanliness" > 0
GROUP BY satisfaction

ORDER BY service, satisfaction;


-- ============================================================
-- ANALYSIS 2: LOWEST-RATED AIRLINE SERVICES
-- ============================================================
-- Business question:
-- Which services receive the lowest ratings from passengers?
--
-- Calculate the overall average for each service, excluding
-- ratings of 0 ("Not Applicable").
-- ============================================================

SELECT
    'Inflight Wi-Fi' AS service,
    AVG("Inflight wifi service") AS avg_rating
FROM train
WHERE "Inflight wifi service" > 0

UNION ALL

SELECT
    'Departure/Arrival Time Convenience',
    AVG("Departure/Arrival time convenient")
FROM train
WHERE "Departure/Arrival time convenient" > 0

UNION ALL

SELECT
    'Ease of Online Booking',
    AVG("Ease of Online booking")
FROM train
WHERE "Ease of Online booking" > 0

UNION ALL

SELECT
    'Gate Location',
    AVG("Gate location")
FROM train
WHERE "Gate location" > 0

UNION ALL

SELECT
    'Food and Drink',
    AVG("Food and drink")
FROM train
WHERE "Food and drink" > 0

UNION ALL

SELECT
    'Online Boarding',
    AVG("Online boarding")
FROM train
WHERE "Online boarding" > 0

UNION ALL

SELECT
    'Seat Comfort',
    AVG("Seat comfort")
FROM train
WHERE "Seat comfort" > 0

UNION ALL

SELECT
    'Inflight Entertainment',
    AVG("Inflight entertainment")
FROM train
WHERE "Inflight entertainment" > 0

UNION ALL

SELECT
    'On-board Service',
    AVG("On-board service")
FROM train
WHERE "On-board service" > 0

UNION ALL

SELECT
    'Leg Room Service',
    AVG("Leg room service")
FROM train
WHERE "Leg room service" > 0

UNION ALL

SELECT
    'Baggage Handling',
    AVG("Baggage handling")
FROM train
WHERE "Baggage handling" > 0

UNION ALL

SELECT
    'Check-in Service',
    AVG("Checkin service")
FROM train
WHERE "Checkin service" > 0

UNION ALL

SELECT
    'Inflight Service',
    AVG("Inflight service")
FROM train
WHERE "Inflight service" > 0

UNION ALL

SELECT
    'Cleanliness',
    AVG("Cleanliness")
FROM train
WHERE "Cleanliness" > 0

ORDER BY avg_rating ASC;


-- ============================================================
-- ANALYSIS 2 - COMPLEMENTARY:
-- SERVICE RATINGS BY TRAVEL CLASS
-- ============================================================
-- Compare average ratings across Business, Eco and Eco Plus.
-- Ratings of 0 are excluded from each service average.
-- ============================================================

SELECT
    "Class",

    AVG(CASE WHEN "Inflight wifi service" > 0
        THEN "Inflight wifi service" END) AS wifi_avg,

    AVG(CASE WHEN "Departure/Arrival time convenient" > 0
        THEN "Departure/Arrival time convenient" END)
        AS time_convenience_avg,

    AVG(CASE WHEN "Ease of Online booking" > 0
        THEN "Ease of Online booking" END)
        AS online_booking_avg,

    AVG(CASE WHEN "Gate location" > 0
        THEN "Gate location" END) AS gate_location_avg,

    AVG(CASE WHEN "Food and drink" > 0
        THEN "Food and drink" END) AS food_and_drink_avg,

    AVG(CASE WHEN "Online boarding" > 0
        THEN "Online boarding" END) AS online_boarding_avg,

    AVG(CASE WHEN "Seat comfort" > 0
        THEN "Seat comfort" END) AS seat_comfort_avg,

    AVG(CASE WHEN "Inflight entertainment" > 0
        THEN "Inflight entertainment" END)
        AS entertainment_avg,

    AVG(CASE WHEN "On-board service" > 0
        THEN "On-board service" END) AS onboard_service_avg,

    AVG(CASE WHEN "Leg room service" > 0
        THEN "Leg room service" END) AS leg_room_avg,

    AVG(CASE WHEN "Baggage handling" > 0
        THEN "Baggage handling" END) AS baggage_handling_avg,

    AVG(CASE WHEN "Checkin service" > 0
        THEN "Checkin service" END) AS checkin_avg,

    AVG(CASE WHEN "Inflight service" > 0
        THEN "Inflight service" END) AS inflight_service_avg,

    AVG(CASE WHEN "Cleanliness" > 0
        THEN "Cleanliness" END) AS cleanliness_avg

FROM train
GROUP BY "Class"
ORDER BY "Class";


-- ============================================================
-- ANALYSIS 3: PASSENGER SATISFACTION BY TRAVEL CLASS
-- ============================================================
-- Business question:
-- Do satisfaction patterns differ between Business and
-- Economy passengers?
--
-- Eco Plus is also included for completeness.
-- Satisfaction rate = satisfied passengers / total passengers.
-- ============================================================

SELECT
    "Class",
    COUNT(*) AS total_passengers,
    SUM(CASE WHEN satisfaction = 'satisfied'
        THEN 1 ELSE 0 END) AS satisfied_passengers,
    ROUND(
        100.0 * SUM(CASE WHEN satisfaction = 'satisfied'
            THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS satisfaction_rate
FROM train
GROUP BY "Class"
ORDER BY satisfaction_rate DESC;


-- ============================================================
-- ANALYSIS 4: SATISFACTION BY CUSTOMER LOYALTY
-- ============================================================
-- Business question:
-- Does customer loyalty relate to higher satisfaction?
--
-- Compare satisfaction rates between Loyal Customers
-- and Disloyal Customers.
-- ============================================================

SELECT
    "Customer Type",
    COUNT(*) AS total_passengers,
    SUM(CASE WHEN satisfaction = 'satisfied'
        THEN 1 ELSE 0 END) AS satisfied_passengers,
    ROUND(
        100.0 * SUM(CASE WHEN satisfaction = 'satisfied'
            THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS satisfaction_rate
FROM train
GROUP BY "Customer Type"
ORDER BY satisfaction_rate DESC;


-- ============================================================
-- ANALYSIS 5: SATISFACTION BY TRAVEL PURPOSE
-- ============================================================
-- Business question:
-- Does travel purpose influence satisfaction patterns?
--
-- Compare satisfaction rates for Business Travel and
-- Personal Travel.
-- ============================================================

SELECT
    "Type of Travel",
    COUNT(*) AS total_passengers,
    SUM(CASE WHEN satisfaction = 'satisfied'
        THEN 1 ELSE 0 END) AS satisfied_passengers,
    ROUND(
        100.0 * SUM(CASE WHEN satisfaction = 'satisfied'
            THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS satisfaction_rate
FROM train
GROUP BY "Type of Travel"
ORDER BY satisfaction_rate DESC;


-- ============================================================
-- ANALYSIS 5 - COMPLEMENTARY:
-- TRAVEL CLASS DISTRIBUTION BY TRAVEL PURPOSE
-- ============================================================
-- Examine how class composition differs between
-- Business Travel and Personal Travel.
--
-- Percentage denominator:
-- all passengers within the same travel-purpose group.
-- ============================================================

SELECT
    "Type of Travel",
    "Class",
    COUNT(*) AS total_passengers,
    ROUND(
        100.0 * COUNT(*) / (
            SELECT COUNT(*)
            FROM train AS t2
            WHERE t2."Type of Travel" = train."Type of Travel"
        ),
        2
    ) AS percentage
FROM train
GROUP BY
    "Type of Travel",
    "Class"
ORDER BY
    "Type of Travel",
    "Class";


-- ============================================================
-- ANALYSIS 5 - COMPLEMENTARY:
-- SATISFACTION BY TRAVEL PURPOSE WITHIN EACH CLASS
-- ============================================================
-- Compare Business Travel and Personal Travel satisfaction
-- rates separately within Business, Eco and Eco Plus.
--
-- This helps assess whether the travel-purpose difference
-- persists when comparing passengers in the same class.
-- ============================================================

SELECT
    "Class",
    "Type of Travel",
    COUNT(*) AS total_passengers,
    SUM(CASE WHEN satisfaction = 'satisfied'
        THEN 1 ELSE 0 END) AS satisfied_passengers,
    ROUND(
        100.0 * SUM(CASE WHEN satisfaction = 'satisfied'
            THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS satisfaction_rate
FROM train
GROUP BY
    "Class",
    "Type of Travel"
ORDER BY
    "Class",
    "Type of Travel";


-- ============================================================
-- ANALYSIS 6: FLIGHT DELAYS AND PASSENGER SATISFACTION
-- ============================================================
-- Business question:
-- Are flight delays associated with lower satisfaction?
--
-- First examine delay durations, then compare satisfaction
-- between delayed and non-delayed passengers.
-- ============================================================


-- ANALYSIS 6.1: DELAY SUMMARY STATISTICS
--
-- Empty arrival-delay values are stored as text in SQLite.
-- Numeric values are explicitly selected for arrival-delay
-- calculations to avoid mixing numeric and text values.

SELECT
    AVG("Departure Delay in Minutes") AS avg_departure_delay,
    MAX("Departure Delay in Minutes") AS max_departure_delay,

    AVG(
        CASE
            WHEN typeof("Arrival Delay in Minutes")
                 IN ('integer', 'real')
            THEN "Arrival Delay in Minutes"
        END
    ) AS avg_arrival_delay,

    MAX(
        CASE
            WHEN typeof("Arrival Delay in Minutes")
                 IN ('integer', 'real')
            THEN "Arrival Delay in Minutes"
        END
    ) AS max_arrival_delay

FROM train;


-- ANALYSIS 6.2: SATISFACTION BY DELAY STATUS
--
-- No Delay: exactly 0 minutes.
-- Delayed: more than 0 minutes.
--
-- Records with missing arrival-delay values are excluded
-- only from the arrival-delay comparison.

SELECT
    'Departure Delay' AS delay_type,
    CASE
        WHEN "Departure Delay in Minutes" = 0 THEN 'No Delay'
        ELSE 'Delayed'
    END AS delay_status,
    COUNT(*) AS total_passengers,
    ROUND(
        100.0 * SUM(CASE WHEN satisfaction = 'satisfied'
            THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS satisfaction_rate
FROM train
GROUP BY
    CASE
        WHEN "Departure Delay in Minutes" = 0 THEN 'No Delay'
        ELSE 'Delayed'
    END

UNION ALL

SELECT
    'Arrival Delay',
    CASE
        WHEN "Arrival Delay in Minutes" = 0 THEN 'No Delay'
        ELSE 'Delayed'
    END,
    COUNT(*),
    ROUND(
        100.0 * SUM(CASE WHEN satisfaction = 'satisfied'
            THEN 1 ELSE 0 END) / COUNT(*),
        2
    )
FROM train
WHERE typeof("Arrival Delay in Minutes") IN ('integer', 'real')
GROUP BY
    CASE
        WHEN "Arrival Delay in Minutes" = 0 THEN 'No Delay'
        ELSE 'Delayed'
    END

ORDER BY delay_type, delay_status;
