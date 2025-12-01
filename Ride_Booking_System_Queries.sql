-- 1) Top 10 highest-rated drivers

SELECT driver_id, full_name, rating
FROM drivers
ORDER BY rating DESC
LIMIT 10;

-- 2) Count total rides completed

SELECT COUNT(*) AS total_completed_rides
FROM rides
WHERE status = 'completed';

-- 3) Drivers who are currently available

SELECT driver_id, full_name
FROM drivers
WHERE status = 'available';

-- 4) Total revenue generated

SELECT SUM(fare_amount) AS total_revenue
FROM rides;

-- 5) Rides with fare > 500

SELECT *
FROM rides
WHERE fare_amount > 500;

-- 6) Riders who took more than 5 rides

SELECT r.rider_id, r.full_name, COUNT(ri.ride_id) AS total_rides
FROM riders r
JOIN rides ri ON r.rider_id = ri.rider_id
GROUP BY r.rider_id
HAVING COUNT(ri.ride_id) > 5;

-- 7) Drivers who completed more than 20 rides

SELECT d.driver_id, d.full_name, COUNT(r.ride_id) AS completed_rides
FROM drivers d
JOIN rides r ON d.driver_id = r.driver_id
WHERE r.status = 'completed'
GROUP BY d.driver_id
HAVING COUNT(r.ride_id) > 20;

-- 8) Average driver rating

SELECT AVG(rating) AS avg_driver_rating
FROM drivers;

-- 9) Total earnings per driver

SELECT d.driver_id, d.full_name, SUM(r.fare_amount) AS total_earnings
FROM drivers d
JOIN rides r ON d.driver_id = r.driver_id
WHERE r.status = 'completed'
GROUP BY d.driver_id
ORDER BY total_earnings DESC;

-- 10) Total payments collected per payment method

SELECT method, SUM(amount) AS total_amount
FROM payments
WHERE status = 'paid'
GROUP BY method;

-- 11) Monthly revenue report

SELECT 
    DATE_FORMAT(requested_at, '%Y-%m') AS month,
    SUM(fare_amount) AS total_revenue
FROM rides
GROUP BY month
ORDER BY month;

-- 12) Longest ride by distance

SELECT *
FROM rides
ORDER BY distance_km DESC
LIMIT 1;

-- 13) Driver with highest payout

SELECT d.driver_id, d.full_name, SUM(p.payout_amount) AS total_payout
FROM drivers d
JOIN driver_payouts p ON d.driver_id = p.driver_id
GROUP BY d.driver_id
ORDER BY total_payout DESC
LIMIT 1;

-- 14) Rides without any payment

SELECT r.ride_id, r.rider_id, r.driver_id
FROM rides r
LEFT JOIN payments p ON r.ride_id = p.ride_id
WHERE p.payment_id IS NULL;

-- 15) Average fare per km

SELECT AVG(fare_amount / distance_km) AS avg_fare_per_km
FROM rides
WHERE distance_km > 0;

-- 16) Peak ride hours

SELECT HOUR(requested_at) AS hour, COUNT(*) AS rides_count
FROM rides
GROUP BY hour
ORDER BY rides_count DESC;

-- 17) Top riders by spending

SELECT r.rider_id, r.full_name, SUM(p.amount) AS total_spent
FROM riders r
JOIN rides ri ON r.rider_id = ri.rider_id
JOIN payments p ON ri.ride_id = p.ride_id
WHERE p.status = 'paid'
GROUP BY r.rider_id
ORDER BY total_spent DESC
LIMIT 10;

-- 18) Driver utilization by status

SELECT 
    d.status,
    COUNT(r.ride_id) AS total_rides
FROM drivers d
LEFT JOIN rides r ON d.driver_id = r.driver_id
GROUP BY d.status;

-- 19) Abandoned rides

SELECT *
FROM rides
WHERE status IN ('requested','cancelled');

-- 20) Drivers with no rides

SELECT d.*
FROM drivers d
LEFT JOIN rides r ON d.driver_id = r.driver_id
WHERE r.ride_id IS NULL;

-- 21) Driver performance summary

SELECT 
    d.driver_id,
    d.full_name,
    COUNT(r.ride_id) AS total_rides,
    SUM(r.fare_amount) AS total_earnings,
    AVG(r.distance_km) AS avg_distance
FROM drivers d
LEFT JOIN rides r ON d.driver_id = r.driver_id
GROUP BY d.driver_id
ORDER BY total_earnings DESC;

-- 22) Percent of completed rides

SELECT 
    (SUM(CASE WHEN status='completed' THEN 1 ELSE 0 END) / COUNT(*)) * 100 
    AS completion_rate
FROM rides;

-- 23) Rider loyalty score

SELECT 
    r.rider_id,
    r.full_name,
    COUNT(ri.ride_id) AS total_rides,
    SUM(p.amount) AS total_spent
FROM riders r
JOIN rides ri ON r.rider_id = ri.rider_id
JOIN payments p ON ri.ride_id = p.ride_id
GROUP BY r.rider_id
ORDER BY total_spent DESC;

-- 24) Drivers below average rating

SELECT *
FROM drivers
WHERE rating < (SELECT AVG(rating) FROM drivers);

-- 25) Top 10 most expensive rides

SELECT *
FROM rides
ORDER BY fare_amount DESC
LIMIT 10;

-- 26) Driver payout summary

SELECT 
    d.full_name,
    SUM(dp.payout_amount) AS total_payout,
    COUNT(dp.payout_id) AS payout_count
FROM drivers d
JOIN driver_payouts dp ON d.driver_id = dp.driver_id
GROUP BY d.driver_id;

-- 27) Day-wise ride count

SELECT DATE(requested_at) AS ride_day, COUNT(*) AS total_rides
FROM rides
GROUP BY ride_day
ORDER BY ride_day;

-- 28) Riders who never paid

SELECT r.*
FROM riders r
LEFT JOIN rides ri ON r.rider_id = ri.rider_id
LEFT JOIN payments p ON ri.ride_id = p.ride_id
WHERE p.payment_id IS NULL;

-- 29) Drivers earning more than 20000

SELECT d.full_name, SUM(r.fare_amount) AS earnings
FROM drivers d
JOIN rides r ON d.driver_id = r.driver_id
GROUP BY d.driver_id
HAVING earnings > 20000;

-- 30) Highest average fare per driver

SELECT 
    d.full_name,
    AVG(r.fare_amount) AS avg_fare
FROM drivers d
JOIN rides r ON d.driver_id = r.driver_id
GROUP BY d.driver_id
ORDER BY avg_fare DESC
LIMIT 1;
