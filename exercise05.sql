USE session11;

CREATE TABLE products(
	id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    price DECIMAL(10,2),
    stock INT
);

CREATE TABLE orders(
	id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT,
    quantity INT,
    total_price DECIMAL(10,2),
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
		FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO products(product_name, price, stock)
VALUE ('laptop gaming', 20000000, 10);

SELECT * FROM products;

DELIMITER $$
CREATE PROCEDURE place_order(IN p_product_id INT, IN p_quantity int)
BEGIN
	DECLARE p_stock INT;
    DECLARE p_price DECIMAL(10,2);
	DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
		ROLLBACK;
	END;
    
    START TRANSACTION;
    
    SELECT stock INTO p_stock FROM products WHERE id = p_product_id;
    SELECT price INTO p_price FROM products WHERE id = p_product_id;
    
    IF p_stock >= p_quantity THEN
		UPDATE products
        SET stock = stock - p_quantity
        WHERE id = p_product_id;
        
        INSERT INTO orders(product_id, quantity, total_price)
        VALUES (p_product_id, p_quantity, p_quantity * p_price);
        
        COMMIT;
        SELECT 'đặt hàng thành công' AS message;
        
	ELSE
		ROLLBACK;
        SELECT 'số lượng hàng không đủ' AS message;
    END IF;
END $$
DELIMITER ;

DROP PROCEDURE place_order;

CALL place_order(1, 2);

SELECT * FROM products;

SELECT * FROM orders;