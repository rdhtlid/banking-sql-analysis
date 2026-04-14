-- DATA VALIDATION


-- 1. NULL CHECK
SELECT 
    (SELECT COUNT(*) FROM customers WHERE customer_id IS NULL) AS null_customers,
    (SELECT COUNT(*) FROM transactions WHERE amount_usd IS NULL) AS null_transactions;


-- 2. DUPLICATE CHECK

-- Duplicate customers
SELECT COUNT(*) AS duplicate_customers
FROM (
    SELECT customer_id
    FROM customers
    GROUP BY customer_id
    HAVING COUNT(*) > 1
);

-- Duplicate transactions
SELECT COUNT(*) AS duplicate_transactions
FROM (
    SELECT transaction_id
    FROM transactions
    GROUP BY transaction_id
    HAVING COUNT(*) > 1
);


-- 3. INVALID VALUE CHECK

-- Negative or zero transactions
SELECT COUNT(*) AS invalid_transactions
FROM transactions
WHERE amount_usd <= 0;


-- 4. RELATIONAL INTEGRITY CHECK

-- Accounts without customers
SELECT COUNT(*) AS orphan_accounts
FROM accounts a
LEFT JOIN customers c 
ON a.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- Transactions without accounts
SELECT COUNT(*) AS orphan_transactions
FROM transactions t
LEFT JOIN accounts a
ON t.account_id = a.account_id
WHERE a.account_id IS NULL;


-- 5. DATE RANGE CHECK

SELECT 
    MIN(transaction_date) AS min_date,
    MAX(transaction_date) AS max_date
FROM transactions;