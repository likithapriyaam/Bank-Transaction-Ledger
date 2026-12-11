
USE Bank_Transaction_Ledger;

-- View 1: Customer account details
CREATE OR REPLACE VIEW customer_account_view AS
SELECT
    c.customer_id,
    c.customer_name,
    c.email,
    a.account_number,
    a.account_type,
    a.balance,
    a.status
FROM customers c
JOIN accounts a
ON c.customer_id = a.customer_id;

-- View 2: Complete transaction history
CREATE OR REPLACE VIEW transaction_history_view AS
SELECT
    t.transaction_id,
    c.customer_name,
    a.account_number,
    tt.type_name,
    t.amount,
    t.transaction_date,
    t.description
FROM transactions t
JOIN accounts a ON t.account_id = a.account_id
JOIN customers c ON a.customer_id = c.customer_id
JOIN transaction_types tt ON t.type_id = tt.type_id;

-- Display views
SELECT * FROM customer_account_view;
SELECT * FROM transaction_history_view;
