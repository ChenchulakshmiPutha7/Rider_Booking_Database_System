CREATE DATABASE ride_booking_db;
USE ride_booking_db;

-- 1) DRIVERS TABLE
DROP TABLE IF EXISTS drivers;
CREATE TABLE drivers (
    driver_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(120) NOT NULL,
    phone VARCHAR(20),
    vehicle_model VARCHAR(100),
    vehicle_number VARCHAR(20),
    rating DECIMAL(3,2) DEFAULT 5.0,
    status ENUM('available','busy','offline') DEFAULT 'available',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2) RIDERS TABLE
DROP TABLE IF EXISTS riders;
CREATE TABLE riders (
    rider_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(120) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(150) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3) RIDES TABLE
DROP TABLE IF EXISTS rides;
CREATE TABLE rides (
    ride_id INT PRIMARY KEY AUTO_INCREMENT,
    rider_id INT,
    driver_id INT,
    pickup_location VARCHAR(200),
    drop_location VARCHAR(200),
    distance_km DECIMAL(5,2),
    fare_amount DECIMAL(10,2),
    status ENUM('requested','ongoing','completed','cancelled') DEFAULT 'requested',
    requested_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    completed_at TIMESTAMP NULL,
    FOREIGN KEY (rider_id) REFERENCES riders(rider_id),
    FOREIGN KEY (driver_id) REFERENCES drivers(driver_id)
);

-- 4) PAYMENTS TABLE
DROP TABLE IF EXISTS payments;
CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    ride_id INT,
    amount DECIMAL(10,2),
    method ENUM('cash','card','upi'),
    status ENUM('pending','paid') DEFAULT 'pending',
    paid_at TIMESTAMP NULL,
    FOREIGN KEY (ride_id) REFERENCES rides(ride_id)
);

-- 5) DRIVER PAYOUTS TABLE
DROP TABLE IF EXISTS driver_payouts;
CREATE TABLE driver_payouts (
    payout_id INT PRIMARY KEY AUTO_INCREMENT,
    driver_id INT,
    payout_amount DECIMAL(10,2),
    payout_date DATE,
    FOREIGN KEY (driver_id) REFERENCES drivers(driver_id)
);

