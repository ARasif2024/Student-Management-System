# Student Management System

## Project Overview

The Student Management System is a database project developed using MySQL. It is designed to manage student information, departments, teachers, courses, classrooms, course enrollments, academic results, and attendance records.

The project demonstrates relational database design, table creation, primary keys, foreign keys, constraints, SQL queries, and relationships between tables.

## Technologies Used

- MySQL Community Server 8.4.13
- MySQL Workbench 26.10
- SQL
- MySQL InnoDB Storage Engine

## Database Information

**Database Name:** `student_management_system`

**Total Tables:** 8

**Total Sample Records:** 41

## Database Tables

| Table | Records | Description |
|---|---:|---|
| departments | 4 | Department information |
| students | 5 | Student information |
| teachers | 4 | Teacher information |
| courses | 5 | Course information |
| classrooms | 5 | Classroom information |
| enrollments | 6 | Student course enrollments |
| results | 6 | Academic results |
| attendance | 6 | Student attendance records |

## Main Features

- Store and manage student information.
- Organize students by department.
- Maintain teacher information.
- Manage courses and course assignments.
- Store classroom information.
- Record student course enrollments.
- Maintain academic assessment results.
- Track student attendance.
- Use primary keys and foreign keys to maintain relational integrity.
- Retrieve related information using SQL JOIN queries.

## Database Relationships

- Students are connected to departments through `department_id`.
- Teachers are connected to departments through `department_id`.
- Courses are connected to departments and teachers.
- Enrollments connect students with courses.
- Results are connected to enrollments.
- Attendance records are connected to enrollments.
- Classrooms are maintained as a separate table.

## Project Team

**Member 1:** RAHMAN ASIFUR

**Member 2:** Team Member

## How to Import the Database

1. Install MySQL Server and MySQL Workbench.
2. Open MySQL Workbench and connect to your MySQL server.
3. Open the provided final SQL backup file.
4. Import the SQL file into a fresh database environment.
5. Execute the script to create the database tables and insert sample records.
6. Verify the tables and records after execution.

**Important:** The SQL backup contains `DROP TABLE` statements. Import it only into a fresh or disposable database, not an existing database containing important data.

## Project Files

- `Student_Management_System_Final_Corrected.sql` — Final SQL database backup.
- `Student_Management_System.mwb` — Database model (update this model to reflect all eight tables before final submission).
- `Student_Management_System_ERD.png` — Entity Relationship Diagram (update to reflect all eight tables before final submission).

## Conclusion

This project demonstrates the practical application of relational database management concepts through a Student Management System. It provides a foundation for managing academic information and can be extended with additional features such as timetable management, course scheduling, and advanced reporting.
