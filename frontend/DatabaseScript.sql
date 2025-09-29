-- ======================================================
-- CLEAN DATABASE SCRIPT FOR MEGA_FILL
-- ======================================================

-- Create the database if it doesn't exist
CREATE DATABASE IF NOT EXISTS mega_fill;
USE mega_fill;

-- Drop tables if they exist (clean start)
DROP TABLE IF EXISTS mobilepayments;
DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS pumps;
DROP TABLE IF EXISTS stations;
DROP TABLE IF EXISTS users;

-- ======================================================
-- USERS TABLE
-- ======================================================
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE users
CHANGE COLUMN phone Password VARCHAR(255) NOT NULL;

-- ======================================================
-- STATIONS TABLE
-- ======================================================
CREATE TABLE stations (
    station_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(200) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ======================================================
-- PUMPS TABLE
-- ======================================================
CREATE TABLE pumps (
    pump_id INT AUTO_INCREMENT PRIMARY KEY,
    station_id INT NOT NULL,
    pump_number VARCHAR(20) NOT NULL,
    fuel_type VARCHAR(50) DEFAULT 'Petrol',
    price_per_litre DECIMAL(10,2) DEFAULT 0.00,
    status ENUM('Active', 'Inactive') DEFAULT 'Active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (station_id) REFERENCES stations(station_id)
);

-- ======================================================
-- TRANSACTIONS TABLE
-- ======================================================
CREATE TABLE transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    pump_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    start_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (pump_id) REFERENCES pumps(pump_id)
);

-- ======================================================
-- MOBILE PAYMENTS TABLE
-- ======================================================
CREATE TABLE mobilepayments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    transaction_id INT NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (transaction_id) REFERENCES transactions(transaction_id)
);

-- ======================================================
-- SAMPLE DATA INSERTION
-- ======================================================

-- USERS
INSERT INTO users (name, email, Password) VALUES
('John Claude', 'johnC@gmail.com', '0721070360'),
('Jane Smith', 'janeSmith23@gmail.com', '0714636392');

INSERT INTO users (name, email, Password) VALUES
('admin', 'ShamelessUs@14237155', 0714636392);




-- STATIONS
INSERT INTO stations (name, location) VALUES
('Engine Sibasa', '37 Maluwa Street, Mpephu Drive, Sibasa, Thohoyandou, Limpopo'),
('Viva Fuel Station Thohoyandou', 'R523, Thohoyandou, Limpopo, 0950');

-- PUMPS
INSERT INTO pumps (station_id, pump_number, fuel_type, price_per_litre, status) VALUES
(1, 'Pump 1', 'Petrol', 23.50, 'Active'),
(1, 'Pump 2', 'Diesel', 25.00, 'Inactive'),
(2, 'Pump 3', 'Petrol', 22.00, 'Active');

-- TRANSACTIONS
INSERT INTO transactions (user_id, pump_id, amount) VALUES
(1, 1, 500.00),
(2, 3, 300.00);

-- MOBILE PAYMENTS
INSERT INTO mobilepayments (transaction_id, payment_method, amount) VALUES
(1, 'M-Pesa', 500.00),
(2, 'PayPal', 300.00);

-- ======================================================
-- VERIFY DATA
-- ======================================================
USE mega_fill;
SELECT * FROM users;
SELECT * FROM stations;
SELECT * FROM pumps;
SELECT * FROM transactions;
SELECT * FROM mobilepayments;