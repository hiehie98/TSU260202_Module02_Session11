USE session11;

CREATE TABLE accounts04(
	account_id INT PRIMARY KEY,
    balance DECIMAL(15,2)
);

INSERT INTO accounts04
VALUES(4, 2000000),
(5, 0);

SELECT * FROM accounts04;

DELIMITER $$
CREATE PROCEDURE transfer_money(IN p_sender_id INT, IN p_receiver_id INT, IN p_amount DECIMAL(10,2))
BEGIN
	DECLARE p_balance DECIMAL(10,2);
    
	DECLARE EXIT HANDLER FOR SQLEXCEPTION ROLLBACK;
    
    START TRANSACTION;
    
    SELECT balance INTO p_balance FROM accounts04 WHERE account_id = p_sender_id;
    
    IF p_balance < p_amount THEN
		ROLLBACK;
        SELECT 'số tiền trong tài khoản không đủ' AS message;
	ELSE 
		UPDATE accounts04 SET balance = balance - p_amount WHERE account_id = p_sender_id;
		UPDATE accounts04 SET balance = balance + p_amount WHERE account_id = p_receiver_id;
	END IF;
    
    COMMIT;
END $$
DELIMITER ;

CALL transfer_money(4, 5, 3000000);