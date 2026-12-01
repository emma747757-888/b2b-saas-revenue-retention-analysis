-- Project: B2B SaaS Revenue & Customer Retention Analysis
-- Purpose: Create the plans table.
-- Database: b2b_saas_revenue_analysis
-- Select the project database
USE b2b_saas_revenue_analysis;
-- check the curently selected database
SELECT database ();

-- create the plans table
-- each row represents one subscription plan offered by the saas platform.
CREATE TABLE IF NOT EXISTS plans (
    plan_id INT PRIMARY KEY,
    plan_name VARCHAR(50) NOT NULL,
    monthly_price DECIMAL(10,2) NOT NULL,
    annual_price DECIMAL(10,2) NOT NULL
);
DESCRIBE plans;