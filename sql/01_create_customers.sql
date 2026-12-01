
-- Project: CloudFlow Analytics
-- Purpose: Create the customers table for the B2B SaaS revenue and retention analysis.
-- Database: cloudflow_analytics

-- Select the project database
USE cloudflow_analytics;

-- Check the currently selected database
SELECT DATABASE();

-- Create the customers table
-- Each row represents one company that has subscribed to CloudFlow.
CREATE TABLE IF NOT EXISTS customers (
    customer_id INT PRIMARY KEY,
    company_name VARCHAR(150) NOT NULL,
    industry VARCHAR(80),
    country VARCHAR(80),
    company_size VARCHAR(30),
    acquisition_date DATE,
    acquisition_channel VARCHAR(50)
);

-- Verify that the table has been created
SHOW TABLES;

-- Check the table structure and column definitions
DESCRIBE customers;
