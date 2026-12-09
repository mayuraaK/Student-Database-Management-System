
-- PROJECT: Student Database Management System
-- DATABASE SETUP

-- 1. Create database
CREATE DATABASE IF NOT EXISTS StudentDB;

-- 2. Select database
USE StudentDB;

-- 3. Create Departments table
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL
);

-- 4. Create Students table
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(60) NOT NULL,
    department_id INT,
    marks DECIMAL(5,2),
    FOREIGN KEY (department_id)
    REFERENCES Departments(department_id)
);

-- 5. Insert department records
INSERT INTO Departments VALUES
(1, 'ECE'),
(2, 'CSE'),
(3, 'IT');

-- 6. Insert five student records
INSERT INTO Students VALUES
(101, 'Anu', 1, 86),
(102, 'Bala', 2, 91),
(103, 'Charan', 1, 74),
(104, 'Divya', 3, 88),
(105, 'Esha', 2, 79);

-- 7. Display the records
SELECT * FROM Departments;
SELECT * FROM Students;
