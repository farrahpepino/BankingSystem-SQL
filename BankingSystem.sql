CREATE DATABASE BankingSystem;

USE BankingSystem;

CREATE TABLE users(
id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(100) NOT NULL,
balance DECIMAL(10,2) NOT NULL DEFAULT 0.0
);

DELIMITER $$
CREATE PROCEDURE InsertUser(IN pName VARCHAR(100), IN pBalance DECIMAL(10,2))
BEGIN
	INSERT INTO users (name, balance)
    VALUES (pName, pBalance);
END$$
DELIMITER ;

DELIMITER $$
CREATE PROCEDURE Withdraw(IN pUserId INT, IN pAmount DECIMAL (10,2))
BEGIN
	-- DECLARE A NEW VARIABLE  
	DECLARE currentBalance DECIMAL(10,2);
    SELECT balance INTO currentBalance FROM users WHERE id = pUserId;
    
    IF currentBalance >= pAmount THEN
		UPDATE users 
        SET balance = balance - pAmount
        WHERE id = pUserId;
	ELSE 
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient balance.';
	END IF;
END $$
DELIMITER ;


DELIMITER $$ 
CREATE PROCEDURE Deposit(IN pUserId INT, IN pAmount DECIMAL(10,2))
BEGIN 
	DECLARE currentBalance DECIMAL (10,2);
    SELECT balance INTO currentBalance FROM users WHERE id = pUserId;
    
    IF (currentBalance + pAmount) < 99999999.99 THEN
		UPDATE users
		SET balance = balance + pAmount
		WHERE id = pUserId;
	ELSE 
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'ACCOUNT REACHED MAXIMUM.';
	END IF;
END $$
DELIMITER ;

DELIMITER $$
CREATE FUNCTION GetBalance (pUserId INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC -- SAME OUTPUT FOR THE SAME INPUT 
BEGIN 
	DECLARE userBalance DECIMAL(10,2);
    
    SELECT balance into userBalance
    FROM users 
    WHERE id = pUserId;
    
    RETURN userBalance;
END $$
DELIMITER ;

DELIMITER $$
CREATE PROCEDURE GetUser(IN pUserId INT)
BEGIN 
	SELECT * FROM users WHERE id = pUserId;
END $$
DELIMITER ;

SELECT * FROM users;

    
    



