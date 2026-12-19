-- ============================================================
-- STUDENT MANAGEMENT SYSTEM
-- Consolidated Member 1 SQL script + handover for Member 2
-- Database: student_management_system
-- Tables created by Member 1: departments, teachers, students, courses
--
-- HOW TO USE:
-- 1. Open this file in MySQL Workbench.
-- 2. Connect to your MySQL Server.
-- 3. Execute the whole script (lightning icon).
-- 4. The INSERT IGNORE statements avoid duplicate-key errors if
--    the sample data already exists.
-- 5. Read the TEAMMATE HANDOVER section at the bottom before adding
--    anything. Do NOT create duplicate versions of these 4 tables.
--
-- IMPORTANT:
-- This script does not DROP or delete any existing tables/data.
-- ============================================================

CREATE DATABASE IF NOT EXISTS student_management_system;
USE student_management_system;

-- ------------------------------------------------------------
-- 1. TABLE STRUCTURES
-- ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS departments (
    department_id INT NOT NULL AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL,
    department_code VARCHAR(20) NOT NULL,
    office_location VARCHAR(100) DEFAULT NULL,
    PRIMARY KEY (department_id),
    UNIQUE KEY uq_departments_name (department_name),
    UNIQUE KEY uq_departments_code (department_code)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS teachers (
    teacher_id INT NOT NULL AUTO_INCREMENT,
    teacher_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(20) DEFAULT NULL,
    department_id INT NOT NULL,
    PRIMARY KEY (teacher_id),
    UNIQUE KEY uq_teachers_email (email),
    KEY idx_teachers_department (department_id),
    CONSTRAINT fk_teachers_department
        FOREIGN KEY (department_id)
        REFERENCES departments (department_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS students (
    student_id INT NOT NULL AUTO_INCREMENT,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(20) DEFAULT NULL,
    gender VARCHAR(10) DEFAULT NULL,
    date_of_birth DATE DEFAULT NULL,
    admission_date DATE NOT NULL,
    department_id INT NOT NULL,
    PRIMARY KEY (student_id),
    UNIQUE KEY uq_students_email (email),
    KEY idx_students_department (department_id),
    CONSTRAINT fk_students_department
        FOREIGN KEY (department_id)
        REFERENCES departments (department_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS courses (
    course_id INT NOT NULL AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(20) NOT NULL,
    credit_hours INT NOT NULL,
    department_id INT NOT NULL,
    teacher_id INT NOT NULL,
    PRIMARY KEY (course_id),
    UNIQUE KEY uq_courses_code (course_code),
    KEY idx_courses_department (department_id),
    KEY idx_courses_teacher (teacher_id),
    CONSTRAINT fk_courses_department
        FOREIGN KEY (department_id)
        REFERENCES departments (department_id),
    CONSTRAINT fk_courses_teacher
        FOREIGN KEY (teacher_id)
        REFERENCES teachers (teacher_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- 2. SAMPLE DATA
-- INSERT IGNORE prevents duplicate primary/unique key errors
-- when the same sample data is executed again.
-- ------------------------------------------------------------

INSERT IGNORE INTO departments
(department_id, department_name, department_code, office_location)
VALUES
(1, 'Computer Science and Technology', 'CST', 'Building A'),
(2, 'Software Engineering', 'SE', 'Building B'),
(3, 'Electrical Engineering', 'EE', 'Building C'),
(4, 'Business Administration', 'BA', 'Building D');

INSERT IGNORE INTO teachers
(teacher_id, teacher_name, email, phone, department_id)
VALUES
(1, 'Mr. Rahman', 'rahman@university.edu', '01710000001', 1),
(2, 'Ms. Fatima', 'fatima@university.edu', '01710000002', 2),
(3, 'Mr. Karim', 'karim@university.edu', '01710000003', 3),
(4, 'Ms. Ayesha', 'ayesha@university.edu', '01710000004', 4);

INSERT IGNORE INTO students
(student_id, student_name, email, phone, gender, date_of_birth,
 admission_date, department_id)
VALUES
(1, 'Asif Islam', 'asif@student.edu', '01819999999', 'Male',
 '2003-05-15', '2025-09-01', 1),
(2, 'Tanvir Hossain', 'tanvir@student.edu', '01810000002', 'Male',
 '2002-08-20', '2025-09-01', 1),
(3, 'Rahim Ahmed', 'rahim@student.edu', '01810000003', 'Male',
 '2003-02-10', '2025-09-01', 2),
(4, 'Nusrat Jahan', 'nusrat@student.edu', '01810000004', 'Female',
 '2004-01-25', '2025-09-01', 3),
(5, 'Sadia Akter', 'sadia@student.edu', '01810000005', 'Female',
 '2003-11-12', '2025-09-01', 4);

INSERT IGNORE INTO courses
(course_id, course_name, course_code, credit_hours, department_id, teacher_id)
VALUES
(1, 'Database Management System', 'CST301', 3, 1, 1),
(2, 'Java Programming', 'CST302', 3, 1, 1),
(3, 'Software Engineering', 'SE301', 3, 2, 2),
(4, 'Electrical Circuit', 'EE301', 3, 3, 3),
(5, 'Business Management', 'BA301', 3, 4, 4);

-- ------------------------------------------------------------
-- 3. CHECK TABLES AND RECORD COUNTS
-- Expected on a clean database:
-- departments = 4, teachers = 4, students = 5, courses = 5
-- ------------------------------------------------------------

SHOW TABLES;

SELECT 'departments' AS table_name, COUNT(*) AS total_records FROM departments
UNION ALL
SELECT 'teachers', COUNT(*) FROM teachers
UNION ALL
SELECT 'students', COUNT(*) FROM students
UNION ALL
SELECT 'courses', COUNT(*) FROM courses;

-- ------------------------------------------------------------
-- 4. PROJECT QUERIES TESTED BY MEMBER 1
-- ------------------------------------------------------------

-- Q1. Display students with their department names.
SELECT s.student_id, s.student_name, s.email, d.department_name
FROM students AS s
JOIN departments AS d ON s.department_id = d.department_id;

-- Q2. Display teachers with their department names.
SELECT t.teacher_id, t.teacher_name, t.email, d.department_name
FROM teachers AS t
JOIN departments AS d ON t.department_id = d.department_id;

-- Q3. Display courses with teacher and department names.
SELECT c.course_id, c.course_name, c.course_code, c.credit_hours,
       t.teacher_name, d.department_name
FROM courses AS c
JOIN teachers AS t ON c.teacher_id = t.teacher_id
JOIN departments AS d ON c.department_id = d.department_id;

-- Q4. Count students in each department (include departments with zero students).
SELECT d.department_name, COUNT(s.student_id) AS total_students
FROM departments AS d
LEFT JOIN students AS s ON d.department_id = s.department_id
GROUP BY d.department_id, d.department_name;

-- Q5. Count courses assigned to each teacher.
SELECT t.teacher_name, COUNT(c.course_id) AS total_courses
FROM teachers AS t
LEFT JOIN courses AS c ON t.teacher_id = c.teacher_id
GROUP BY t.teacher_id, t.teacher_name;

-- Q6. Search for a student by part of their name.
SELECT *
FROM students
WHERE student_name LIKE '%Asif%';

-- Q7. Sort students alphabetically.
SELECT student_id, student_name, email, department_id
FROM students
ORDER BY student_name ASC;

-- Q8. Show students in department 1 (CST).
SELECT student_name, email, department_id
FROM students
WHERE department_id = 1;

-- Q9. Check a student's record by email.
-- Change the email value when testing another student.
SELECT student_id, student_name, email
FROM students
WHERE email = 'asif@student.edu';

-- ------------------------------------------------------------
-- 5. TEAMMATE HANDOVER — MEMBER 2 CONTINUES FROM HERE
-- ------------------------------------------------------------
-- Member 1 has already created these 4 tables:
--   departments
--   teachers
--   students
--   courses
--
-- Existing relationships:
--   students.department_id  -> departments.department_id
--   teachers.department_id  -> departments.department_id
--   courses.department_id   -> departments.department_id
--   courses.teacher_id      -> teachers.teacher_id
--
-- Member 1 has also inserted sample data and tested the queries above.
--
-- MEMBER 2: DO NOT recreate these same 4 tables.
-- First inspect the existing database using:
--   USE student_management_system;
--   SHOW TABLES;
--   DESCRIBE students;
--   DESCRIBE teachers;
--   DESCRIBE departments;
--   DESCRIBE courses;
--
-- Then send Member 1 your own SQL file and explain:
--   1. Which additional features/tables you completed.
--   2. Which queries, constraints, or procedures you added.
--   3. Whether your SQL file assumes a different database/table structure.
--
-- Only after comparing both files should the team decide which NEW
-- tables/features to add. Do not run DROP DATABASE or DROP TABLE.
--
-- NOTE: The EER diagram is saved separately as:
--   Student_Management_System_ERD.png
-- Workbench model is saved separately as:
--   Student_Management_System.mwb
-- ============================================================
