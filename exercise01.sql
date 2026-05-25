CREATE DATABASE session11;
USE session11;

CREATE TABLE accounts(
	accountID INT PRIMARY KEY,
    balance DECIMAL(10,2)
);

CREATE TABLE transactions(
	transactionID INT PRIMARY KEY,
    fromAccountID INT,
    toAccountID INT,
    amount DECIMAL(10,2),
    transactionDate DATETIME
);

INSERT INTO accounts (accountID, balance) VALUES
(1, 5000.00),
(2, 12000.50),
(3, 7500.75),
(4, 3000.00),
(5, 9800.25),
(6, 15000.00),
(7, 4500.00),
(8, 20000.00),
(9, 6700.00),
(10, 8900.00);

INSERT INTO transactions (transactionID, fromAccountID, toAccountID, amount, transactionDate) VALUES
(1, 1, 2, 1000.00, '2026-05-01 09:30:00'),
(2, 2, 3, 2500.50, '2026-05-02 11:15:00'),
(3, 3, 4, 500.75, '2026-05-03 14:20:00'),
(4, 4, 5, 1200.00, '2026-05-04 16:45:00'),
(5, 5, 6, 3000.25, '2026-05-05 10:00:00'),
(6, 6, 7, 2000.00, '2026-05-06 13:30:00'),
(7, 7, 8, 1500.00, '2026-05-07 15:50:00'),
(8, 8, 9, 4000.00, '2026-05-08 17:10:00'),
(9, 9, 10, 2200.00, '2026-05-09 12:25:00'),
(10, 10, 1, 1800.00, '2026-05-10 08:40:00');

START TRANSACTION;

UPDATE accounts
SET balance = balance + 1000000
WHERE accountID = 1;

COMMIT;

SELECT * FROM accounts;