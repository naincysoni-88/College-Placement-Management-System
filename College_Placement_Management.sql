CREATE DATABASE college_placement;
USE college_placement;
SHOW DATABASES;
USE college_placement;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    branch VARCHAR(30),
    cgpa DECIMAL(3,2),
    graduation_year INT
);
CREATE TABLE companies (
    company_id INT PRIMARY KEY,
    company_name VARCHAR(100),
    location VARCHAR(50)
);
CREATE TABLE jobs (
    job_id INT PRIMARY KEY,
    company_id INT,
    role VARCHAR(50),
    salary INT,
    FOREIGN KEY (company_id)
    REFERENCES companies(company_id)
);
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
DESC students;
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
INSERT INTO companies
(company_id, company_name, location)
VALUES
(101, 'TCS', 'Pune'),
(102, 'Infosys', 'Bangalore'),
(103, 'Accenture', 'Noida'),
(104, 'Wipro', 'Hyderabad'),
(105, 'Google', 'Bangalore');
INSERT INTO jobs
(job_id, company_id, role, salary)
VALUES
(201, 101, 'Software Engineer', 600000),
(202, 102, 'Data Analyst', 500000),
(203, 103, 'Developer', 700000),
(204, 104, 'System Engineer', 450000),
(205, 105, 'Software Developer', 1200000);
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
SELECT * FROM students;
SELECT * FROM companies;
SELECT * FROM jobs;
SELECT * FROM applications;
select name from students;
select name ,cgpa from students;
select *from students
where branch = "CSE";
select * from students
where cgpa>8;
select *from students
order by cgpa desc;
select *from students
order by cgpa desc
limit 3;
SELECT COUNT(*) AS total_students
FROM students;
SELECT branch, COUNT(*) AS total_students
FROM students
GROUP BY branch;
SELECT ROUND(AVG(cgpa), 2) AS average_cgpa
FROM students;
SELECT MAX(salary) AS highest_salary
FROM jobs;
SELECT status, COUNT(*) AS total_applications
FROM applications
GROUP BY status;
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
SELECT
    c.company_name,
    COUNT(a.application_id) AS total_applications,
    SUM(CASE
        WHEN a.status = 'Selected' THEN 1
        ELSE 0
    END) AS selected_students
FROM companies c
JOIN jobs j
ON c.company_id = j.company_id
JOIN applications a
ON j.job_id = a.job_id
GROUP BY c.company_name;
SELECT
    branch,
    COUNT(*) AS total_students
FROM students
GROUP BY branch;
SELECT
    name,
    cgpa,
    CASE
        WHEN cgpa >= 8.5 THEN 'Eligible'
        ELSE 'Not Eligible'
    END AS eligibility
FROM students;
select name,CGPA from students
where CGPA<(
select max(CGPA) from students

);
select name,CGPA from students
where CGPA>(
select avg(CGPA) from students

);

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
SELECT
    c.company_name,
    MAX(j.salary) AS highest_salary
FROM companies c
JOIN jobs j
    ON c.company_id = j.company_id
GROUP BY c.company_name;
SELECT 
    c.company_name,
    COUNT(a.application_id) AS total_applicants
FROM jobs j
JOIN companies c
    ON c.company_id = j.company_id
JOIN applications a
    ON a.job_id = j.job_id
GROUP BY c.company_name;

SELECT
    s.name,
    s.CGPA,
    a.status
FROM students s
LEFT JOIN applications a
    ON s.student_id = a.student_id;



    

