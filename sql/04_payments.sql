
-- Project: B2B SaaS Revenue & Customer Retention Analysis
-- Purpose: Store customer payment transactions.

USE b2b_saas_revenue_analysis;

CREATE TABLE IF NOT EXISTS payments (
    payment_id INT PRIMARY KEY,
    subscription_id INT NOT NULL,
    payment_date DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_status VARCHAR(20) NOT NULL,
    CONSTRAINT fk_payments_subscription
        FOREIGN KEY (subscription_id)
        REFERENCES subscriptions(subscription_id)
);

-- Verify table structure
DESCRIBE payments;
