-- =========================================================
-- Customer Churn Analysis
-- Database creation and table setup script
-- Compatible with MySQL
-- =========================================================

-- Create database
CREATE DATABASE IF NOT EXISTS customer_churn_db;

-- Select database
USE customer_churn_db;

-- Create main table
CREATE TABLE IF NOT EXISTS churn_data (
    customerID VARCHAR(50) PRIMARY KEY,
    gender VARCHAR(20),
    SeniorCitizen VARCHAR(10),
    Partner VARCHAR(10),
    Dependents VARCHAR(10),
    tenure INT,
    PhoneService VARCHAR(10),
    MultipleLines VARCHAR(30),
    InternetService VARCHAR(30),
    OnlineSecurity VARCHAR(30),
    OnlineBackup VARCHAR(30),
    DeviceProtection VARCHAR(30),
    TechSupport VARCHAR(30),
    StreamingTV VARCHAR(30),
    StreamingMovies VARCHAR(30),
    Contract VARCHAR(30),
    PaperlessBilling VARCHAR(10),
    PaymentMethod VARCHAR(50),
    MonthlyCharges DECIMAL(10,2),
    TotalCharges DECIMAL(10,2),
    Churn VARCHAR(10)
);

-- =========================================================
-- Optional: import cleaned dataset into the table
-- IMPORTANT:
-- 1. Update the file path below to match your local machine
-- 2. Make sure local_infile is enabled in MySQL if needed
-- 3. This script expects the cleaned CSV file:
--    data/processed/churn_cleaned.csv
-- =========================================================

-- Example import command:
-- LOAD DATA LOCAL INFILE '/path/to/churn_cleaned.csv'
-- INTO TABLE churn_data
-- FIELDS TERMINATED BY ','
-- ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS
-- (customerID, gender, SeniorCitizen, Partner, Dependents, tenure, PhoneService,
--  MultipleLines, InternetService, OnlineSecurity, OnlineBackup, DeviceProtection,
--  TechSupport, StreamingTV, StreamingMovies, Contract, PaperlessBilling,
--  PaymentMethod, MonthlyCharges, TotalCharges, Churn);

-- Example verification queries
SELECT COUNT(*) AS total_rows FROM churn_data;
SELECT * FROM churn_data LIMIT 5;

