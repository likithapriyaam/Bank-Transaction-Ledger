
USE Bank_Transaction_Ledger;

-- Display all customers
SELECT * FROM customers;

-- Display all accounts
SELECT * FROM accounts;

-- Find a customer by name
SELECT * FROM customers
WHERE customer_name = 'Arun Kumar';

-- Find accounts with balance above 10000
SELECT * FROM accounts
WHERE balance > 10000;

-- Sort accounts by balance
SELECT * FROM accounts
ORDER BY balance DESC;

-- Update customer phone
UPDATE customers
SET phone = '9999999999'
WHERE customer_id = 1;

-- Count customers
SELECT COUNT(*) AS total_customers
FROM customers;

-- Total bank balance
SELECT SUM(balance) AS total_bank_balance
FROM accounts;

-- Average balance
SELECT AVG(balance) AS average_balance
FROM accounts;
