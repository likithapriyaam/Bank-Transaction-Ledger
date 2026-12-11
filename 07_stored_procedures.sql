
USE Bank_Transaction_Ledger;

DELIMITER //

-- 1. Deposit procedure
CREATE PROCEDURE deposit_money(
    IN p_account_id INT,
    IN p_amount DECIMAL(15,2)
)
BEGIN
    DECLARE v_type_id INT;

    IF p_amount IS NULL OR p_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid deposit amount';
    END IF;

    SELECT type_id INTO v_type_id
    FROM transaction_types
    WHERE type_name = 'DEPOSIT';

    INSERT INTO transactions
    (account_id, type_id, amount, description)
    VALUES
    (p_account_id, v_type_id, p_amount, 'Money deposited');
END //

-- 2. Withdrawal procedure
CREATE PROCEDURE withdraw_money(
    IN p_account_id INT,
    IN p_amount DECIMAL(15,2)
)
BEGIN
    DECLARE v_type_id INT;

    IF p_amount IS NULL OR p_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid withdrawal amount';
    END IF;

    SELECT type_id INTO v_type_id
    FROM transaction_types
    WHERE type_name = 'WITHDRAWAL';

    INSERT INTO transactions
    (account_id, type_id, amount, description)
    VALUES
    (p_account_id, v_type_id, p_amount, 'Money withdrawn');
END //

-- 3. Fund transfer procedure
CREATE PROCEDURE transfer_money(
    IN p_from_account INT,
    IN p_to_account INT,
    IN p_amount DECIMAL(15,2)
)
BEGIN
    DECLARE v_out_type INT;
    DECLARE v_in_type INT;
    DECLARE v_balance DECIMAL(15,2);
    DECLARE v_from_status VARCHAR(20);
    DECLARE v_to_status VARCHAR(20);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF p_amount IS NULL OR p_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid transfer amount';
    END IF;

    IF p_from_account = p_to_account THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot transfer to same account';
    END IF;

    START TRANSACTION;

    SELECT balance, status
    INTO v_balance, v_from_status
    FROM accounts
    WHERE account_id = p_from_account
    FOR UPDATE;

    SELECT status INTO v_to_status
    FROM accounts
    WHERE account_id = p_to_account
    FOR UPDATE;

    IF v_from_status <> 'ACTIVE' OR v_to_status <> 'ACTIVE' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Both accounts must be active';
    END IF;

    IF v_balance < p_amount THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient balance';
    END IF;

    SELECT type_id INTO v_out_type
    FROM transaction_types
    WHERE type_name = 'TRANSFER_OUT';

    SELECT type_id INTO v_in_type
    FROM transaction_types
    WHERE type_name = 'TRANSFER_IN';

    INSERT INTO transactions
    (account_id, type_id, amount, description)
    VALUES
    (p_from_account, v_out_type, p_amount, 'Fund transfer sent');

    INSERT INTO transactions
    (account_id, type_id, amount, description)
    VALUES
    (p_to_account, v_in_type, p_amount, 'Fund transfer received');

    INSERT INTO transfers
    (from_account, to_account, amount, status)
    VALUES
    (p_from_account, p_to_account, p_amount, 'SUCCESS');

    COMMIT;
END //

DELIMITER ;
