-- PART 1: DDL COMMANDS
-- QUESTION 1: TABLE CREATION (CREATE)
-- Creating employee database and three tables

CREATE DATABASE employee;

USE employee;

CREATE TABLE Departments (
    department_id INT,
    department_name VARCHAR(100)
);

DESC Departments;

CREATE TABLE Location (
    location_id INT,
    location VARCHAR(30)
);

DESC Location;

CREATE TABLE Employees (
    employee_id INT,
    employee_name VARCHAR(50),
    gender ENUM('M','F'),
    age INT,
    hire_date DATE,
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2)
);

DESC Employees;

SHOW TABLES;

-- QUESTION 2: TABLE ALTERATION (ALTER)
-- Adding email column
-- Modifying designation column size
-- Dropping age column
-- Renaming hire_date column

ALTER TABLE Employees
ADD email VARCHAR(100);

DESC Employees;

ALTER TABLE Employees
MODIFY designation VARCHAR(150);

ALTER TABLE Employees
DROP COLUMN age;

ALTER TABLE Employees
RENAME COLUMN hire_date TO date_of_joining;

-- QUESTION 3: TABLE RENAMING (RENAME)
-- Renaming Departments and Location tables

RENAME TABLE Departments TO Departments_Info;

RENAME TABLE Location TO Locations;

SHOW TABLES;

-- QUESTION 4: TABLE TRUNCATION (TRUNCATE)
-- Removing all records from Employees table

TRUNCATE TABLE Employees;

SELECT * FROM Employees;

-- QUESTION 5: DATABASE AND TABLE DROPPING
-- Dropping Employees table and employee database

DROP TABLE Employees;

DROP DATABASE employee;

-- PART 2: CONSTRAINTS
-- QUESTION 1: DATABASE RECREATION
-- Recreating employee database

CREATE DATABASE employee;

USE employee;

-- QUESTION 2: DEPARTMENTS TABLE
-- PRIMARY KEY: Unique department ID
-- NOT NULL: Department name is mandatory
-- UNIQUE: Prevents duplicate department names

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);
-- QUESTION 3: LOCATION TABLE
-- AUTO_INCREMENT: Automatically generates IDs
-- PRIMARY KEY: Unique location ID
-- NOT NULL: Location cannot be empty
-- UNIQUE: Prevents duplicate locations

CREATE TABLE Location (
    location_id INT AUTO_INCREMENT PRIMARY KEY,
    location VARCHAR(30) NOT NULL UNIQUE
);
-- QUESTION 4: EMPLOYEES TABLE
-- PRIMARY KEY: Unique employee ID
-- NOT NULL: Employee name is mandatory
-- ENUM: Allows only M or F
-- CHECK: Employee age must be 18 or above
-- DEFAULT: Automatically assigns current date
-- FOREIGN KEY: Connects Departments and Location

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL,
    gender ENUM('M','F'),
    age INT CHECK (age >= 18),
    hire_date DATE DEFAULT (CURRENT_DATE),
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2),
    FOREIGN KEY (department_id)
        REFERENCES Departments(department_id),
    FOREIGN KEY (location_id)
        REFERENCES Location(location_id)
);
SHOW TABLES;

DESC Employees;

SHOW CREATE TABLE Employees;

-- TESTING AND VERIFICATION
-- Inserting sample department and location data
-- Inserting valid employee records
-- Testing age CHECK constraint with invalid data
-- Verifying final employee records

-- 1. Insert sample departments
INSERT INTO Departments
(department_id, department_name)
VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Finance');

-- Verify department records
SELECT * FROM Departments;


-- 2. Insert sample locations
INSERT INTO Location (location)
VALUES
('Kollam'),
('Kochi');

-- Verify location records
SELECT * FROM Location;


-- 3. Insert a valid employee record
-- Testing PRIMARY KEY, NOT NULL, ENUM and DEFAULT

INSERT INTO Employees
(employee_id, employee_name, gender, age,
 department_id, location_id, designation, salary)
VALUES
(101, 'Anu', 'F', 23, 1, 1, 'Developer', 30000);


-- 4. Insert another valid employee record
-- Testing FOREIGN KEY relationships

INSERT INTO Employees
(employee_id, employee_name, gender, age,
 department_id, location_id, designation, salary)
VALUES
(103, 'Rahul', 'M', 25, 2, 2, 'Analyst', 35000);


-- 5. Test CHECK constraint
-- Age below 18 should be rejected

INSERT INTO Employees
(employee_id, employee_name, gender, age)
VALUES
(102, 'Test', 'M', 16);

-- 6. Test UNIQUE constraint
-- Duplicate department name should be rejected

INSERT INTO Departments
(department_id, department_name)
VALUES
(4, 'HR');

-- 7. Test NOT NULL constraint
-- Missing employee name should be rejected

INSERT INTO Employees
(employee_id, gender, age)
VALUES
(104, 'M', 25);

-- 8. Display final employee records
SELECT * FROM Employees;

-- 9. Display final department records
SELECT * FROM Departments;

-- 10. Display final location records
SELECT * FROM Location;







