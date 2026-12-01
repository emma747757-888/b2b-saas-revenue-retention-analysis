
-- Project: B2B SaaS Revenue & Customer Retention Analysis
-- Purpose: Store customer subscription history and track subscription changes.
-- Table grain: One row represents one subscription record.

USE b2b_saas_revenue_analysis;

-- Create the subscriptions table
CREATE TABLE IF NOT EXISTS subscriptions (
    subscription_id INT PRIMARY KEY,       -- Unique identifier for each subscription
    customer_id INT NOT NULL,              -- Customer associated with the subscription
    plan_id INT NOT NULL,                  -- Subscription plan selected by the customer
    start_date DATE NOT NULL,              -- Date when the subscription starts
    cancellation_date DATE,                -- Date when the customer requests cancellation
    end_date DATE,                         -- Date when the subscription actually ends
    billing_cycle VARCHAR(20) NOT NULL,   -- Billing frequency: monthly or annual
    subscription_status VARCHAR(20) NOT NULL, -- Current subscription status

    -- Link each subscription to an existing customer
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    -- Link each subscription to an existing plan
    FOREIGN KEY (plan_id)
        REFERENCES plans(plan_id),

    -- Restrict billing cycle to valid values
    CHECK (billing_cycle IN ('monthly', 'annual')),

    -- Restrict subscription status to valid values
    CHECK (subscription_status IN ('active', 'cancelled', 'expired')),

    -- Ensure the end date is not earlier than the start date
    CHECK (end_date IS NULL OR end_date >= start_date),

    -- Ensure the cancellation date is not earlier than the start date
    CHECK (cancellation_date IS NULL OR cancellation_date >= start_date)
);

-- Verify the table structure
DESCRIBE subscriptions;
