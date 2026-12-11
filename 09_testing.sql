
USE Bank_Transaction_Ledger;

-- 1. Check initial account balances
SELECT * FROM accounts;

-- 2. Deposit Rs. 2000 into account 1
CALL deposit_money(1, 2000);

-- 3. Withdraw Rs. 1000 from account 2
CALL withdraw_money(2, 1000);

-- 4. Transfer Rs. 3000 from account 1 to account 2
CALL transfer_money(1, 2, 3000);

-- 5. Check updated balances
SELECT * FROM accounts;

-- 6. Check transaction history
SELECT * FROM transaction_history_view;

-- 7. Check transfer history
SELECT * FROM transfers;

-- 8. Check customer account report
SELECT * FROM customer_account_view;

-- 9. Check total balance
SELECT SUM(balance) AS total_balance
FROM accounts;

-- 10. Check transaction count
SELECT COUNT(*) AS total_transactions
FROM transactions;
