
/*
====================================================
PROJECT: COLLEGE PLACEMENT MANAGEMENT SYSTEM
DATABASE: MySQL
PURPOSE: Manage student placement records,
         company details, job opportunities
         and placement applications.
====================================================
*/


-- ==================================================
-- 1. DATABASE CREATION
-- ==================================================

CREATE DATABASE college_placement;

USE college_placement;

-- Display all available databases
SHOW DATABASES;


-- ==================================================
-- 2. TABLE CREATION
-- ==================================================

-- Create Students Table

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    branch VARCHAR(30),
    cgpa DECIMAL(3,2),
    graduation_year INT
);


-- Create Companies Table

CREATE TABLE companies (
    company_id INT PRIMARY KEY,
    company_name VARCHAR(100),
    location VARCHAR(50)
);


-- Create Jobs Table

CREATE TABLE jobs (
    job_id INT PRIMARY KEY,
    company_id INT,
    role VARCHAR(50),
    salary INT,
    FOREIGN KEY (company_id)
    REFERENCES companies(company_id)
);


-- Create Applications Table

CREATE TABLE applications (
    application_id INT PRIMARY KEY,
    student_id INT,
    job_id INT,
    status VARCHAR(30),
    FOREIGN KEY (student_id)
    REFERENCES students(student_id),
    FOREIGN KEY (job_id)
    REFERENCES jobs(job_id)
);


-- ==================================================
-- 3. TABLE STRUCTURE VERIFICATION
-- ==================================================

-- Display structure of students table

DESC students;


-- ==================================================
-- 4. INSERT SAMPLE DATA
-- ==================================================

-- Insert student records

INSERT INTO students
(student_id, name, branch, cgpa, graduation_year)
VALUES
(1, 'Rahul', 'CSE', 8.50, 2027),
(2, 'Priya', 'ECE', 8.20, 2027),
(3, 'Aman', 'Civil', 7.80, 2027),
(4, 'Neha', 'CSE', 9.10, 2027),
(5, 'Riya', 'IT', 8.70, 2027),
(6, 'Arjun', 'Mechanical', 7.50, 2027),
(7, 'Sneha', 'CSE', 9.00, 2027),
(8, 'Karan', 'ECE', 7.90, 2027);


-- Insert company records

INSERT INTO companies
(company_id, company_name, location)
VALUES
(101, 'TCS', 'Pune'),
(102, 'Infosys', 'Bangalore'),
(103, 'Accenture', 'Noida'),
(104, 'Wipro', 'Hyderabad'),
(105, 'Google', 'Bangalore');


-- Insert job records

INSERT INTO jobs
(job_id, company_id, role, salary)
VALUES
(201, 101, 'Software Engineer', 600000),
(202, 102, 'Data Analyst', 500000),
(203, 103, 'Developer', 700000),
(204, 104, 'System Engineer', 450000),
(205, 105, 'Software Developer', 1200000);


-- Insert application records

INSERT INTO applications
(application_id, student_id, job_id, status)
VALUES
(1, 1, 201, 'Selected'),
(2, 2, 202, 'Applied'),
(3, 3, 203, 'Rejected'),
(4, 4, 201, 'Selected'),
(5, 5, 204, 'Applied'),
(6, 6, 205, 'Rejected'),
(7, 7, 203, 'Selected'),
(8, 8, 202, 'Applied');


-- ==================================================
-- 5. BASIC DATA RETRIEVAL
-- ==================================================

-- Display all students

SELECT * FROM students;


-- Display all companies

SELECT * FROM companies;


-- Display all jobs

SELECT * FROM jobs;


-- Display all applications

SELECT * FROM applications;


-- Display student names

SELECT name FROM students;


-- Display student names and CGPA

SELECT name, cgpa
FROM students;


-- Find students belonging to CSE branch

SELECT *
FROM students
WHERE branch = 'CSE';


-- Find students having CGPA greater than 8

SELECT *
FROM students
WHERE cgpa > 8;


-- Display students in descending order of CGPA

SELECT *
FROM students
ORDER BY cgpa DESC;


-- Display top 3 students based on CGPA

SELECT *
FROM students
ORDER BY cgpa DESC
LIMIT 3;


-- ==================================================
-- 6. AGGREGATE FUNCTIONS
-- ==================================================

-- Count total number of students

SELECT COUNT(*) AS total_students
FROM students;


-- Calculate average CGPA

SELECT ROUND(AVG(cgpa), 2) AS average_cgpa
FROM students;


-- Find highest salary offered

SELECT MAX(salary) AS highest_salary
FROM jobs;


-- Count applications according to their status

SELECT status, COUNT(*) AS total_applications
FROM applications
GROUP BY status;


-- ==================================================
-- 7. GROUP BY AND AGGREGATE ANALYSIS
-- ==================================================

-- Count students in each branch

SELECT branch, COUNT(*) AS total_students
FROM students
GROUP BY branch;


-- Display branch-wise student count

SELECT
    branch,
    COUNT(*) AS total_students
FROM students
GROUP BY branch;


-- ==================================================
-- 8. JOINS
-- ==================================================

-- Display student name, company, job role and application status

SELECT
    s.name,
    c.company_name,
    j.role,
    a.status
FROM students s
JOIN applications a
    ON s.student_id = a.student_id
JOIN jobs j
    ON a.job_id = j.job_id
JOIN companies c
    ON j.company_id = c.company_id;


-- ==================================================
-- 9. COMPANY-WISE PLACEMENT ANALYSIS
-- ==================================================

-- Count total applications and selected students
-- for each company

SELECT
    c.company_name,
    COUNT(a.application_id) AS total_applications,
    SUM(
        CASE
            WHEN a.status = 'Selected' THEN 1
            ELSE 0
        END
    ) AS selected_students
FROM companies c
JOIN jobs j
    ON c.company_id = j.company_id
JOIN applications a
    ON j.job_id = a.job_id
GROUP BY c.company_name;


-- ==================================================
-- 10. CASE WHEN STATEMENT
-- ==================================================

-- Classify students based on CGPA eligibility
-- CGPA >= 8.5 : Eligible
-- CGPA < 8.5  : Not Eligible

SELECT
    name,
    cgpa,
    CASE
        WHEN cgpa >= 8.5 THEN 'Eligible'
        ELSE 'Not Eligible'
    END AS eligibility
FROM students;


-- ==================================================
-- 11. SUBQUERIES
-- ==================================================

-- Find students having CGPA below the highest CGPA

SELECT name, cgpa
FROM students
WHERE cgpa < (
    SELECT MAX(cgpa)
    FROM students
);


-- Find students having CGPA above average CGPA

SELECT name, cgpa
FROM students
WHERE cgpa > (
    SELECT AVG(cgpa)
    FROM students
);


-- ==================================================
-- 12. IMPORTANT PLACEMENT REPORTS
-- ==================================================

-- Report 1: Display selected students with company details

SELECT
    s.name,
    c.company_name,
    j.role,
    a.status
FROM students s
JOIN applications a
    ON s.student_id = a.student_id
JOIN jobs j
    ON a.job_id = j.job_id
JOIN companies c
    ON j.company_id = c.company_id
WHERE a.status = 'Selected';


-- Report 2: Count selected students company-wise

SELECT
    c.company_name,
    COUNT(s.student_id) AS selected_students
FROM students s
JOIN applications a
    ON s.student_id = a.student_id
JOIN jobs j
    ON a.job_id = j.job_id
JOIN companies c
    ON j.company_id = c.company_id
WHERE a.status = 'Selected'
GROUP BY c.company_name;


-- Report 3: Find highest salary offered by each company

SELECT
    c.company_name,
    MAX(j.salary) AS highest_salary
FROM companies c
JOIN jobs j
    ON c.company_id = j.company_id
GROUP BY c.company_name;


-- Report 4: Count total applicants for each company

SELECT
    c.company_name,
    COUNT(a.application_id) AS total_applicants
FROM jobs j
JOIN companies c
    ON c.company_id = j.company_id
JOIN applications a
    ON a.job_id = j.job_id
GROUP BY c.company_name;


-- Report 5: Display every student's placement status
-- LEFT JOIN also includes students without applications

SELECT
    s.name,
    s.cgpa,
    a.status
FROM students s
LEFT JOIN applications a
    ON s.student_id = a.student_id;


-- ==================================================
-- END OF PROJECT
-- COLLEGE PLACEMENT MANAGEMENT SYSTEM
-- ==================================================
