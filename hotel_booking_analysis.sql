SELECT *
FROM hotel_bookings
LIMIT 10;

SELECT COUNT(*) AS total_records
FROM hotel_bookings;

DESCRIBE hotel_bookings;

SELECT
    COUNT(*) AS total_records,
    MIN(adr) AS min_adr,
    MAX(adr) AS max_adr,
    ROUND(AVG(adr), 2) AS average_adr,
    MIN(lead_time) AS min_lead_time,
    MAX(lead_time) AS max_lead_time,
    ROUND(AVG(lead_time), 2) AS average_lead_time
FROM hotel_bookings;



SELECT
    SUM(CASE WHEN hotel IS NULL THEN 1 ELSE 0 END) AS missing_hotel,
    SUM(CASE WHEN country IS NULL THEN 1 ELSE 0 END) AS missing_country,
    SUM(CASE WHEN agent IS NULL THEN 1 ELSE 0 END) AS missing_agent,
    SUM(CASE WHEN company IS NULL THEN 1 ELSE 0 END) AS missing_company,
    SUM(CASE WHEN adr IS NULL THEN 1 ELSE 0 END) AS missing_adr,
    SUM(CASE WHEN reservation_status_date IS NULL THEN 1 ELSE 0 END)
        AS missing_reservation_status_date
FROM hotel_bookings;

SELECT
    SUM(
        (hotel IS NULL) +
        (country IS NULL) +
        (agent IS NULL) +
        (company IS NULL) +
        (adr IS NULL) +
        (reservation_status_date IS NULL)
    ) AS total_missing_values
FROM hotel_bookings;

SELECT *
FROM hotel_bookings
WHERE hotel IS NULL
   OR country IS NULL
   OR agent IS NULL
   OR company IS NULL
   OR adr IS NULL
   OR reservation_status_date IS NULL;

SELECT *
FROM hotel_bookings
WHERE country IS NOT NULL
  AND hotel IS NOT NULL
  AND adr IS NOT NULL
  AND reservation_status_date IS NOT NULL;



SELECT
    MIN(adr) AS minimum_adr,
    MAX(adr) AS maximum_adr,
    ROUND(AVG(adr), 2) AS average_adr
FROM hotel_bookings;

SELECT *
FROM hotel_bookings
WHERE adr < 5000;



SELECT
    is_canceled,
    COUNT(*) AS reservation_count
FROM hotel_bookings
GROUP BY is_canceled
ORDER BY is_canceled;

SELECT
    ROUND(
        100.0 * SUM(CASE WHEN is_canceled = 1 THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS cancellation_percentage,
    ROUND(
        100.0 * SUM(CASE WHEN is_canceled = 0 THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS not_canceled_percentage
FROM hotel_bookings;



SELECT
    hotel,
    COUNT(*) AS total_reservations,
    SUM(CASE WHEN is_canceled = 1 THEN 1 ELSE 0 END)
        AS canceled_reservations,
    SUM(CASE WHEN is_canceled = 0 THEN 1 ELSE 0 END)
        AS not_canceled_reservations,
    ROUND(
        100.0 * SUM(CASE WHEN is_canceled = 1 THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS cancellation_percentage
FROM hotel_bookings
GROUP BY hotel
ORDER BY cancellation_percentage DESC;

SELECT
    is_canceled,
    COUNT(*) AS reservation_count,
    ROUND(
        100.0 * COUNT(*) /
        (SELECT COUNT(*)
         FROM hotel_bookings
         WHERE hotel = 'Resort Hotel'),
        2
    ) AS percentage
FROM hotel_bookings
WHERE hotel = 'Resort Hotel'
GROUP BY is_canceled;

SELECT
    is_canceled,
    COUNT(*) AS reservation_count,
    ROUND(
        100.0 * COUNT(*) /
        (SELECT COUNT(*)
         FROM hotel_bookings
         WHERE hotel = 'City Hotel'),
        2
    ) AS percentage
FROM hotel_bookings
WHERE hotel = 'City Hotel'
GROUP BY is_canceled;



SELECT
    hotel,
    ROUND(AVG(adr), 2) AS average_daily_rate
FROM hotel_bookings
WHERE adr < 5000
GROUP BY hotel;

SELECT
    hotel,
    DATE(reservation_status_date) AS reservation_date,
    ROUND(AVG(adr), 2) AS average_adr
FROM hotel_bookings
WHERE adr < 5000
  AND reservation_status_date IS NOT NULL
GROUP BY hotel, DATE(reservation_status_date)
ORDER BY reservation_date, hotel;



SELECT
    MONTH(reservation_status_date) AS month_number,
    MONTHNAME(reservation_status_date) AS month_name,
    COUNT(*) AS total_reservations,
    SUM(CASE WHEN is_canceled = 1 THEN 1 ELSE 0 END)
        AS canceled_reservations,
    SUM(CASE WHEN is_canceled = 0 THEN 1 ELSE 0 END)
        AS not_canceled_reservations
FROM hotel_bookings
WHERE reservation_status_date IS NOT NULL
GROUP BY
    MONTH(reservation_status_date),
    MONTHNAME(reservation_status_date)
ORDER BY month_number;

SELECT
    MONTHNAME(reservation_status_date) AS month_name,
    MONTH(reservation_status_date) AS month_number,
    ROUND(
        100.0 * SUM(CASE WHEN is_canceled = 1 THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS cancellation_percentage
FROM hotel_bookings
WHERE reservation_status_date IS NOT NULL
GROUP BY
    MONTH(reservation_status_date),
    MONTHNAME(reservation_status_date)
ORDER BY month_number;



SELECT
    country,
    COUNT(*) AS canceled_reservations
FROM hotel_bookings
WHERE is_canceled = 1
  AND country IS NOT NULL
GROUP BY country
ORDER BY canceled_reservations DESC
LIMIT 10;



SELECT
    market_segment,
    COUNT(*) AS reservation_count
FROM hotel_bookings
GROUP BY market_segment
ORDER BY reservation_count DESC;

SELECT
    market_segment,
    COUNT(*) AS reservation_count,
    ROUND(
        100.0 * COUNT(*) /
        (SELECT COUNT(*) FROM hotel_bookings),
        2
    ) AS reservation_percentage
FROM hotel_bookings
GROUP BY market_segment
ORDER BY reservation_percentage DESC;

SELECT
    market_segment,
    COUNT(*) AS canceled_reservations,
    ROUND(
        100.0 * COUNT(*) /
        (SELECT COUNT(*)
         FROM hotel_bookings
         WHERE is_canceled = 1),
        2
    ) AS percentage_of_cancellations
FROM hotel_bookings
WHERE is_canceled = 1
GROUP BY market_segment
ORDER BY canceled_reservations DESC;



SELECT
    market_segment,
    COUNT(*) AS total_reservations,
    SUM(CASE WHEN is_canceled = 1 THEN 1 ELSE 0 END)
        AS canceled_reservations,
    ROUND(
        100.0 * SUM(CASE WHEN is_canceled = 1 THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS cancellation_percentage
FROM hotel_bookings
GROUP BY market_segment
ORDER BY cancellation_percentage DESC;

SELECT
    customer_type,
    COUNT(*) AS total_reservations,
    SUM(CASE WHEN is_canceled = 1 THEN 1 ELSE 0 END)
        AS canceled_reservations,
    ROUND(
        100.0 * SUM(CASE WHEN is_canceled = 1 THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS cancellation_percentage
FROM hotel_bookings
GROUP BY customer_type
ORDER BY cancellation_percentage DESC;
