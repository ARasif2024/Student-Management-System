# Student Management System

## 1. Project Overview

The **Student Management System** is a relational database project developed using MySQL. The main purpose of this project is to design and implement a database that manages student academic information and related university activities.

The system stores and organizes information about students, departments, teachers, courses, classrooms, enrollments, examination results, and attendance records.

This project demonstrates practical knowledge of relational database design, SQL queries, Primary Keys, Foreign Keys, constraints, and data integrity.

## 2. Project Information

| Item | Details |
|---|---|
| Project Name | Student Management System |
| Course | Database Fundamentals |
| School | CIE |
| Major | CST |
| Database Management System | MySQL |
| Database Name | student_management_system |
| Development Tool | MySQL Workbench |
| Total Tables | 8 |
| Total Sample Records | 41 |

## 3. Team Members

| No. | Name | Student ID |
|---|---|---|
| 1 | RAHMAN ASIFUR | 202453080137 |
| 2 | KONA KANIJ FATAMA | 202453080148 |

## 4. Project Objectives

The main objectives of this project are:

1. To design and implement a relational database for student management.
2. To store and manage student information efficiently.
3. To organize departments, teachers, and courses.
4. To manage student course enrollment.
5. To maintain examination results and attendance records.
6. To establish relationships between database tables using Primary Keys and Foreign Keys.
7. To maintain data accuracy and referential integrity.
8. To practice SQL database creation, data insertion, retrieval, and management.

## 5. Database Structure

The database contains 8 tables with 41 sample records.

| Table Name | Records | Description |
|---|---:|---|
| departments | 4 | Stores department information |
| students | 5 | Stores student information |
| teachers | 4 | Stores teacher information |
| courses | 5 | Stores course information |
| classrooms | 5 | Stores classroom information |
| enrollments | 6 | Stores student course enrollment information |
| results | 6 | Stores examination results |
| attendance | 6 | Stores student attendance information |
| **Total** | **41** | **8 Tables** |

## 6. Table Descriptions

### 6.1 Departments
Stores department details, including department name, department code, and office location.

### 6.2 Students
Stores student information and connects students to their respective departments.

### 6.3 Teachers
Stores teacher information and department assignments.

### 6.4 Courses
Stores course details and connects courses with departments and teachers.

### 6.5 Classrooms
Stores classroom information used for academic activities.

### 6.6 Enrollments
Stores enrollment records and connects students with the courses they take.

### 6.7 Results
Stores examination results associated with student course enrollment records.

### 6.8 Attendance
Stores attendance records associated with enrollment records.

## 7. Database Relationships

The database uses Primary Keys and Foreign Keys to establish relationships between tables.

The main relationships are:

1. Students → Departments
2. Teachers → Departments
3. Courses → Departments
4. Courses → Teachers
5. Enrollments → Students
6. Enrollments → Courses
7. Results → Enrollments
8. Attendance → Enrollments

These relationships help maintain data consistency and referential integrity.

## 8. Entity Relationship Diagram (ERD)

The Entity Relationship Diagram (ERD) represents the database structure, including all eight tables and their relationships.

The diagram was designed using MySQL Workbench.

Project ERD file:

`Student_Management_System_ERD.png`

## 9. Technologies Used

- **MySQL:** Relational Database Management System.
- **MySQL Workbench:** Database development, SQL execution, and EER diagram design.
- **SQL:** Database creation, table creation, data insertion, and queries.
- **GitHub:** Project source code and file management.

## 10. Database Features

The project includes:

- Database creation and management.
- Table creation with appropriate data types.
- Primary Key constraints.
- Foreign Key constraints.
- Unique constraints.
- Auto-increment identifiers.
- Relationships between related tables.
- Sample data insertion.
- Data retrieval and verification.

## 11. Project Files

The repository contains the following project files:

- `Student_Management_System_Member1_Complete.sql` — Member 1 SQL script.
- `Student_Management_System.mwb` — MySQL Workbench model.
- `Student_Management_System_ERD.png` — Exported Entity Relationship Diagram.

## 12. Testing and Verification

The database was tested using MySQL Workbench.

The verification process included:

1. Checking database and table creation.
2. Verifying sample records.
3. Checking Primary Key and Foreign Key constraints.
4. Verifying relationships between related tables.
5. Checking enrollment, results, and attendance records.
6. Confirming the database structure through the EER diagram.

## 13. Conclusion

The Student Management System project demonstrates the practical implementation of a relational database using MySQL.

Through this project, the team gained experience in database design, SQL programming, table relationships, data integrity, and database management.

The completed database provides an organized structure for managing student-related academic information and demonstrates the fundamental concepts of relational database systems.

---

**Course:** Database Fundamentals  
**Project:** Student Management System  
**School:** CIE  
**Major:** CST
