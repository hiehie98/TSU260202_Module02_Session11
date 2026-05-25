USE session11;

DELIMITER $$
CREATE PROCEDURE withdraw_money(IN p_account_id INT, IN p_amount DECIMAL(10,2))
BEGIN
	DECLARE p_balance DECIMAL(10,2) DEFAULT 0;
	START TRANSACTION;    
    UPDATE accounts
    SET balance = balance - p_amount
    WHERE accountID = p_account_id;
    
    SET p_balance = (SELECT balance FROM accounts WHERE accountID = p_account_id);
    IF p_balance < 0 THEN
		ROLLBACK;
        SELECT 'số dư không đủ' AS message;
	ELSE
		COMMIT;
        SELECT 'rút tiền thành công' AS message;
	END IF;
END $$
DELIMITER ;

DROP PROCEDURE withdraw_money;

SELECT * FROM accounts;
SELECT * FROM transactions;

CALL withdraw_money(2, 2000);