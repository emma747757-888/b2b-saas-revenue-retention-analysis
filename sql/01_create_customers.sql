
-- Project: B2B SaaS Revenue & Customer Retention Analysis
-- Purpose: Create the customers table.
-- Database: b2b_saas_revenue_analysis
-- Select the project database
USE b2b_saas_revenue_analysis;
-- Check the currently selected database
SELECT DATABASE();

-- Create the customers table
-- Each row represents one company using the SaaS platform.
CREATE TABLE IF NOT EXISTS customers (
    customer_id INT PRIMARY KEY,
    company_name VARCHAR(150) NOT NULL,
    industry VARCHAR(80),
    country VARCHAR(80),
    company_size VARCHAR(30),
    acquisition_date DATE,
    acquisition_channel VARCHAR(50));

-- Verify that the table has been created
SHOW TABLES;
-- Check the table structure and column definitions
DESCRIBE customers;
