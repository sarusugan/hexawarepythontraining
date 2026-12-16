CREATE DATABASE IF NOT EXISTS EmployeeDB;

-- Disable safe update mode
SET SQL_SAFE_UPDATES = 0;

-- It creates and selects EmployeeDB automatically.
USE EmployeeDB;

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


-- listing all tables..

show tables;
-- or
SELECT
    TABLE_SCHEMA AS database_name,
    TABLE_NAME AS table_name
FROM information_schema.TABLES
WHERE TABLE_SCHEMA IN ('EmployeeDB', 'sql_training')
AND TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_SCHEMA, TABLE_NAME;

-- overall tables
SELECT
    TABLE_SCHEMA AS database_name,
    TABLE_NAME AS table_name
FROM information_schema.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_SCHEMA, TABLE_NAME;
USE EmployeeDB;

-- ============================================================
-- PDF 1: MYSQL CRUD & SQL COMPLETE HANDBOOK
-- DATABASE: EmployeeDB
-- ============================================================


-- 1. CONNECT TO MYSQL
-- Run in terminal, not inside SQL editor:
-- mysql -u root -p

SELECT VERSION(), CURRENT_USER();


-- 2. VERIFY THE SELECTED DATABASE
SHOW DATABASES;
SELECT DATABASE();
SHOW TABLES;


-- 3. CREATE DEPARTMENT TABLE
CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB;


-- 4. CREATE EMPLOYEE TABLE
CREATE TABLE Employee (
    eid INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    age INT NOT NULL CHECK (age BETWEEN 18 AND 65),
    salary DECIMAL(10,2) NOT NULL CHECK (salary >= 0),
    designation VARCHAR(50) NOT NULL,
    dept_id INT,
    manager_id INT,
    joining_date DATE NOT NULL,
    email VARCHAR(100) UNIQUE,
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id),
    FOREIGN KEY (manager_id) REFERENCES Employee(eid)
) ENGINE=InnoDB;


-- 5. VIEW TABLE STRUCTURE
DESC Employee;
SHOW CREATE TABLE Employee;


-- 6. INSERT DEPARTMENT RECORDS
INSERT INTO Department VALUES
(10,'Engineering'),
(20,'Quality Assurance'),
(30,'Operations'),
(40,'Finance');


-- 7. INSERT MANAGER RECORDS
INSERT INTO Employee
(eid,name,age,salary,designation,dept_id,manager_id,joining_date,email)
VALUES
(1,'Kiran',30,60000,'Manager',10,NULL,'2021-01-10','kiran@example.com'),
(2,'Arjun',35,75000,'Manager',30,NULL,'2020-03-15','arjun@example.com');


-- 8. INSERT EMPLOYEE RECORDS
INSERT INTO Employee
(eid,name,age,salary,designation,dept_id,manager_id,joining_date,email)
VALUES
(3,'Rahul',25,35000,'Developer',10,1,'2023-06-01','rahul@example.com'),
(4,'Priya',28,45000,'Tester',20,1,'2022-08-12','priya@example.com'),
(5,'Sneha',24,30000,'Developer',10,1,'2024-01-08',NULL),
(6,'Meera',29,50000,'Analyst',NULL,2,'2022-11-05','meera@example.com');


-- ============================================================
-- CRUD: CREATE / INSERT
-- ============================================================

-- 9. INSERT ONE EMPLOYEE
START TRANSACTION;

INSERT INTO Employee
(name,age,salary,designation,dept_id,joining_date)
VALUES
('Anita',26,38000,'Tester',20,'2025-01-10');

SELECT LAST_INSERT_ID();

ROLLBACK;


-- 10. INSERT MULTIPLE EMPLOYEES
START TRANSACTION;

INSERT INTO Employee
(name,age,salary,designation,joining_date)
VALUES
('Varun',25,32000,'Developer','2025-02-01'),
('Neha',27,42000,'Tester','2025-02-02');

SELECT ROW_COUNT();

ROLLBACK;


-- 11. INSERT USING SELECT
CREATE TEMPORARY TABLE ManagerNames (
    name VARCHAR(100)
);

INSERT INTO ManagerNames(name)
SELECT name
FROM Employee
WHERE designation='Manager';

SELECT * FROM ManagerNames;

DROP TEMPORARY TABLE ManagerNames;


-- ============================================================
-- CRUD: READ / SELECT
-- ============================================================

-- 12. SELECT ALL RECORDS
SELECT * FROM Employee ORDER BY eid;


-- 13. SELECT SPECIFIC COLUMNS
SELECT name,salary FROM Employee;


-- 14. SELECT USING PRIMARY KEY
SELECT * FROM Employee WHERE eid=3;


-- 15. SELECT USING NAME
SELECT * FROM Employee WHERE name='Priya';


-- 16. COLUMN ALIAS AND CALCULATION
SELECT name AS employee_name,
       salary*12 AS annual_salary
FROM Employee
WHERE eid=3;


-- ============================================================
-- WHERE CONDITIONS AND OPERATORS
-- ============================================================

-- 17. GREATER THAN
SELECT name FROM Employee
WHERE salary>=45000;


-- 18. AND OPERATOR
SELECT name FROM Employee
WHERE age>25 AND salary>40000;


-- 19. OR OPERATOR WITH PARENTHESES
SELECT name FROM Employee
WHERE (designation='Manager' OR designation='Developer')
AND salary>=35000;


-- 20. NOT OPERATOR
SELECT name FROM Employee
WHERE NOT designation='Manager';


-- 21. BETWEEN OPERATOR
SELECT name,salary FROM Employee
WHERE salary BETWEEN 30000 AND 50000;


-- 22. IN OPERATOR
SELECT name,designation FROM Employee
WHERE designation IN ('Manager','Tester');


-- 23. LIKE OPERATOR
SELECT name FROM Employee WHERE name LIKE 'S%';
SELECT name FROM Employee WHERE name LIKE '%a';
SELECT name FROM Employee WHERE name LIKE '%ra%';
SELECT name FROM Employee WHERE name LIKE '_a%';


-- 24. DATE FILTERING
SELECT name,joining_date FROM Employee
WHERE joining_date>='2022-01-01'
AND joining_date<'2023-01-01';


-- ============================================================
-- NULL AND SQL FUNCTIONS
-- ============================================================

-- 25. IS NULL
SELECT name FROM Employee
WHERE email IS NULL;


-- 26. IS NOT NULL
SELECT name FROM Employee
WHERE dept_id IS NOT NULL;


-- 27. COALESCE
SELECT name,
COALESCE(email,'Not provided') AS contact
FROM Employee;


-- 28. STRING FUNCTIONS
SELECT UPPER(name),
       LOWER(name),
       CHAR_LENGTH(name),
       CONCAT(name,' - ',designation)
FROM Employee;


-- 29. NUMERIC AND DATE FUNCTIONS
SELECT ROUND(salary*1.075,2) AS proposed_salary,
       YEAR(joining_date) AS joined_year
FROM Employee;

SELECT CURRENT_DATE();


-- ============================================================
-- ORDER BY, LIMIT, OFFSET AND DISTINCT
-- ============================================================

-- 30. SORT ASCENDING
SELECT * FROM Employee
ORDER BY salary ASC;


-- 31. SORT DESCENDING
SELECT * FROM Employee
ORDER BY salary DESC;


-- 32. MULTIPLE COLUMN SORTING
SELECT name,designation,salary
FROM Employee
ORDER BY designation ASC,salary DESC,eid ASC;


-- 33. TOP THREE SALARIES
SELECT name,salary
FROM Employee
ORDER BY salary DESC,eid ASC
LIMIT 3;


-- 34. PAGINATION
SELECT eid,name
FROM Employee
ORDER BY eid
LIMIT 2 OFFSET 2;


-- 35. DISTINCT VALUES
SELECT DISTINCT designation
FROM Employee
ORDER BY designation;


-- ============================================================
-- CRUD: UPDATE
-- ============================================================

-- 36. UPDATE ONE EMPLOYEE
START TRANSACTION;

UPDATE Employee
SET salary=50000
WHERE eid=3;

SELECT * FROM Employee WHERE eid=3;

ROLLBACK;


-- 37. UPDATE MULTIPLE COLUMNS
START TRANSACTION;

UPDATE Employee
SET age=29,
    salary=55000,
    designation='Senior Tester'
WHERE eid=4;

SELECT * FROM Employee WHERE eid=4;

ROLLBACK;


-- 38. UPDATE MULTIPLE EMPLOYEES
START TRANSACTION;

UPDATE Employee
SET salary=salary+5000
WHERE designation='Developer';

SELECT name,salary
FROM Employee
WHERE designation='Developer';

ROLLBACK;


-- ============================================================
-- CRUD: DELETE
-- ============================================================

-- 39. DELETE ONE EMPLOYEE
START TRANSACTION;

SELECT * FROM Employee WHERE eid=5;

DELETE FROM Employee
WHERE eid=5;

SELECT COUNT(*) FROM Employee;

ROLLBACK;


-- 40. DELETE MULTIPLE EMPLOYEES
START TRANSACTION;

DELETE FROM Employee
WHERE eid IN (3,5);

ROLLBACK;


-- 41. DELETE PRACTICE TABLE
CREATE TABLE Employee_DeleteLab (
    eid INT PRIMARY KEY
);

INSERT INTO Employee_DeleteLab
SELECT eid FROM Employee;

START TRANSACTION;

DELETE FROM Employee_DeleteLab;

SELECT COUNT(*) FROM Employee_DeleteLab;

ROLLBACK;

DROP TABLE Employee_DeleteLab;


-- ============================================================
-- DDL: ALTER, RENAME, TRUNCATE AND DROP
-- ============================================================

-- 42. CREATE PRACTICE TABLE
CREATE TABLE Employee_Lab (
    eid INT PRIMARY KEY,
    name VARCHAR(100)
);


-- 43. ADD COLUMN
ALTER TABLE Employee_Lab
ADD email VARCHAR(100);


-- 44. MODIFY COLUMN
ALTER TABLE Employee_Lab
MODIFY name VARCHAR(150);


-- 45. RENAME COLUMN
ALTER TABLE Employee_Lab
RENAME COLUMN name TO emp_name;


-- 46. DROP COLUMN
ALTER TABLE Employee_Lab
DROP COLUMN email;


-- 47. RENAME TABLE
RENAME TABLE Employee_Lab TO EmployeeDetails_Lab;


-- 48. TRUNCATE TABLE
TRUNCATE TABLE EmployeeDetails_Lab;


-- 49. DROP TABLE
DROP TABLE EmployeeDetails_Lab;


-- ============================================================
-- AGGREGATE FUNCTIONS
-- ============================================================

-- 50. COUNT, SUM, AVG, MIN AND MAX
SELECT COUNT(*) AS total,
       COUNT(email) AS email_count,
       SUM(salary) AS total_salary,
       AVG(salary) AS average_salary,
       MIN(salary) AS minimum_salary,
       MAX(salary) AS maximum_salary
FROM Employee;


-- 51. GROUP BY
SELECT designation,
       COUNT(*) AS total,
       SUM(salary) AS total_salary
FROM Employee
GROUP BY designation;


-- 52. HAVING
SELECT designation,COUNT(*) AS total
FROM Employee
GROUP BY designation
HAVING COUNT(*)>=2;


-- ============================================================
-- JOINS
-- ============================================================

-- 53. INNER JOIN
SELECT e.name,d.dept_name
FROM Employee e
INNER JOIN Department d
ON e.dept_id=d.dept_id;


-- 54. LEFT JOIN
SELECT e.name,d.dept_name
FROM Employee e
LEFT JOIN Department d
ON e.dept_id=d.dept_id;


-- 55. RIGHT JOIN
SELECT e.name,d.dept_name
FROM Employee e
RIGHT JOIN Department d
ON e.dept_id=d.dept_id;


-- 56. SELF JOIN
SELECT e.name AS employee,
       m.name AS manager
FROM Employee e
LEFT JOIN Employee m
ON e.manager_id=m.eid;


-- 57. CROSS JOIN
SELECT COUNT(*) AS combinations
FROM Employee
CROSS JOIN Department;


-- 58. FULL OUTER JOIN EQUIVALENT
SELECT e.name,d.dept_name
FROM Employee e
LEFT JOIN Department d
ON e.dept_id=d.dept_id

UNION ALL

SELECT e.name,d.dept_name
FROM Employee e
RIGHT JOIN Department d
ON e.dept_id=d.dept_id
WHERE e.eid IS NULL;


-- ============================================================
-- SUBQUERIES
-- ============================================================

-- 59. ABOVE AVERAGE SALARY
SELECT name,salary
FROM Employee
WHERE salary>(
    SELECT AVG(salary)
    FROM Employee
);


-- 60. SECOND HIGHEST SALARY
SELECT MAX(salary) AS second_highest
FROM Employee
WHERE salary<(
    SELECT MAX(salary)
    FROM Employee
);


-- 61. IN SUBQUERY
SELECT name
FROM Employee
WHERE dept_id IN(
    SELECT dept_id
    FROM Department
    WHERE dept_name='Engineering'
);


-- 62. EXISTS
SELECT dept_name
FROM Department d
WHERE EXISTS(
    SELECT 1
    FROM Employee e
    WHERE e.dept_id=d.dept_id
);


-- 63. NOT EXISTS
SELECT dept_name
FROM Department d
WHERE NOT EXISTS(
    SELECT 1
    FROM Employee e
    WHERE e.dept_id=d.dept_id
);


-- ============================================================
-- UNION AND CASE
-- ============================================================

-- 64. UNION
SELECT eid,name FROM Employee
WHERE designation='Manager'

UNION

SELECT eid,name FROM Employee
WHERE salary>=60000;


-- 65. UNION ALL
SELECT eid,name FROM Employee
WHERE designation='Manager'

UNION ALL

SELECT eid,name FROM Employee
WHERE salary>=60000;


-- 66. CASE STATEMENT
SELECT name,salary,
CASE
    WHEN salary>=60000 THEN 'High'
    WHEN salary>=40000 THEN 'Medium'
    ELSE 'Low'
END AS salary_category
FROM Employee;


-- ============================================================
-- TCL: TRANSACTION CONTROL LANGUAGE
-- ============================================================

-- 67. START TRANSACTION AND ROLLBACK
START TRANSACTION;

UPDATE Employee
SET salary=salary+1000
WHERE eid=3;

ROLLBACK;


-- 68. SAVEPOINT
START TRANSACTION;

UPDATE Employee SET salary=36000 WHERE eid=3;

SAVEPOINT first_change;

UPDATE Employee SET salary=46000 WHERE eid=4;

ROLLBACK TO SAVEPOINT first_change;

SELECT eid,salary
FROM Employee
WHERE eid IN (3,4);

ROLLBACK;


-- 69. COMMIT
START TRANSACTION;

UPDATE Employee
SET salary=salary+1000
WHERE eid=3;

COMMIT;


-- ============================================================
-- INDEXES
-- ============================================================

-- 70. SHOW INDEX
SHOW INDEX FROM Employee;


-- 71. CREATE INDEX
CREATE INDEX idx_employee_salary
ON Employee(salary);


-- 72. EXPLAIN QUERY
EXPLAIN
SELECT name,salary
FROM Employee
WHERE salary>=50000;


-- 73. COMPOSITE INDEX
CREATE INDEX idx_employee_role_salary
ON Employee(designation,salary);


-- 74. DROP INDEX
DROP INDEX idx_employee_salary ON Employee;

DROP INDEX idx_employee_role_salary ON Employee;


-- ============================================================
-- VIEWS AND CTE
-- ============================================================

-- 75. CREATE VIEW
CREATE OR REPLACE VIEW EmployeeSummary AS
SELECT e.eid,e.name,e.salary,d.dept_name
FROM Employee e
LEFT JOIN Department d
ON e.dept_id=d.dept_id;


-- 76. READ VIEW
SELECT * FROM EmployeeSummary;


-- 77. FILTER VIEW
SELECT name,salary
FROM EmployeeSummary
WHERE salary>=60000;


-- 78. COMMON TABLE EXPRESSION
WITH HighSalary AS (
    SELECT name,salary
    FROM Employee
    WHERE salary>=50000
)
SELECT *
FROM HighSalary
ORDER BY salary DESC;


-- 79. DROP VIEW
DROP VIEW EmployeeSummary;


-- ============================================================
-- WINDOW FUNCTIONS
-- ============================================================

-- 80. ROW_NUMBER AND DENSE_RANK
SELECT name,salary,
ROW_NUMBER() OVER(
    ORDER BY salary DESC,eid
) AS row_num,
DENSE_RANK() OVER(
    ORDER BY salary DESC
) AS salary_rank
FROM Employee;


-- 81. PARTITION BY
SELECT name,designation,salary,
AVG(salary) OVER(
    PARTITION BY designation
) AS role_avg
FROM Employee;


-- 82. HIGHEST PAID EMPLOYEE PER DESIGNATION
WITH ranked AS (
    SELECT name,designation,salary,
    ROW_NUMBER() OVER(
        PARTITION BY designation
        ORDER BY salary DESC,eid
    ) AS rn
    FROM Employee
)
SELECT name,designation,salary
FROM ranked
WHERE rn=1;


-- ============================================================
-- STORED PROCEDURES
-- Run DELIMITER commands in MySQL Workbench or mysql client.
-- ============================================================

-- 83. BASIC STORED PROCEDURE
DELIMITER //

CREATE PROCEDURE GetAllEmployees()
BEGIN
    SELECT eid,name,salary
    FROM Employee
    ORDER BY eid;
END //

DELIMITER ;

CALL GetAllEmployees();


-- 84. STORED PROCEDURE WITH INPUT
DELIMITER //

CREATE PROCEDURE GetEmployeeById(IN p_eid INT)
BEGIN
    SELECT *
    FROM Employee
    WHERE eid=p_eid;
END //

DELIMITER ;

CALL GetEmployeeById(3);


-- 85. STORED PROCEDURE WITH OUTPUT
DELIMITER //

CREATE PROCEDURE GetEmployeeCount(OUT p_count INT)
BEGIN
    SELECT COUNT(*) INTO p_count
    FROM Employee;
END //

DELIMITER ;

CALL GetEmployeeCount(@total);
SELECT @total;


-- ============================================================
-- TRIGGERS
-- ============================================================

-- 86. CREATE SALARY AUDIT TABLE
CREATE TABLE SalaryAudit (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    eid INT NOT NULL,
    old_salary DECIMAL(10,2),
    new_salary DECIMAL(10,2),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- 87. CREATE AFTER UPDATE TRIGGER
DELIMITER //

CREATE TRIGGER trg_salary_audit
AFTER UPDATE ON Employee
FOR EACH ROW
BEGIN
    IF OLD.salary <> NEW.salary THEN
        INSERT INTO SalaryAudit
        (eid,old_salary,new_salary)
        VALUES
        (OLD.eid,OLD.salary,NEW.salary);
    END IF;
END //

DELIMITER ;


-- 88. DROP TRIGGER AND AUDIT TABLE
DROP TRIGGER trg_salary_audit;
DROP TABLE SalaryAudit;


-- ============================================================
-- DCL: USER PERMISSIONS
-- ============================================================

-- 89. CREATE USER
CREATE USER 'employee_app'@'localhost'
IDENTIFIED BY 'YOUR_STRONG_PASSWORD';


-- 90. GRANT PERMISSIONS
GRANT SELECT,INSERT,UPDATE,DELETE
ON EmployeeDB.Employee
TO 'employee_app'@'localhost';


-- 91. SHOW GRANTS
SHOW GRANTS FOR 'employee_app'@'localhost';


-- 92. REVOKE PERMISSION
REVOKE DELETE
ON EmployeeDB.Employee
FROM 'employee_app'@'localhost';


-- 93. DROP USER
DROP USER 'employee_app'@'localhost';

-- Enable safe update mode again
SET SQL_SAFE_UPDATES = 1;
-- ============================================================
-- DATABASE BACKUP AND RESTORE
-- Run these commands in the operating system terminal.
-- ============================================================

-- 94. EXPORT DATABASE
-- mysqldump -u root -p EmployeeDB > EmployeeDB.sql

-- 95. CREATE RESTORE DATABASE
-- mysql -u root -p -e "CREATE DATABASE EmployeeRestore"

-- 96. IMPORT DATABASE
-- mysql -u root -p EmployeeRestore < EmployeeDB.sql


-- ============================================================
