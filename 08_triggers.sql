
USE Bank_Transaction_Ledger;

DELIMITER //

-- Before transaction insertion
CREATE TRIGGER before_transaction_insert
BEFORE INSERT ON transactions
FOR EACH ROW
BEGIN
    DECLARE v_balance DECIMAL(15,2);
    DECLARE v_status VARCHAR(20);
    DECLARE v_type VARCHAR(30);

    SELECT balance, status
    INTO v_balance, v_status
    FROM accounts
    WHERE account_id = NEW.account_id
    FOR UPDATE;

    SELECT type_name INTO v_type
    FROM transaction_types
    WHERE type_id = NEW.type_id;

    IF NEW.amount IS NULL OR NEW.amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Amount must be positive';
    END IF;

    IF v_status <> 'ACTIVE' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Account is not active';
    END IF;

    IF v_type IN ('WITHDRAWAL', 'TRANSFER_OUT')
       AND v_balance < NEW.amount THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient balance';
    END IF;
END //

-- After transaction insertion
CREATE TRIGGER after_transaction_insert
AFTER INSERT ON transactions
FOR EACH ROW
BEGIN
    DECLARE v_type VARCHAR(30);

    SELECT type_name INTO v_type
    FROM transaction_types
    WHERE type_id = NEW.type_id;

    IF v_type IN ('DEPOSIT', 'TRANSFER_IN') THEN
        UPDATE accounts
        SET balance = balance + NEW.amount
        WHERE account_id = NEW.account_id;

    ELSEIF v_type IN ('WITHDRAWAL', 'TRANSFER_OUT') THEN
        UPDATE accounts
        SET balance = balance - NEW.amount
        WHERE account_id = NEW.account_id;
    END IF;
END //

DELIMITER ;
