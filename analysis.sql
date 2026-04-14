-- 1. DATA EXPLORATION

SELECT * FROM customers LIMIT 10;
SELECT * FROM accounts LIMIT 10;
SELECT * FROM transactions LIMIT 10;


-- 2. JOIN TABLES

-- Customer & Account
SELECT 
    c.customer_id,
    c.first_name,
    a.account_id
FROM customers c
JOIN accounts a 
ON c.customer_id = a.customer_id
LIMIT 10;

-- Customer, Account, Transaction
SELECT 
    c.customer_id,
    c.first_name,
    t.amount_usd,
    t.transaction_date
FROM customers c
JOIN accounts a ON c.customer_id = a.customer_id
JOIN transactions t ON a.account_id = t.account_id
LIMIT 10;

-- 3. CUSTOMER ANALYSIS

-- Total spending per customer
SELECT 
    c.customer_id,
    c.first_name,
    SUM(t.amount_usd) AS total_spent
FROM customers c
JOIN accounts a ON c.customer_id = a.customer_id
JOIN transactions t ON a.account_id = t.account_id
GROUP BY c.customer_id, c.first_name
ORDER BY total_spent DESC
LIMIT 10;


-- 4. CUSTOMER BEHAVIOR

-- Transaction count & average
SELECT 
    c.customer_id,
    c.first_name,
    COUNT(t.transaction_id) AS total_transactions,
    AVG(t.amount_usd) AS avg_transaction
FROM customers c
JOIN accounts a ON c.customer_id = a.customer_id
JOIN transactions t ON a.account_id = t.account_id
GROUP BY c.customer_id, c.first_name
ORDER BY total_transactions DESC
LIMIT 10;


-- 5. HIGH VALUE CUSTOMER

SELECT *
FROM (
    SELECT 
        c.customer_id,
        c.first_name,
        SUM(t.amount_usd) AS total_spent
    FROM customers c
    JOIN accounts a ON c.customer_id = a.customer_id
    JOIN transactions t ON a.account_id = t.account_id
    GROUP BY c.customer_id, c.first_name
)
WHERE total_spent > 500000;


-- 6. CUSTOMER RANKING (WINDOW FUNCTION)

WITH customer_spending AS (
    SELECT 
        c.customer_id,
        c.first_name,
        SUM(t.amount_usd) AS total_spent
    FROM customers c
    JOIN accounts a ON c.customer_id = a.customer_id
    JOIN transactions t ON a.account_id = t.account_id
    GROUP BY c.customer_id, c.first_name
)

SELECT *,
    RANK() OVER (ORDER BY total_spent DESC) AS customer_rank
FROM customer_spending
LIMIT 10;


-- 7. SUSPICIOUS TRANSACTIONS (FRAUD SIGNAL)


SELECT 
    transaction_id,
    account_id,
    amount_usd,
    transaction_date
FROM transactions
WHERE amount_usd > 10000
ORDER BY amount_usd DESC;


-- 8. MONTHLY TRANSACTION TREND

SELECT 
    strftime('%Y-%m', transaction_date) AS month,
    COUNT(*) AS total_transactions,
    SUM(amount_usd) AS total_amount
FROM transactions
GROUP BY month
ORDER BY month;