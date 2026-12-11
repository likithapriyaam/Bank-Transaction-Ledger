
USE Bank_Transaction_Ledger;

-- 1. Customer details with account details
SELECT
    c.customer_id,
    c.customer_name,
    a.account_number,
    a.account_type,
    a.balance
FROM customers c
INNER JOIN accounts a
ON c.customer_id = a.customer_id;

-- 2. Transaction history with customer names
SELECT
    t.transaction_id,
    c.customer_name,
    a.account_number,
    tt.type_name,
    t.amount,
    t.transaction_date
FROM transactions t
JOIN accounts a ON t.account_id = a.account_id
JOIN customers c ON a.customer_id = c.customer_id
JOIN transaction_types tt ON t.type_id = tt.type_id;

-- 3. Highest account balance
SELECT MAX(balance) AS highest_balance
FROM accounts;

-- 4. Lowest account balance
SELECT MIN(balance) AS lowest_balance
FROM accounts;

-- 5. Customers having balance above average
SELECT c.customer_name, a.balance
FROM customers c
JOIN accounts a ON c.customer_id = a.customer_id
WHERE a.balance > (
    SELECT AVG(balance) FROM accounts
);

-- 6. Count accounts by account type
SELECT account_type, COUNT(*) AS total_accounts
FROM accounts
GROUP BY account_type;

-- 7. Total deposits per account
SELECT account_id, SUM(amount) AS total_deposits
FROM transactions
WHERE type_id = 1
GROUP BY account_id;

-- 8. Total withdrawals per account
SELECT account_id, SUM(amount) AS total_withdrawals
FROM transactions
WHERE type_id = 2
GROUP BY account_id;

-- 9. Latest transactions
SELECT *
FROM transactions
ORDER BY transaction_date DESC
LIMIT 10;

-- 10. Accounts with no transactions
SELECT a.*
FROM accounts a
LEFT JOIN transactions t
ON a.account_id = t.account_id
WHERE t.transaction_id IS NULL;
