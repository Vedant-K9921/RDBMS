use college;
CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    Salary INT
);

INSERT INTO Employees
VALUES (4, 'Vedant', 35000);

INSERT INTO Employees (EmpID, EmpName)
VALUES (5, 'Sanket');

INSERT INTO Employees (EmpID, EmpName, Salary)
VALUES
    (6, 'Riya', 32000),
    (7, 'Amit', 45000),
    (8, 'Neha', 28000);
    
INSERT INTO Employees (EmpID, EmpName, Salary)
VALUES (9, 'Kiran', NULL);

CREATE INDEX idx_employee_name
ON Employees (EmpName);
SHOW INDEXES FROM Employees;


UPDATE Employees
SET Salary = 50000
WHERE EmpID = 2;

UPDATE Employees
SET Salary = 55000,
    EmpName = 'Swara K'
WHERE EmpID = 2;

UPDATE Employees
SET Salary = Salary + 5000
WHERE Salary < 35000;

DELETE FROM Employees
WHERE EmpID = 3;

-- DELETE FROM Employees;

-- ------------------------------------------------------------------------------------
create database e1;
use e1;

CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50) NOT NULL,
    City VARCHAR(50),
    Salary INT
);
alter table employees add constraint check(Salary>1000);
DESC Employees;
show create table employees;

INSERT INTO Employees (EmpID, EmpName, City, Salary) VALUES
(1, 'Ankush', 'Pune', 30000),
(2, 'Swara', 'Mumbai', 45000),
(3, 'Parth', 'Pune', 25000),
(4, 'Vedant', 'Mumbai', 45000),
(5, 'Sanket', 'Nagpur', 35000);


SELECT * FROM Employees;

SELECT EmpName, Salary
FROM Employees;

SELECT DISTINCT City
FROM Employees;

SELECT DISTINCT City, Salary
FROM Employees;

SELECT *
FROM Employees
WHERE Salary > 30000;

SELECT *
FROM Employees
WHERE City = 'Pune'
  AND Salary > 20000;
  
SELECT *
FROM Employees
WHERE City = 'Pune'
   OR City = 'Mumbai';

SELECT *
FROM Employees
WHERE City IN ('Pune', 'Mumbai');

SELECT *
FROM Employees
WHERE City NOT IN ('Pune', 'Mumbai');

SELECT *
FROM Employees
-- WHERE Salary BETWEEN 30000 AND 45000;
WHERE Salary >= 30000
  AND Salary <= 45000;
  
SELECT *
FROM Employees
ORDER BY Salary ASC;
SELECT *
FROM Employees
ORDER BY Salary DESC;

SELECT *
FROM Employees
ORDER BY City ASC, Salary DESC;

SELECT *
FROM Employees
ORDER BY Salary DESC
LIMIT 3;

SELECT *
FROM Employees
ORDER BY EmpID
LIMIT 2 OFFSET 1;

-- ------------------------------
-- Names beginning with S
SELECT *
FROM Employees
WHERE EmpName LIKE 'S%';

-- Names containing 'an'
SELECT *
FROM Employees
WHERE EmpName LIKE '%an%';

-- Names whose second character is 'a'
SELECT *
FROM Employees
WHERE EmpName LIKE '_a%';
-- ----------------------------
SELECT *
FROM Employees
WHERE City IS NULL;

SELECT *
FROM Employees
WHERE City IS NOT NULL;
-- ----------------------------------------------------------------------------------
SELECT UPPER(EmpName) AS uppercase_name
FROM Employees;
alter table employees add column Lastname varchar(10);
update employees set Lastname="Kamble" where EmpID>0;

SELECT LOWER(EmpName) AS lowercase_name
FROM Employees;
SELECT CONCAT(EmpName, ' ', LastName) AS full_name
FROM Employees;

SELECT EmpName,
       SUBSTR(EmpName, 1, 3) AS first_three
FROM Employees;

SELECT EmpName,
       INSTR(EmpName, 'a') AS position
FROM Employees;

SELECT NOW() AS current_datetime,
       CURDATE() AS current_date;
       
-- -------------------------------------------
SELECT EmpName,
       Salary,
       Salary / 30 AS daily_salary
FROM Employees;
-- ----------------------------------------------------------------------------------------
alter table employees add column Salary int;

SELECT COUNT(*), SUM(Salary), AVG(Salary),
       MAX(Salary), MIN(Salary)
FROM Employees;

SELECT e1.EmpID, COUNT(*) 
FROM employees e1
GROUP BY e1.EmpID;

SELECT e1.EmpID, AVG(Salary) AS avg_salary
FROM Employees e1
WHERE e1.Salary >= 2000
GROUP BY e1.EmpID
HAVING AVG(Salary) > 4000
ORDER BY avg_salary DESC;
