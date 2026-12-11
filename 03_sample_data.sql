
USE Bank_Transaction_Ledger;

-- Insert customers
INSERT INTO customers
(customer_name, email, phone, address)
VALUES
('Arun Kumar', 'arun@gmail.com', '9876543210', 'Chennai'),
('Priya Sharma', 'priya@gmail.com', '9876543211', 'Coimbatore'),
('Rahul Raj', 'rahul@gmail.com', '9876543212', 'Madurai'),
('Divya S', 'divya@gmail.com', '9876543213', 'Trichy'),
('Karthik M', 'karthik@gmail.com', '9876543214', 'Salem');

-- Insert accounts
INSERT INTO accounts
(customer_id, account_number, account_type, balance)
VALUES
(1, 'BANK10001', 'Savings', 10000),
(2, 'BANK10002', 'Savings', 15000),
(3, 'BANK10003', 'Current', 20000),
(4, 'BANK10004', 'Savings', 12000),
(5, 'BANK10005', 'Current', 25000);

-- Insert transaction types
INSERT INTO transaction_types (type_name)
VALUES
('DEPOSIT'),
('WITHDRAWAL'),
('TRANSFER_IN'),
('TRANSFER_OUT');

-- Check records
SELECT * FROM customers;
SELECT * FROM accounts;
SELECT * FROM transaction_types;
