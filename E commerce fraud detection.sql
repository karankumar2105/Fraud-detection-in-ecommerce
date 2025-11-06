create database fraud_detection;
drop database fraud_detection;
use fraud_detection;

CREATE TABLE customers (
    customer_id VARCHAR(50) PRIMARY KEY,
    customer_age INT,
    customer_location VARCHAR(100),
    account_age_days INT
);

CREATE TABLE transactions (
    transaction_id VARCHAR(50) PRIMARY KEY,
    customer_id VARCHAR(50),
    transaction_Amount FLOAT,
    transaction_date DATETIME,
    payment_method VARCHAR(50),
    product_category VARCHAR(50),
    quantity INT,
    device_used VARCHAR(50),
    ip_address VARCHAR(50),
    shipping_address TEXT,
    billing_address TEXT,
    is_fraudulent INT,
    transaction_hour INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- High-value transactions with customer details
SELECT t.transaction_amount, c.customer_location, t.is_fraudulent
FROM transactions t
JOIN customers c ON t.customer_id = c.customer_id
WHERE t.transaction_amount > 1000
LIMIT 1000;


-- Fraud rate by customer location
SELECT c.customer_location,
       COUNT(*) AS total_txns,
       SUM(t.is_fraudulent) AS fraud_txns,
       ROUND(SUM(t.is_fraudulent) * 100.0 / COUNT(*), 2) AS fraud_rate
FROM transactions t
JOIN customers c ON t.customer_id = c.customer_id
GROUP BY c.customer_location
ORDER BY fraud_rate DESC;

describe transactions;
describe customers;

SELECT COUNT(*) FROM transactions;
