--creating table called departments
CREATE TABLE departments(
	department_id INT PRIMARY KEY,
	department_name VARCHAR(50)
);

--CREATING TABLE CALLED STUDENTS
CREATE TABLE students(
	student_id INT PRIMARY KEY,
	student_name VARCHAR(50),
	age INT,
	department_id INT,
	FOREIGN KEY(department_id)
	REFERENCES departments(department_id)
);

--CREATING TABLE CALLED TEACHERS
CREATE TABLE teachers(
 teacher_id INT PRIMARY KEY,
 teacher_name VARCHAR(50),
 department_id INT,
 FOREIGN KEY (department_id)
 REFERENCES departments(department_id)
);

--CREATEING TABLE CALLED COURSES 
CREATE TABLE courses(
 	course_id INT PRIMARY KEY,
	course_name VARCHAR(50),
	teacher_id INT,
	FOREIGN KEY (teacher_id)
	REFERENCES teachers(teacher_id)
);

--INSERTING VALUES INTO departments
INSERT INTO departments VALUES
(1,'Computer Science'),
(2,'AI& Data Science'),
(3,'Electronics'),
(4,'Mechanichal'),
(5,'Civil');

--INSERTING VALUES INTO STUDENTS
INSERT INTO students VALUES
(101,'Hepsiba',21,2),
(102,'Dhanu',21,2),
(103,'Lavanya',21,1),
(104,'Liki',21,2),
(105,'Ravi',23,4),
(106,'Kalyan',20,5),
(107,'Kiran',22,3),
(108,'Priya',24,NULL);

--INSERTING VALUES INTO TEACHERS
INSERT INTO teachers VALUES
(201, 'Suresh', 1),
(202, 'Lakshmi', 2),
(203, 'Ramesh', 1),
(204, 'Anitha', 2),
(205, 'Krishna', 2);

--INSERTING VALUES INTO COURSES
INSERT INTO courses VALUES
(301, 'Python', 202),
(302, 'SQL', 202),
(303, 'Java', 201),
(304, 'Machine Learning', 203),
(305, 'Data Analytics', 205),
(306, 'Web Development', NULL);

SELECT *
FROM departments;

SELECT *
FROM students;

SELECT *
FROM teachers;

SELECT *
FROM courses;


SELECT student_name
FROM students;

SELECT student_name,age
FROM students;

SELECT teacher_name
FROM teachers;

SELECT course_name
FROM courses;

SELECT student_name,student_id
FROM students;

SELECT department_name
FROM departments;

--DISTINCT--REMOVES DUPLICATE VALUES AND DISPLAYS UNIQUE VALUES
SELECT DISTINCT department_id
FROM students;

SELECT DISTINCT age
FROM students;

SELECT DISTINCT department_id
FROM teachers;

SELECT DISTINCT teacher_id
FROM courses;

