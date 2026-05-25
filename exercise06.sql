USE session11;

SELECT * FROM products;
SELECT * FROM orders;

ALTER TABLE orders
MODIFY COLUMN status VARCHAR(100) DEFAULT 'Completed'; 

UPDATE orders
SET status = 'Completed'
WHERE id = 2;

DELIMITER $$
CREATE PROCEDURE cancel_order(IN p_order_id INT)
BEGIN
	DECLARE p_status VARCHAR(100);
    DECLARE p_product_id INT;
    DECLARE p_quantity INT;

	DECLARE EXIT HANDLER FOR SQLEXCEPTION ROLLBACK;
    
    START TRANSACTION;
    
    SELECT product_id, quantity, status INTO p_product_id, p_quantity, p_status FROM orders WHERE id = p_order_id;
    
    IF p_status = 'Cancelled' THEN
		ROLLBACK;
        SELECT 'đơn hàng không tồn tại' AS message;
	ELSE
		UPDATE products
        SET stock = stock + p_quantity
		WHERE id = p_product_id;
        
        UPDATE orders
        SET statsu = 'Cancelled'
        WHERE id = p_order_id;
	END IF;
    
    COMMIT;
    SELECT 'hủy thành công' AS message;
END $$
DELIMITER ;

DROP PROCEDURE cancel_order;

CALL place_order(1, 3);
CALL cancel_order(3);