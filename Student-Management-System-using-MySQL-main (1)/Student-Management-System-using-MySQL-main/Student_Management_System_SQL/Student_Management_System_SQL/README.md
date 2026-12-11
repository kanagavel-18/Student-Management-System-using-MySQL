# Student Management System using MySQL

## Project overview
A beginner-friendly SQL database project for managing student profiles, departments, courses, enrollments, and marks.

## Requirements
- MySQL Server 8.0 or compatible
- MySQL Workbench (recommended)

## How to run
1. Open MySQL Workbench and connect to your MySQL server.
2. Open `student_management.sql`.
3. Execute the full script.
4. The script creates the `student_management` database, tables, sample records, and example queries.
5. Run `SELECT * FROM student_report;` to view the combined report.

## Database tables
- `departments`: department information.
- `students`: student personal and admission details.
- `courses`: available courses.
- `enrollments`: links students to courses.
- `marks`: internal and external assessment marks.

## SQL concepts demonstrated
CREATE DATABASE, CREATE TABLE, PRIMARY KEY, FOREIGN KEY, UNIQUE, CHECK, INSERT, SELECT, WHERE, UPDATE, DELETE (commented example), JOIN, GROUP BY, COUNT, AVG, CASE, and VIEW.

## Notes
- Sample records are fictional.
- Internal marks are out of 40 and external marks are out of 60.
- The UPDATE example changes the phone number for student ID 1.
- The DELETE example is commented out because related enrollments must be handled first.
- Grade boundaries are demonstration rules and can be changed to match your institution.

## Suggested GitHub repository description
A MySQL-based Student Management System demonstrating relational database design, CRUD operations, joins, aggregate queries, and student performance reports.
