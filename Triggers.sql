-- ============================================
-- CLEANUP (RUN FIRST)
-- ============================================

DROP TRIGGER IF EXISTS trg_trans_insert;
DROP TRIGGER IF EXISTS trg_trans_update;
DROP TRIGGER IF EXISTS trg_trans_delete;

DROP VIEW IF EXISTS customer_transaction_view;

DROP TABLE IF EXISTS trans_log;
DROP TABLE IF EXISTS cust;
DROP TABLE IF EXISTS trans1;

-- ============================================
-- CREATE TRANS1 TABLE
-- ============================================

CREATE TABLE trans1 (
t_id INT PRIMARY KEY,
t_amount INT,
c_id INT NOT NULL UNIQUE
);

INSERT INTO trans1 VALUES
(1,10000,101),
(2,25000,102),
(3,41000,103),
(4,12000,104),
(5,30000,105);

-- ============================================
-- CREATE CUSTOMER TABLE
-- ============================================

CREATE TABLE cust (
t_id INT PRIMARY KEY,
name VARCHAR(20),
t_amount INT,
customer_id INT,
FOREIGN KEY (customer_id)
REFERENCES trans1(c_id)
);

INSERT INTO cust VALUES
(1,'Asha',15000,101),
(2,'Rohit',22000,102),
(3,'Priya',18000,103),
(4,'Vikram',25000,104),
(5,'Neha',30000,105);

-- ============================================
-- DISPLAY TABLES
-- ============================================

SELECT * FROM trans1;
SELECT * FROM cust;

-- ============================================
-- INNER JOIN
-- ============================================

SELECT
cust.customer_id,
cust.name,
cust.t_amount
FROM cust
INNER JOIN trans1
ON cust.customer_id = trans1.c_id;

-- ============================================
-- LEFT JOIN
-- ============================================

SELECT
cust.customer_id,
cust.name,
cust.t_amount
FROM cust
LEFT JOIN trans1
ON cust.customer_id = trans1.c_id;

-- ============================================
-- RIGHT JOIN
-- ============================================

SELECT
trans1.c_id,
cust.name,
trans1.t_amount
FROM trans1
RIGHT JOIN cust
ON trans1.c_id = cust.customer_id;

-- ============================================
-- FULL OUTER JOIN USING UNION
-- ============================================

SELECT
cust.customer_id,
cust.name,
cust.t_amount
FROM cust
LEFT JOIN trans1
ON cust.customer_id = trans1.c_id

UNION

SELECT
trans1.c_id,
cust.name,
trans1.t_amount
FROM trans1
RIGHT JOIN cust
ON trans1.c_id = cust.customer_id;

-- ============================================
-- CREATE VIEW
-- ============================================

CREATE VIEW customer_transaction_view AS
SELECT
cust.customer_id,
cust.name,
cust.t_amount AS customer_amount,
trans1.t_amount AS transaction_amount
FROM cust
INNER JOIN trans1
ON cust.customer_id = trans1.c_id;

SELECT * FROM customer_transaction_view;

SHOW FULL TABLES
WHERE Table_type='VIEW';

SHOW CREATE VIEW customer_transaction_view;

-- ============================================
-- LOG TABLE
-- ============================================

CREATE TABLE trans_log (
log_id INT AUTO_INCREMENT PRIMARY KEY,
action_type VARCHAR(20),
t_id INT,
t_amount INT,
c_id INT,
action_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- TRIGGERS
-- ============================================

DELIMITER //

CREATE TRIGGER trg_trans_insert
AFTER INSERT ON trans1
FOR EACH ROW
BEGIN
INSERT INTO trans_log(action_type,t_id,t_amount,c_id)
VALUES('INSERT',NEW.t_id,NEW.t_amount,NEW.c_id);
END//

CREATE TRIGGER trg_trans_update
AFTER UPDATE ON trans1
FOR EACH ROW
BEGIN
INSERT INTO trans_log(action_type,t_id,t_amount,c_id)
VALUES('UPDATE',NEW.t_id,NEW.t_amount,NEW.c_id);
END//

CREATE TRIGGER trg_trans_delete
AFTER DELETE ON trans1
FOR EACH ROW
BEGIN
INSERT INTO trans_log(action_type,t_id,t_amount,c_id)
VALUES('DELETE',OLD.t_id,OLD.t_amount,OLD.c_id);
END//

DELIMITER ;

-- ============================================
-- TEST TRIGGERS
-- ============================================

INSERT INTO trans1 VALUES (6,50000,106);

UPDATE trans1
SET t_amount = 55000
WHERE t_id = 6;

DELETE FROM trans1
WHERE t_id = 6;

SELECT * FROM trans_log;
