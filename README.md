# Student Management System

## Database Fundamentals & Systems — Course Project

### Project Information

- **Project Name:** Student Management System
- **Student Name:** RAHMAN ASIFUR
- **Student ID:** 202453080137
- **School:** CIE
- **Major:** Computer Science and Technology (CST)
- **University:** Nanjing University of Information Science & Technology
- **Course:** Database Fundamentals & Systems
- **Tutor:** Ling Tan (谈玲)

## 1. Project Overview

The Student Management System is a relational database project developed using MySQL. Its purpose is to organize and manage student, teacher, department, and course information efficiently.

The database demonstrates fundamental database concepts, including table creation, primary keys, foreign keys, unique constraints, data insertion, data retrieval, and SQL joins.

## 2. Database Structure

The database name is `student_management_system`.

It contains four main tables:

| Table | Description |
|---|---|
| departments | Stores department information |
| students | Stores student details |
| teachers | Stores teacher information |
| courses | Stores course information |

## 3. Relationships

- One department can have multiple students.
- One department can have multiple teachers.
- One department can offer multiple courses.
- One teacher can teach multiple courses.

Foreign keys maintain referential integrity between the tables.

## 4. Technologies Used

- MySQL Community Server
- MySQL Workbench
- SQL
- GitHub

## 5. Project Files

- `Student_Management_System_Member1_Complete.sql` — Complete SQL database script.
- `Student_Management_System.mwb` — MySQL Workbench model.
- `Student_Management_System_ERD.png` — Entity Relationship Diagram.

## 6. How to Run the Project

1. Install MySQL Server and MySQL Workbench.
2. Open the SQL script in MySQL Workbench.
3. Execute the script to create the database, tables, and sample records.
4. Select the `student_management_system` schema.
5. Run the verification and demonstration queries included in the script.

## 7. SQL Features Demonstrated

- CREATE DATABASE and CREATE TABLE
- PRIMARY KEY and FOREIGN KEY
- UNIQUE constraints
- INSERT and SELECT
- UPDATE and DELETE
- INNER JOIN and LEFT JOIN
- COUNT and GROUP BY
- WHERE, LIKE, and ORDER BY
- Data integrity verification

## 8. Expected Sample Data

| Table | Expected Records |
|---|---:|
| Departments | 4 |
| Students | 5 |
| Teachers | 4 |
| Courses | 5 |
| **Total** | **18** |

## 9. Project Purpose

This project demonstrates the practical application of relational database design and SQL operations in a university student management environment.

---

**Academic Project — Database Fundamentals & Systems**
