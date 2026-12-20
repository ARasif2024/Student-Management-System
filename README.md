# Student Management System

## Project Overview
The Student Management System is a MySQL-based database project designed to manage student information, departments, teachers, courses, enrollments, classrooms, examination results, and attendance records.

## Project Information
- **Project Name:** Student Management System
- **Course:** Database Fundamentals
- **School:** CIE
- **Major:** CST
- **Student Name:** RAHMAN ASIFUR
- **Student ID:** 202453080137
- **Database:** MySQL
- **Database Name:** `student_management_system`

## Database Structure

The database contains 8 tables and 41 sample records.

| Table | Description |
|---|---|
| departments | Stores department information |
| students | Stores student information |
| teachers | Stores teacher information |
| courses | Stores course information |
| classrooms | Stores classroom information |
| enrollments | Records student course enrollments |
| results | Stores student examination results |
| attendance | Records student attendance |

## Relationships

The database uses Primary Keys and Foreign Keys to maintain referential integrity.

- Students → Departments
- Teachers → Departments
- Courses → Departments
- Courses → Teachers
- Enrollments → Students
- Enrollments → Courses
- Results → Enrollments
- Attendance → Enrollments

## Project Files

- `Student_Management_System_Member1_Complete.sql` – SQL database script
- `Student_Management_System.mwb` – MySQL Workbench model
- `Student_Management_System_ERD.png` – Entity Relationship Diagram

## Technologies Used
- MySQL
- MySQL Workbench
- SQL

## Project Objectives
1. Design a relational database for student management.
2. Store and organize student and academic information.
3. Establish relationships using Primary Keys and Foreign Keys.
4. Maintain data integrity.
5. Practice SQL database creation, insertion, and querying.

## Conclusion
This project demonstrates the design and implementation of a relational Student Management System using MySQL. It provides practical experience in database design, table relationships, constraints, and SQL operations.
