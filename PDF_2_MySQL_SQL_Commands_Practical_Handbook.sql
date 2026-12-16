
-- It creates and selects sql_training automatically.
CREATE DATABASE IF NOT EXISTS sql_training;
USE sql_training;

SET FOREIGN_KEY_CHECKS = 0;

DROP TEMPORARY TABLE IF EXISTS ManagerNames;
DROP TABLE IF EXISTS Employee_DeleteLab;
DROP TABLE IF EXISTS EmployeeDetails_Lab;
DROP TABLE IF EXISTS Employee_Lab;
DROP TABLE IF EXISTS SalaryAudit;
DROP TABLE IF EXISTS Employee;
DROP TABLE IF EXISTS Department;
DROP TABLE IF EXISTS products_practice;
DROP TABLE IF EXISTS employee_archive;
DROP TABLE IF EXISTS bank_accounts;
DROP TABLE IF EXISTS emp_schema_v2;
DROP TABLE IF EXISTS emp_schema;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
SET FOREIGN_KEY_CHECKS = 1;
-- PDF 2: MYSQL SQL COMMANDS COMPLETE PRACTICAL HANDBOOK
-- DATABASE: sql_training
-- ============================================================
-- Disable safe update mode
SET SQL_SAFE_UPDATES = 0;


-- 97. VERIFY THE SELECTED DATABASE
SELECT DATABASE();
SHOW DATABASES;


-- 98. CREATE DEPARTMENTS TABLE
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(30) NOT NULL UNIQUE
) ENGINE=InnoDB;


-- 99. CREATE EMPLOYEES TABLE
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50) NOT NULL,
    dept_id INT,
    salary DECIMAL(10,2) NOT NULL CHECK (salary>=0),
    city VARCHAR(40),
    FOREIGN KEY (dept_id)
    REFERENCES departments(dept_id)
) ENGINE=InnoDB;


-- 100. INSERT DEPARTMENTS
INSERT INTO departments(dept_id,dept_name)
VALUES
(1,'IT'),
(2,'HR'),
(3,'Finance'),
(4,'Sales');


-- 101. INSERT EMPLOYEES
INSERT INTO employees
(emp_id,emp_name,dept_id,salary,city)
VALUES
(101,'Asha',1,60000,'Bangalore'),
(102,'Ravi',2,45000,'Mysore'),
(103,'Neha',1,75000,'Bangalore'),
(104,'Kiran',3,50000,'Pune'),
(105,'Meera',2,55000,'Bangalore'),
(106,'Arjun',NULL,40000,NULL);


-- 102. VIEW TABLE DATA
SELECT * FROM departments;
SELECT * FROM employees ORDER BY emp_id;


-- ============================================================
-- DDL: CREATE TABLE AND CONSTRAINTS
-- ============================================================

-- 103. CREATE PRACTICE SCHEMA TABLE
CREATE TABLE emp_schema (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INT CHECK(age>=18),
    salary DECIMAL(10,2) DEFAULT 30000.00,
    city VARCHAR(40) DEFAULT 'Bangalore'
) ENGINE=InnoDB;


-- 104. SHOW TABLES AND STRUCTURE
SHOW TABLES;
DESCRIBE emp_schema;
SHOW CREATE TABLE emp_schema;


-- ============================================================
-- ALTER TABLE
-- ============================================================

-- 105. ADD COLUMN
ALTER TABLE emp_schema
ADD phone VARCHAR(15);


-- 106. MODIFY COLUMN
ALTER TABLE emp_schema
MODIFY phone VARCHAR(20);


-- 107. RENAME COLUMN
ALTER TABLE emp_schema
RENAME COLUMN phone TO mobile;


-- 108. SET DEFAULT
ALTER TABLE emp_schema
ALTER COLUMN city SET DEFAULT 'Pune';


-- 109. DROP DEFAULT
ALTER TABLE emp_schema
ALTER COLUMN city DROP DEFAULT;


-- 110. ADD CHECK CONSTRAINT
ALTER TABLE emp_schema
ADD CONSTRAINT chk_salary CHECK(salary>=0);


-- 111. DROP CHECK CONSTRAINT
ALTER TABLE emp_schema
DROP CHECK chk_salary;


-- 112. DROP COLUMN
ALTER TABLE emp_schema
DROP COLUMN mobile;


-- 113. RENAME TABLE
RENAME TABLE emp_schema TO emp_schema_v2;

SHOW TABLES;

RENAME TABLE emp_schema_v2 TO emp_schema;


-- ============================================================
-- TRUNCATE, DROP, VIEW AND INDEX
-- ============================================================

-- 114. INSERT PRACTICE RECORD
INSERT INTO emp_schema(name,age,city)
VALUES('Demo',25,'Bangalore');


-- 115. COUNT RECORDS
SELECT COUNT(*) FROM emp_schema;


-- 116. TRUNCATE TABLE
TRUNCATE TABLE emp_schema;


-- 117. DROP TABLE
DROP TABLE emp_schema;


-- 118. CREATE VIEW
CREATE VIEW high_earners AS
SELECT emp_id,emp_name,salary
FROM employees
WHERE salary>=60000;


-- 119. READ VIEW
SELECT * FROM high_earners
ORDER BY emp_id;


-- 120. DROP VIEW
DROP VIEW high_earners;


-- 121. CREATE INDEX
CREATE INDEX idx_emp_salary
ON employees(salary);


-- 122. SHOW INDEX
SHOW INDEX FROM employees;


-- 123. DROP INDEX
DROP INDEX idx_emp_salary ON employees;


-- ============================================================
-- DELETE VS TRUNCATE VS DROP
-- ============================================================

-- 124. DELETE ONE EMPLOYEE
SELECT * FROM employees WHERE emp_id=106;

START TRANSACTION;

DELETE FROM employees
WHERE emp_id=106;

ROLLBACK;


-- Examples only: do not execute against the core table.
-- TRUNCATE TABLE employees;
-- DROP TABLE employees;


-- ============================================================
-- DML: INSERT
-- ============================================================

-- 125. INSERT ONE EMPLOYEE
START TRANSACTION;

INSERT INTO employees
(emp_id,emp_name,dept_id,salary,city)
VALUES
(107,'Vijay',1,48000,'Bangalore');

ROLLBACK;


-- 126. INSERT MULTIPLE EMPLOYEES
START TRANSACTION;

INSERT INTO employees
(emp_id,emp_name,dept_id,salary,city)
VALUES
(108,'Divya',2,52000,'Mysore'),
(109,'Suman',NULL,42000,NULL);

SELECT emp_id,emp_name,salary
FROM employees
WHERE emp_id>=107
ORDER BY emp_id;

ROLLBACK;


-- ============================================================
-- UPDATE AND DELETE
-- ============================================================

-- 127. UPDATE EMPLOYEE
SELECT * FROM employees WHERE emp_id=101;

START TRANSACTION;

UPDATE employees
SET salary=65000
WHERE emp_id=101;

UPDATE employees
SET city='Mysore',dept_id=2
WHERE emp_id=101;

SELECT * FROM employees WHERE emp_id=101;

ROLLBACK;


-- 128. DELETE EMPLOYEE
START TRANSACTION;

DELETE FROM employees
WHERE emp_id=106;

SELECT COUNT(*) AS remaining
FROM employees;

ROLLBACK;

SELECT COUNT(*) AS restored
FROM employees;


-- ============================================================
-- INSERT SELECT, UPSERT AND REPLACE
-- ============================================================

-- 129. CREATE ARCHIVE TABLE
CREATE TABLE employee_archive LIKE employees;


-- 130. INSERT USING SELECT
INSERT INTO employee_archive
SELECT *
FROM employees
WHERE salary>=60000;


-- 131. VIEW ARCHIVE
SELECT emp_id,emp_name
FROM employee_archive
ORDER BY emp_id;


-- 132. UPSERT / ON DUPLICATE KEY UPDATE
START TRANSACTION;

INSERT INTO employees
(emp_id,emp_name,dept_id,salary,city)
VALUES
(101,'Asha',1,62000,'Bangalore')
ON DUPLICATE KEY UPDATE
salary=62000;

SELECT salary FROM employees WHERE emp_id=101;

ROLLBACK;


-- 133. REPLACE INTO
REPLACE INTO employee_archive
(emp_id,emp_name,dept_id,salary,city)
VALUES
(101,'Asha',1,63000,'Bangalore');

SELECT salary
FROM employee_archive
WHERE emp_id=101;


-- 134. DROP ARCHIVE TABLE
DROP TABLE employee_archive;


-- ============================================================
-- DQL / DRL: SELECT
-- ============================================================

-- 135. SELECT ALL
SELECT * FROM employees
ORDER BY emp_id;


-- 136. SELECT SPECIFIC COLUMNS
SELECT emp_name,salary
FROM employees
ORDER BY emp_id;


-- 137. SELECT WITH ALIAS
SELECT emp_name AS employee,
       salary AS monthly_salary
FROM employees;


-- 138. DISTINCT
SELECT DISTINCT dept_id
FROM employees
ORDER BY dept_id;


-- 139. CALCULATE ANNUAL SALARY
SELECT emp_name,
       salary*12 AS annual_salary
FROM employees
WHERE emp_id=101;


-- ============================================================
-- WHERE AND FILTERING OPERATORS
-- ============================================================

-- 140. SALARY FILTER
SELECT emp_name
FROM employees
WHERE salary>=55000;


-- 141. AND CONDITION
SELECT emp_name
FROM employees
WHERE city='Bangalore'
AND salary>55000;


-- 142. OR CONDITION
SELECT emp_name
FROM employees
WHERE city='Pune'
OR city='Mysore';


-- 143. BETWEEN
SELECT emp_name
FROM employees
WHERE salary BETWEEN 45000 AND 55000;


-- 144. IN
SELECT emp_name
FROM employees
WHERE dept_id IN(1,3);


-- 145. LIKE
SELECT emp_name
FROM employees
WHERE emp_name LIKE 'A%';


-- 146. IS NULL
SELECT emp_name
FROM employees
WHERE dept_id IS NULL;


-- ============================================================
-- ORDER BY, LIMIT AND FUNCTIONS
-- ============================================================

-- 147. TOP THREE SALARIES
SELECT emp_name,salary
FROM employees
ORDER BY salary DESC,emp_id ASC
LIMIT 3;


-- 148. PAGINATION
SELECT emp_name
FROM employees
ORDER BY emp_id
LIMIT 2 OFFSET 2;


-- 149. STRING AND NUMERIC FUNCTIONS
SELECT UPPER(emp_name),
       LOWER(city),
       CHAR_LENGTH(emp_name),
       ROUND(salary,0)
FROM employees
WHERE emp_id=101;


-- 150. DATE AND TIME FUNCTIONS
SELECT NOW() AS current_datetime,
       CURDATE() AS today;


-- 151. COALESCE
SELECT emp_name,
       COALESCE(city,'Unknown') AS city_name
FROM employees
WHERE emp_id=106;


-- ============================================================
-- AGGREGATE FUNCTIONS, GROUP BY AND HAVING
-- ============================================================

-- 152. AGGREGATE FUNCTIONS
SELECT COUNT(*) AS total,
       COUNT(dept_id) AS assigned,
       SUM(salary) AS total_salary,
       ROUND(AVG(salary),2) AS avg_salary,
       MIN(salary) AS min_salary,
       MAX(salary) AS max_salary
FROM employees;


-- 153. GROUP BY
SELECT dept_id,
       COUNT(*) AS employee_count,
       ROUND(AVG(salary),2) AS avg_salary
FROM employees
WHERE dept_id IS NOT NULL
GROUP BY dept_id;


-- 154. HAVING
SELECT dept_id,
       COUNT(*) AS employee_count
FROM employees
GROUP BY dept_id
HAVING COUNT(*)>=2;


-- ============================================================
-- JOINS
-- ============================================================

-- 155. INNER JOIN
SELECT e.emp_name,d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id=d.dept_id
ORDER BY e.emp_id;


-- 156. LEFT JOIN
SELECT e.emp_name,d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id=d.dept_id
ORDER BY e.emp_id;


-- 157. RIGHT JOIN
SELECT e.emp_name,d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id=d.dept_id
ORDER BY d.dept_id,e.emp_id;


-- 158. CROSS JOIN
SELECT COUNT(*) AS pairs
FROM employees
CROSS JOIN departments;


-- 159. FIND DEPARTMENTS WITHOUT EMPLOYEES
SELECT d.dept_name
FROM departments d
LEFT JOIN employees e
ON e.dept_id=d.dept_id
WHERE e.emp_id IS NULL;


-- ============================================================
-- SUBQUERIES
-- ============================================================

-- 160. ABOVE AVERAGE SALARY
SELECT emp_name,salary
FROM employees
WHERE salary>(
    SELECT AVG(salary)
    FROM employees
)
ORDER BY salary DESC;


-- 161. IN SUBQUERY
SELECT emp_name
FROM employees
WHERE dept_id IN(
    SELECT dept_id
    FROM departments
    WHERE dept_name='IT'
);


-- 162. EXISTS
SELECT d.dept_name
FROM departments d
WHERE EXISTS(
    SELECT 1
    FROM employees e
    WHERE e.dept_id=d.dept_id
);


-- ============================================================
-- UNION AND ADVANCED SELECT
-- ============================================================

-- 163. UNION
SELECT dept_id
FROM employees
WHERE dept_id IS NOT NULL

UNION

SELECT dept_id
FROM departments;


-- 164. UNION ALL
SELECT dept_id
FROM employees
WHERE dept_id IS NOT NULL

UNION ALL

SELECT dept_id
FROM departments;


-- 165. FULL OUTER JOIN EQUIVALENT
SELECT e.emp_name,d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id=d.dept_id

UNION ALL

SELECT e.emp_name,d.dept_name
FROM departments d
LEFT JOIN employees e
ON e.dept_id=d.dept_id
WHERE e.emp_id IS NULL;


-- 166. CTE
WITH avg_pay AS (
    SELECT AVG(salary) AS av
    FROM employees
)
SELECT e.emp_name
FROM employees e
CROSS JOIN avg_pay
WHERE e.salary>avg_pay.av;


-- 167. RANK WINDOW FUNCTION
SELECT emp_name,salary,
RANK() OVER(
    ORDER BY salary DESC
) AS salary_rank
FROM employees
ORDER BY salary_rank;


-- ============================================================
-- TCL: TRANSACTION CONTROL
-- ============================================================

-- 168. CREATE BANK ACCOUNTS TABLE
CREATE TABLE bank_accounts (
    account_id INT PRIMARY KEY,
    holder VARCHAR(40) NOT NULL,
    balance DECIMAL(10,2) NOT NULL
    CHECK(balance>=0)
) ENGINE=InnoDB;


-- 169. INSERT BANK ACCOUNT DATA
INSERT INTO bank_accounts VALUES
(1,'Asha',10000),
(2,'Ravi',5000);


-- 170. COMMIT BANK TRANSFER
START TRANSACTION;

UPDATE bank_accounts
SET balance=balance-2000
WHERE account_id=1;

UPDATE bank_accounts
SET balance=balance+2000
WHERE account_id=2;

SELECT * FROM bank_accounts;

COMMIT;


-- 171. ROLLBACK
START TRANSACTION;

UPDATE bank_accounts
SET balance=balance-1000
WHERE account_id=1;

ROLLBACK;

SELECT * FROM bank_accounts;


-- 172. SAVEPOINT
START TRANSACTION;

UPDATE bank_accounts
SET balance=balance+500
WHERE account_id=1;

SAVEPOINT after_deposit;

UPDATE bank_accounts
SET balance=balance-1000
WHERE account_id=2;

ROLLBACK TO SAVEPOINT after_deposit;

RELEASE SAVEPOINT after_deposit;

COMMIT;

SELECT * FROM bank_accounts;


-- 173. AUTOCOMMIT
SELECT @@autocommit;

SET autocommit=0;

UPDATE bank_accounts
SET balance=balance+100
WHERE account_id=1;

ROLLBACK;

SET autocommit=1;


-- 174. TRANSACTION ISOLATION
SELECT @@transaction_isolation;

SET TRANSACTION ISOLATION LEVEL READ COMMITTED;

START TRANSACTION;

SELECT * FROM bank_accounts
WHERE account_id=1
FOR UPDATE;

ROLLBACK;


-- ============================================================
-- CRUD WORKFLOW
-- ============================================================

-- 175. COMPLETE CREATE, READ, UPDATE AND DELETE
START TRANSACTION;

-- CREATE
INSERT INTO employees
(emp_id,emp_name,dept_id,salary,city)
VALUES
(110,'Priya',1,58000,'Bangalore');

-- READ
SELECT * FROM employees
WHERE emp_id=110;

-- UPDATE
UPDATE employees
SET salary=61000
WHERE emp_id=110;

SELECT emp_name,salary
FROM employees
WHERE emp_id=110;

-- DELETE
DELETE FROM employees
WHERE emp_id=110;

SELECT COUNT(*) AS found
FROM employees
WHERE emp_id=110;

COMMIT;


-- ============================================================
-- EXPLAIN QUERY
-- ============================================================

-- 176. EXPLAIN
EXPLAIN
SELECT emp_id,emp_name
FROM employees
WHERE emp_id=101;


-- ============================================================
-- PRACTICE EXERCISES: DDL AND DML
-- ============================================================

-- 177. CREATE PRODUCTS PRACTICE TABLE
CREATE TABLE products_practice (
    id INT PRIMARY KEY,
    name VARCHAR(60) NOT NULL,
    price DECIMAL(10,2) CHECK(price>=0),
    stock INT
);


-- 178. ADD CATEGORY COLUMN
ALTER TABLE products_practice
ADD category VARCHAR(30);


-- 179. RENAME CATEGORY COLUMN
ALTER TABLE products_practice
RENAME COLUMN category TO product_type;


-- 180. INSERT PRODUCTS
INSERT INTO products_practice
(id,name,price,stock,product_type)
VALUES
(1,'Laptop',50000,10,'Electronics'),
(2,'Mouse',500,50,'Accessories');


-- 181. UPDATE MOUSE PRICE
UPDATE products_practice
SET price=650
WHERE id=2;


-- 182. DELETE LAPTOP
DELETE FROM products_practice
WHERE id=1;


-- ============================================================
-- PRACTICE EXERCISES: SELECT
-- ============================================================

-- 183. BANGALORE EMPLOYEES WITH SALARY ABOVE 55000
SELECT emp_name
FROM employees
WHERE city='Bangalore'
AND salary>55000;


-- 184. SECOND HIGHEST DISTINCT SALARY
SELECT DISTINCT salary
FROM employees
ORDER BY salary DESC
LIMIT 1 OFFSET 1;


-- 185. EMPLOYEE COUNT PER DEPARTMENT
SELECT d.dept_name,
       COUNT(e.emp_id) AS total
FROM departments d
LEFT JOIN employees e
ON e.dept_id=d.dept_id
GROUP BY d.dept_id,d.dept_name
ORDER BY d.dept_id;


-- 186. EMPLOYEES ABOVE COMPANY AVERAGE
SELECT emp_name
FROM employees
WHERE salary>(
    SELECT AVG(salary)
    FROM employees
);


-- ============================================================
-- PRACTICE EXERCISES: TCL AND DCL
-- ============================================================

-- 187. CHANGE ASHA SALARY AND ROLLBACK
START TRANSACTION;

UPDATE employees
SET salary=90000
WHERE emp_id=101;

ROLLBACK;


-- 188. UPDATE RAVI BANK BALANCE WITH SAVEPOINT
START TRANSACTION;

UPDATE bank_accounts
SET balance=balance+1000
WHERE account_id=2;

SAVEPOINT credited;

UPDATE bank_accounts
SET balance=balance-200
WHERE account_id=1;

ROLLBACK TO SAVEPOINT credited;

COMMIT;


-- 189. CREATE READ-ONLY USER
CREATE USER 'practice_reader_demo'@'localhost'
IDENTIFIED BY 'YOUR_STRONG_PASSWORD';


-- 190. GRANT SELECT PERMISSION
GRANT SELECT
ON sql_training.employees
TO 'practice_reader_demo'@'localhost';


-- 191. SHOW USER PERMISSIONS
SHOW GRANTS FOR 'practice_reader_demo'@'localhost';


-- 192. REVOKE SELECT PERMISSION
REVOKE SELECT
ON sql_training.employees
FROM 'practice_reader_demo'@'localhost';


-- 193. DROP USER
DROP USER 'practice_reader_demo'@'localhost';


-- ============================================================
-- FINAL CLEANUP
-- ============================================================

-- 194. VERIFY PRACTICE TABLE
SHOW TABLES LIKE 'products_practice';


-- 195. DROP PRACTICE TABLE
DROP TABLE products_practice;


-- Enable safe update mode again
SET SQL_SAFE_UPDATES = 1;

-- ============================================================
-- END OF BOTH MYSQL HANDBOOKS
-- ============================================================
