CREATE DATABASE sql_exam;
USE sql_exam;

CREATE TABLE department(
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);
CREATE TABLE student(
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    dob DATE,
    gender VARCHAR(50) CHECK (gender IN('Male','Female')),
    email VARCHAR(50),
    phone_number INT,
    address VARCHAR(50),
    admission_date DATE,
    department_id INT,
    Foreign Key (department_id) REFERENCES department(department_id)
);

CREATE TABLE faculty(
    faculty_id INT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(50),
    phone_number INT,
    department_id INT,
    Foreign Key (department_id) REFERENCES department(department_id)
);

CREATE TABLE courses(
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    faculty_id INT,
    Foreign Key (faculty_id) REFERENCES faculty(faculty_id)
);

CREATE TABLE enrollement(
    enrollment_id INT PRIMARY KEY,
    enrollment_date DATE,
    student_id INT,
    course_id INT,
    Foreign Key (student_id) REFERENCES student(student_id),
    Foreign Key (course_id) REFERENCES courses(course_id)
);

CREATE TABLE attendance(
    attendance_id INT PRIMARY KEY,
    attendance_date DATE,
    attendance_status VARCHAR(50) CHECK(attendance_status IN('Present','Absent','Late')),
    student_id INT,
    course_id INT,
    Foreign Key (student_id) REFERENCES student(student_id),
    Foreign Key (course_id) REFERENCES courses(course_id)
);

CREATE TABLE grade(
    grade_id INT PRIMARY KEY,
    marks_obtained INT,
    grade VARCHAR(50),
    student_id INT,
    course_id INT,
    Foreign Key (student_id) REFERENCES student(student_id),
    Foreign Key (course_id) REFERENCES courses(course_id)
)

USE sql_exam;


INSERT INTO department VALUES
(1, 'Computer Engineering'),
(2, 'Information Technology'),
(3, 'Mechanical Engineering'),
(4, 'Civil Engineering'),
(5, 'Electrical Engineering'),
(6, 'Electronics Engineering'),
(7, 'Chemical Engineering'),
(8, 'Data Science'),
(9, 'Artificial Intelligence'),
(10, 'Cyber Security');

SELECT * FROM department;


INSERT INTO student VALUES
(101, 'Rahul Sharma', '2005-01-15', 'Male', 'rahul@gmail.com', 987654321, 'Surat', '2023-07-10', 1),
(102, 'Priya Patel', '2004-05-20', 'Female', 'priya@gmail.com', 987654322, 'Ahmedabad', '2023-07-12', 2),
(103, 'Amit Shah', '2005-03-12', 'Male', 'amit@gmail.com', 987654323, 'Vadodara', '2023-07-15', 3),
(104, 'Neha Desai', '2004-08-25', 'Female', 'neha@gmail.com', 987654324, 'Rajkot', '2023-07-18', 4),
(105, 'Karan Mehta', '2005-11-10', 'Male', 'karan@gmail.com', 987654325, 'Surat', '2023-07-20', 5),
(106, 'Riya Joshi', '2004-02-14', 'Female', 'riya@gmail.com', 987654326, 'Mumbai', '2023-07-22', 6),
(107, 'Jay Patel', '2005-06-18', 'Male', 'jay@gmail.com', 987654327, 'Bharuch', '2023-07-25', 7),
(108, 'Anjali Shah', '2004-09-05', 'Female', 'anjali@gmail.com', 987654328, 'Surat', '2023-07-28', 8),
(109, 'Meet Shah', '2005-04-22', 'Male', 'meet@gmail.com', 987654329, 'Navsari', '2023-07-30', 9),
(110, 'Pooja Modi', '2004-12-30', 'Female', 'pooja@gmail.com', 987654330, 'Anand', '2023-08-01', 10);

SELECT * FROM student;



INSERT INTO faculty VALUES
(201, 'Rajesh Kumar', 'rajesh@gmail.com', 987650001, 1),
(202, 'Sneha Patel', 'sneha@gmail.com', 987650002, 2),
(203, 'Amit Shah', 'amitshah@gmail.com', 987650003, 3),
(204, 'Neha Desai', 'nehad@gmail.com', 987650004, 4),
(205, 'Kiran Mehta', 'kiran@gmail.com', 987650005, 5),
(206, 'Riya Joshi', 'riya.j@gmail.com', 987650006, 6),
(207, 'Jay Patel', 'jayp@gmail.com', 987650007, 7),
(208, 'Anjali Shah', 'anjali.s@gmail.com', 987650008, 8),
(209, 'Meet Modi', 'meet@gmail.com', 987650009, 9),
(210, 'Pooja Shah', 'pooja.s@gmail.com', 987650010, 10);

SELECT * FROM faculty;


INSERT INTO courses VALUES
(301, 'Database Management', 201),
(302, 'Web Development', 202),
(303, 'Engineering Mechanics', 203),
(304, 'Structural Engineering', 204),
(305, 'Electrical Circuits', 205),
(306, 'Digital Electronics', 206),
(307, 'Chemical Processes', 207),
(308, 'Data Analytics', 208),
(309, 'Machine Learning', 209),
(310, 'Network Security', 210);

SELECT * FROM courses;



INSERT INTO enrollement VALUES
(401, '2026-01-05', 101, 301),
(402, '2026-01-06', 102, 302),
(403, '2026-01-07', 103, 303),
(404, '2026-01-08', 104, 304),
(405, '2026-01-09', 105, 305),
(406, '2026-01-10', 106, 306),
(407, '2026-01-11', 107, 307),
(408, '2026-01-12', 108, 308),
(409, '2026-01-13', 109, 309),
(410, '2026-01-14', 110, 310);

SELECT * FROM enrollement;



INSERT INTO attendance VALUES
(501, '2026-01-15', 'Present', 101, 301),
(502, '2026-01-15', 'Absent', 102, 302),
(503, '2026-01-15', 'Present', 103, 303),
(504, '2026-01-15', 'Late', 104, 304),
(505, '2026-01-15', 'Present', 105, 305),
(506, '2026-01-15', 'Absent', 106, 306),
(507, '2026-01-15', 'Late', 107, 307),
(508, '2026-01-15', 'Present', 108, 308),
(509, '2026-01-15', 'Present', 109, 309),
(510, '2026-01-15', 'Absent', 110, 310);

SELECT * FROM attendance;



INSERT INTO grade VALUES
(601, 85, 'A', 101, 301),
(602, 72, 'B', 102, 302),
(603, 91, 'A+', 103, 303),
(604, 65, 'C', 104, 304),
(605, 78, 'B+', 105, 305),
(606, 88, 'A', 106, 306),
(607, 55, 'D', 107, 307),
(608, 95, 'A+', 108, 308),
(609, 69, 'C+', 109, 309),
(610, 82, 'A', 110, 310);
SELECT * FROM grade;

SELECT * FROM student;
/*1.2*/
UPDATE student
SET address='Pal'
WHERE student_id = 102;
/*1.3*/
DELETE FROM attendance
WHERE student_id = 110;
DELETE FROM grade
WHERE student_id = 110;
DELETE FROM enrollement
WHERE student_id = 110;
DELETE FROM student
WHERE student_id = 110;
SELECT * FROM student;

/*2.1*/

SELECT * FROM courses;

SELECT * FROM courses
WHERE course_name = 'Database Management';

/*2.2*/
SELECT * FROM grade;
SELECT * FROM grade
ORDER BY marks_obtained DESC
LIMIT 5;

/*2.3*/
SELECT * FROM attendance
WHERE attendance_status = 'Late';

/*3.1*/
SELECT * FROM attendance
WHERE attendance_status ='Present';

/*3.2*/
SELECT * FROM grade
WHERE marks_obtained >80 AND grade = 'A';


/*3.3*/
SELECT * FROM courses
WHERE faculty_id IS NULL;

/*4.1*/
SELECT name FROM student
ORDER BY name ASC;


/*4.2*/
SELECT department_id,COUNT(*) AS student_deaprtmet
FROM student
GROUP BY department_id
ORDER BY department_id;

/*4.3*/

SELECT course_id, AVG(marks_obtained) AS avg_marks 
FROM grade
GROUP BY course_id;

/*5.1*/
SELECT student_id,AVG(attendance_status = 'Present')*100 AS AVG_1
FROM attendance
GROUP BY student_id;

/*5.2*/
SELECT
    MAX(marks_obtained) AS MAX,
    MIN(marks_obtained) AS MIN,
    AVG(marks_obtained) AS AVG
FROM grade;

/*5.3*/
SELECT * FROM student;

SELECT department_id,COUNT(student_id)AS dept_count 
FROM student
GROUP BY department_id

/*6.1 6.2 concept and connecting of
 primary key to foreign key is already explored during cereation of table*/

/*7.1 INNER JOIN*/
SELECT s.student_id,s.name,s.gender,d.department_id,d.department_name
FROM student AS s
INNER JOIN department AS d
ON d.department_id = s.department_id;

/*7.2 LEFT JOIN */
SELECT * FROM student;
SELECT * FROM enrollement;


SELECT s.student_id,s.name,c.course_id
FROM student AS s
LEFT JOIN enrollement AS c
ON s.student_id = c.student_id
WHERE c.enrollment_id IS NULL;


/*7.3 RIGHT JOIN*/

SELECT f.name,f.faculty_id,c.course_name
FROM faculty AS f
RIGHT JOIN courses AS c
ON f.faculty_id = c.faculty_id
WHERE c.faculty_id IS NULL;

/*7.4 FULL OUTER JOIN */

SELECT s.student_id, s.name
FROM student s
LEFT JOIN grade g
ON s.student_id = g.student_id
WHERE g.grade_id IS NULL

UNION

SELECT s.student_id, s.name
FROM grade g
RIGHT JOIN student s
ON s.student_id = g.student_id
WHERE g.grade_id IS NULL;


/*8.1 subqueries AVG */
SELECT student_id,marks_obtained
FROM grade
WHERE marks_obtained > (SELECT AVG(marks_obtained)FROM grade)

/*8.2*/

SELECT * FROM faculty;


ALTER TABLE faculty
ADD experience INT;
UPDATE faculty SET experience = 6 WHERE faculty_id = 201;
UPDATE faculty SET experience = 3 WHERE faculty_id = 202;
UPDATE faculty SET experience = 8 WHERE faculty_id = 203;
UPDATE faculty SET experience = 4 WHERE faculty_id = 204;
UPDATE faculty SET experience = 7 WHERE faculty_id = 205;
UPDATE faculty SET experience = 2 WHERE faculty_id = 206;
UPDATE faculty SET experience = 9 WHERE faculty_id = 207;
UPDATE faculty SET experience = 5 WHERE faculty_id = 208;
UPDATE faculty SET experience = 3 WHERE faculty_id = 209;
UPDATE faculty SET experience = 10 WHERE faculty_id = 210;

SELECT F.faculty_id,f.name,f.experience,c.course_id,c.course_name
FROM faculty AS f
INNER JOIN courses AS c
ON f.faculty_id = c.faculty_id
WHERE f.experience > 5;

/*8.3 Not possible to perform acc to given data*/
SELECT * FROM attendance;

/*9.1 DATA TIME*/

SELECT * FROM student;

SELECT MONTH(admission_date) AS MONTH
FROM student;

/*9.2 years  from admission*/
SELECT
    name,
    YEAR(admission_date) AS Admission_Year,
    YEAR(CURDATE()) AS Current_Year,
    TIMESTAMPDIFF(YEAR, admission_date, CURDATE()) AS Difference_In_Years
FROM student;
/*9.3 Date format */
SELECT
    attendance_id,
    DATE_FORMAT(attendance_date, '%d-%m-%Y') AS Formatted_Date
FROM attendance;


/*10.1 String Manipulation */
SELECT UPPER(name) AS Upper_name
FROM faculty;

/*10.2 trim*/
SELECT TRIM(NAME)
FROM student;

/* 10.3 replace null with string*/
SELECT
    student_id,
    name,
    IFNULL(email, 'Email Not Provided') AS email
FROM student;

/*11.1*/
SELECT
    s.student_id,
    s.name,
    SUM(g.marks_obtained) AS total_marks,
    RANK() OVER(ORDER BY SUM(g.marks_obtained) DESC) AS student_rank
FROM student s
JOIN grade g
ON s.student_id = g.student_id
GROUP BY s.student_id, s.name;

/*11.2 NOT POSSIBLE ACC TO GIVEN DATA*/

/*11.3 NOT POSSIBLE ACC TO GIVEN DATA*/

/*12.1*/
SELECT
    s.student_id,
    s.name,
    g.marks_obtained,
    CASE
        WHEN g.marks_obtained > 96 THEN 'Excellent'
        WHEN g.marks_obtained BETWEEN 75 AND 96 THEN 'Good'
        ELSE 'Needs Improvement'
    END AS Performance_Level
FROM student s
JOIN grade g
ON s.student_id = g.student_id;

/*12.2 NOT POSSIBLE AS attandance % is not given/ not possible to calculate */


