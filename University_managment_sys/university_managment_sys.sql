CREATE DATABASE University_management_sys;
USE University_management_sys


CREATE TABLE department (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);

CREATE TABLE courses(
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    credits INT,
    department_id INT,
    Foreign Key (department_id) REFERENCES department(department_id)
)

CREATE TABLE instructor(
    student_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(50),
    birth_date DATE,
    enrollement_date DATE
)