# University Management System | MySQL Database Project

## 1. Project Overview

The **University Management System** is a relational database project developed using MySQL to manage and organize university academic data efficiently.

The system maintains structured information about departments, courses, instructors, students, and course enrollments. It demonstrates the practical implementation of relational database concepts and SQL queries for academic data management, reporting, and analysis.

## 2. Technology Stack

- **Database Management System:** MySQL
- **Query Language:** SQL
- **Domain:** Education / Academic Management

## 3. Database Schema

The database, `University_management_sys`, consists of five interconnected tables:

| Table | Description |
|---|---|
| Department | Stores department information. |
| Courses | Maintains course details, credits, and department associations. |
| Instructor | Stores instructor profiles and department assignments. |
| Student | Maintains student personal and academic enrollment details. |
| Enrollment | Records student registrations for different courses. |

### Entity Relationships

- One Department can offer multiple Courses.
- One Department can have multiple Instructors.
- One Student can enroll in multiple Courses.
- One Course can have multiple Students.
- The Enrollment table establishes the many-to-many relationship between Students and Courses.

## 4. Implementation & SQL Operations

The project covers the following SQL concepts and practical operations:

**Database Design & Data Management**
- Database and table creation using DDL commands.
- Defining Primary Keys and Foreign Key constraints.
- Inserting sample records into relational tables.
- Maintaining referential integrity.

**Data Retrieval & Filtering**
- Retrieving records using SELECT statements.
- Filtering data using WHERE, AND, OR, and IN.
- Sorting records using ORDER BY.
- Restricting results using LIMIT.

**Joins & Relational Queries**
- Implementing INNER JOIN across multiple tables.
- Retrieving student enrollment and course information.
- Combining instructor and department records.
- Analyzing relationships between different entities.

**Aggregate Functions & Grouping**
- Calculating student enrollment counts course-wise.
- Finding average course credits.
- Identifying maximum instructor salaries by department.
- Applying COUNT(), AVG(), and MAX().
- Using GROUP BY and HAVING for grouped analysis.
- Filtering courses with more than five enrolled students.

**Advanced SQL & Analytical Operations**
- Combining names using CONCAT().
- Performing advanced data retrieval using subqueries.
- Calculating cumulative enrollment using window functions.
- Implementing COUNT() OVER() for running totals.
- Applying CASE expressions for conditional categorization.
- Using date functions such as CURDATE() and TIMESTAMPDIFF().

## 5. Key Analytical Queries

The project includes practical analytical queries to generate insights such as:

- Course-wise student enrollment analysis.
- Identification of courses with higher student participation.
- Average credit analysis across courses.
- Department-wise maximum instructor salary.
- Running total of student enrollments.
- Student classification as Senior or Junior based on enrollment duration.

## 6. Learning Outcomes

Through this project, the following skills were developed:

- Relational database design and implementation.
- SQL-based data manipulation and retrieval.
- Working with primary and foreign key relationships.
- Multi-table joins and aggregate analysis.
- Advanced SQL querying and analytical functions.
- Conditional data transformation and date-based analysis.

## 7. Project Conclusion

The University Management System demonstrates the application of MySQL and relational database principles in an academic management scenario. It provides hands-on experience in designing interconnected database tables, executing complex SQL queries, and extracting meaningful insights from structured university data.

---

**Project:** University Management System  
**Database:** MySQL  
**Category:** SQL / Database Management  
**Status:** Completed