-- Student Management System
-- Database: MySQL 8.0
-- Run this file in MySQL Workbench.

DROP DATABASE IF EXISTS student_management;
CREATE DATABASE student_management;
USE student_management;

-- 1. Departments
CREATE TABLE departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

-- 2. Students
CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50),
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15),
    date_of_birth DATE,
    gender VARCHAR(10),
    department_id INT,
    admission_date DATE NOT NULL,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- 3. Courses
CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(20) NOT NULL UNIQUE,
    credits INT NOT NULL
);

-- 4. Enrollments
CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    academic_year VARCHAR(9) NOT NULL,
    UNIQUE (student_id, course_id, academic_year),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- 5. Marks
CREATE TABLE marks (
    mark_id INT PRIMARY KEY AUTO_INCREMENT,
    enrollment_id INT NOT NULL UNIQUE,
    internal_mark DECIMAL(5,2) NOT NULL,
    external_mark DECIMAL(5,2) NOT NULL,
    FOREIGN KEY (enrollment_id) REFERENCES enrollments(enrollment_id),
    CHECK (internal_mark BETWEEN 0 AND 40),
    CHECK (external_mark BETWEEN 0 AND 60)
);

-- Sample departments
INSERT INTO departments (department_name) VALUES
('Information Technology'),
('Computer Science'),
('Electronics and Communication'),
('Mechanical Engineering');

-- Sample students
INSERT INTO students
(first_name, last_name, email, phone, date_of_birth, gender, department_id, admission_date)
VALUES
('Arun', 'Kumar', 'arun@example.com', '9876543210', '2005-04-12', 'Male', 1, '2023-06-15'),
('Priya', 'S', 'priya@example.com', '9876543211', '2005-08-20', 'Female', 1, '2023-06-15'),
('Kavin', 'Raj', 'kavin@example.com', '9876543212', '2004-12-02', 'Male', 2, '2023-06-16'),
('Meena', 'Devi', 'meena@example.com', '9876543213', '2005-02-10', 'Female', 3, '2023-06-17');

-- Sample courses
INSERT INTO courses (course_name, course_code, credits) VALUES
('Database Management Systems', 'IT301', 4),
('Java Programming', 'IT302', 3),
('Data Structures', 'CS301', 4),
('Computer Networks', 'IT303', 3);

-- Sample enrollments
INSERT INTO enrollments (student_id, course_id, enrollment_date, academic_year) VALUES
(1, 1, '2026-06-10', '2026-2027'),
(1, 2, '2026-06-10', '2026-2027'),
(2, 1, '2026-06-10', '2026-2027'),
(2, 2, '2026-06-10', '2026-2027'),
(3, 3, '2026-06-11', '2026-2027'),
(4, 4, '2026-06-11', '2026-2027');

-- Sample marks (internal out of 40, external out of 60)
INSERT INTO marks (enrollment_id, internal_mark, external_mark) VALUES
(1, 35, 52),
(2, 32, 48),
(3, 38, 55),
(4, 30, 50),
(5, 28, 45),
(6, 36, 51);

-- BASIC SQL OPERATIONS

-- A. Display all students
SELECT * FROM students;

-- B. Display student names with their department
SELECT s.student_id, s.first_name, s.last_name, d.department_name
FROM students s
LEFT JOIN departments d ON s.department_id = d.department_id;

-- C. Search a student by ID (change 1 to the required ID)
SELECT * FROM students WHERE student_id = 1;

-- D. Update a student's phone number
UPDATE students
SET phone = '9000011111'
WHERE student_id = 1;

-- E. Delete a student (example only; run only if intended)
-- DELETE FROM students WHERE student_id = 4;
-- Note: related enrollment records must be deleted first.

-- F. List all courses
SELECT * FROM courses;

-- G. Show students enrolled in each course
SELECT s.student_id, s.first_name, c.course_name, e.academic_year
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id
ORDER BY s.student_id;

-- H. Calculate total marks and grade
SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', COALESCE(s.last_name, '')) AS student_name,
    c.course_name,
    (m.internal_mark + m.external_mark) AS total_mark,
    CASE
        WHEN (m.internal_mark + m.external_mark) >= 90 THEN 'A+'
        WHEN (m.internal_mark + m.external_mark) >= 80 THEN 'A'
        WHEN (m.internal_mark + m.external_mark) >= 70 THEN 'B'
        WHEN (m.internal_mark + m.external_mark) >= 60 THEN 'C'
        WHEN (m.internal_mark + m.external_mark) >= 50 THEN 'D'
        ELSE 'F'
    END AS grade
FROM marks m
JOIN enrollments e ON m.enrollment_id = e.enrollment_id
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id;

-- I. Department-wise student count
SELECT d.department_name, COUNT(s.student_id) AS total_students
FROM departments d
LEFT JOIN students s ON d.department_id = s.department_id
GROUP BY d.department_id, d.department_name;

-- J. Find students scoring at least 80 in any course
SELECT DISTINCT s.student_id, s.first_name, s.last_name
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN marks m ON e.enrollment_id = m.enrollment_id
WHERE m.internal_mark + m.external_mark >= 80;

-- K. Average marks for each course
SELECT c.course_name, ROUND(AVG(m.internal_mark + m.external_mark), 2) AS average_mark
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
JOIN marks m ON e.enrollment_id = m.enrollment_id
GROUP BY c.course_id, c.course_name;

-- L. Student report view
CREATE VIEW student_report AS
SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', COALESCE(s.last_name, '')) AS student_name,
    s.email,
    d.department_name,
    c.course_name,
    m.internal_mark,
    m.external_mark,
    (m.internal_mark + m.external_mark) AS total_mark
FROM students s
LEFT JOIN departments d ON s.department_id = d.department_id
LEFT JOIN enrollments e ON s.student_id = e.student_id
LEFT JOIN courses c ON e.course_id = c.course_id
LEFT JOIN marks m ON e.enrollment_id = m.enrollment_id;

-- Display the report
SELECT * FROM student_report;
