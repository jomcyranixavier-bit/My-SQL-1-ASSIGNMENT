-- DDL Commands 
 -- 1 Table Creation
 
CREATE DATABASE Employee;
USE Employee;
CREATE TABLE Departments (department_id INT PRIMARY KEY, 
department_name VARCHAR (100) );

CREATE TABLE Location (location_id INT PRIMARY KEY, 
location VARCHAR(30));

CREATE TABLE Employees(employee_id INT PRIMARY KEY, employee_name VARCHAR(50), 
gender VARCHAR (1), age INT, hire_date DATE, designation VARCHAR(100),
department_id INT, location_id INT, salary DECIMAL(10,2));


-- 2 Table Alteration (ALTER)

ALTER TABLE Employees
ADD email varchar(100);

ALTER TABLE Employees
MODIFY designation varchar(150);

ALTER TABLE Employees
DROP age;

ALTER TABLE Employees
CHANGE COLUMN hire_date date_of_joining DATE;

-- 3 Table Renaming (RENAME)

RENAME TABLE Departments TO Departments_Info; 
RENAME TABLE Location to Locations;

-- 4.   Table Truncation (TRUNCATE)

TRUNCATE TABLE Employees;

-- 5.   Database & Table Dropping (DROP):

DROP TABLE Employees;
DROP DATABASE Employee;

-- Constraints 
-- 1.   Database Recreation:

DROP DATABASE IF EXISTS Employee;

CREATE DATABASE Employee;
USE Employee;

-- 2. Departments Table:

CREATE TABLE Departments (department_id INT PRIMARY KEY, 
department_name VARCHAR (100) NOT NULL UNIQUE);


-- 3. Location Table:

CREATE TABLE Location (location_id INT AUTO_INCREMENT PRIMARY KEY, 
location VARCHAR(30) NOT NULL UNIQUE);

-- 4. Employees Table: 

CREATE TABLE Employees(employee_id INT PRIMARY KEY, employee_name VARCHAR(50) NOT NULL, 
gender ENUM ('M','F'), age INT CHECK (age >= 18), hire_date DATE DEFAULT (CURRENT_DATE) , designation VARCHAR(100),
department_id INT, location_id INT, salary DECIMAL(10,2),

FOREIGN KEY (department_id)
REFERENCES Departments(department_id),
FOREIGN KEY (location_id)
REFERENCES Location(location_id));




 









