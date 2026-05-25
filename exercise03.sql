USE session11;

CREATE TABLE transactions03(
	transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id INT,
    amount DECIMAL(10,2),
    log_message VARCHAR(255),
    transaction_date DATETIME DEFAULT CURRENT_TIMESTAMP,
		FOREIGN KEY (account_id) REFERENCES accounts(accountID)
);

SELECT * FROM accounts;
SELECT * FROM transactions03;

DELIMITER $$
CREATE PROCEDURE deposit_with_logging(IN p_account_id INT, IN p_amount DECIMAL(10,2))
BEGIN
	DECLARE EXIT HANDLER FOR SQLEXCEPTION ROLLBACK;
	START TRANSACTION;
	UPDATE accounts
    SET balance = balance + p_amount
    WHERE accountID = p_account_id;
    
    INSERT INTO transactions03(account_id, amount, log_message)
    VALUE(p_account_id, p_amount, 'nạp tiền vào tài khoản');
    
    COMMIT;
END $$
DELIMITER ;

DROP PROCEDURE deposit_with_logging;

CALL deposit_with_logging(3, 1000);