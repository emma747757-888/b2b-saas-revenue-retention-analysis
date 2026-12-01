
USE b2b_saas_revenue_analysis;

CREATE TABLE IF NOT EXISTS customer_activity (
    activity_id INT NOT NULL AUTO_INCREMENT COMMENT 'Unique activity record ID',
    customer_id INT NOT NULL COMMENT 'Unique customer ID',
    activity_date DATE NOT NULL COMMENT 'Date of customer activity',
    login_count INT NOT NULL DEFAULT 0 COMMENT 'Number of customer logins',
    feature_usage_count INT NOT NULL DEFAULT 0 COMMENT 'Number of feature usages',
    support_tickets INT NOT NULL DEFAULT 0 COMMENT 'Number of support tickets',

    PRIMARY KEY (activity_id),
    UNIQUE (customer_id, activity_date),
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)

) ENGINE=InnoDB
COMMENT = 'Daily customer product usage and engagement tracking';

DESCRIBE customer_activity;
