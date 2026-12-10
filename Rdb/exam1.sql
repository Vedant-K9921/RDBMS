CREATE DATABASE CompanyDB;
USE CompanyDB;

CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    Salary INT,
    JoinDate DATE
);

DESC Employees;
show create table Employees;

SELECT * FROM Employees;

ALTER TABLE Employees
ADD Email VARCHAR(100);

ALTER TABLE Employees
ADD Phone VARCHAR(15),
ADD Age INT;

ALTER TABLE Employees
MODIFY EmpName VARCHAR(100);

ALTER TABLE Employees
RENAME COLUMN EmpName TO EmployeeName;

ALTER TABLE Employees
RENAME TO EmployeeDetails;

RENAME TABLE EmployeeDetails TO Employees;

ALTER TABLE Employees
DROP COLUMN Email;

ALTER TABLE Employees
ADD PRIMARY KEY (EmpID);

CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50)
);

ALTER TABLE Employees
ADD DeptID INT;

ALTER TABLE Employees
ADD CONSTRAINT fk_employee_department
FOREIGN KEY (DeptID)
REFERENCES Departments(DeptID);

ALTER TABLE Employees
ADD CONSTRAINT chk_salary
CHECK (Salary > 0);

ALTER TABLE Employees
ADD CONSTRAINT chk_age
CHECK (Age >= 18);

ALTER TABLE Employees
ADD CONSTRAINT uq_email UNIQUE (Email);

ALTER TABLE Employees
DROP CHECK chk_age;

ALTER TABLE Employees
DROP FOREIGN KEY fk_employee_department;

ALTER TABLE Employees
DROP PRIMARY KEY;

DELETE FROM Employees
WHERE EmpID = 5;
TRUNCATE TABLE Employees;
-- DROP TABLE Employees;

