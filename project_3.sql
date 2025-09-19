CREATE TABLE student (
    studentid INT PRIMARY KEY,
    firstname VARCHAR(50),
    lastname VARCHAR(50),
    email VARCHAR(100),
    birthdate DATE,
    enrollmentdate DATE
);

INSERT INTO student (studentid, firstname, lastname, email, birthdate, enrollmentdate) 
VALUES 
(1, 'John', 'Doe', 'john.doe@example.com', '2000-05-15', '2022-09-01'),
(2, 'Jane', 'Smith', 'jane.smith@example.com', '1999-11-25', '2023-09-01'),
(3, 'Emily', 'Johnson', 'emily.johnson@example.com', '2001-03-30', '2022-09-01'),
(4, 'Michael', 'Williams', 'michael.williams@example.com', '2000-08-22', '2022-09-01'),
(5, 'Sara', 'Brown', 'sara.brown@example.com', '2002-02-17', '2023-09-01');

CREATE TABLE courses (
    courseid INT PRIMARY KEY,
    coursename VARCHAR(100),
    departmentid INT,
    credits INT
);

INSERT INTO courses (courseid, coursename, departmentid, credits) 
VALUES 
(1, 'Introduction to Computer Science', 101, 3),
(2, 'Calculus I', 102, 4),
(3, 'Psychology 101', 103, 3),
(4, 'Physics for Engineers', 104, 4),
(5, 'Business Management', 105, 3);

CREATE TABLE instructors (
    instructorid INT PRIMARY KEY,
    firstname VARCHAR(50),
    lastname VARCHAR(50),
    email VARCHAR(100),
    departmentid INT
);

INSERT INTO instructors (instructorid, firstname, lastname, email, departmentid) 
VALUES 
(1, 'Alice', 'Johnson', 'alice.johnson@university.edu', 101),
(2, 'Bob', 'Smith', 'bob.smith@university.edu', 102),
(3, 'Catherine', 'Williams', 'catherine.williams@university.edu', 103),
(4, 'David', 'Brown', 'david.brown@university.edu', 104),
(5, 'Eve', 'Davis', 'eve.davis@university.edu', 105);

CREATE TABLE enrollments (
    enrollmentid INT PRIMARY KEY,
    studentid INT,
    courseid INT,
    enrollmentdate DATE,
    FOREIGN KEY (studentid) REFERENCES student(studentid),
    FOREIGN KEY (courseid) REFERENCES courses(courseid)
);

INSERT INTO enrollments (enrollmentid, studentid, courseid, enrollmentdate) 
VALUES 
(1, 1, 1, '2023-09-01'),
(2, 2, 2, '2023-09-01'),
(3, 3, 3, '2023-09-01'),
(4, 4, 4, '2023-09-01'),
(5, 5, 5, '2023-09-01');

CREATE TABLE departments (
    departmentid INT PRIMARY KEY,
    departmentname VARCHAR(100)
);

INSERT INTO departments (departmentid, departmentname) 
VALUES 
(101, 'Computer Science'),
(102, 'Mathematics'),
(103, 'Psychology'),
(104, 'Physics'),
(105, 'Business Administration');

--Perform CRUD operations on all tables.
--(1)
select * from courses;
SELECT * from departments;
select * from enrollments;
select * from instructors;
select * from student;

--(2)
update student set firstname='Anirudh' where studentid=2;
update courses set coursename='Biology' where courseid=4;
update departments set departmentname='Machine Learning' where departmentid=105;
update enrollments set enrollmentdate='2023-09-05' where studentid=2;
update instructors set firstname='Alexzandar' where instructorid=5;

--(3)
delete from enrollments where studentid=2;
delete from student where studentid=2;
delete from departments where departmentid=2;
delete from instructors where instructorid=2;
delete from courses where courseid=2;

--Retrieve students who enrolled after 2022.
select firstname from student where enrollmentdate > '2022-09-01';

--Retrieve courses offered by the Mathematics department with a limit of 5 courses.
select d.departmentname, c.coursename
from departments d INNER JOIN courses c 
ON d.departmentid = c.courseid;

--Get the number of students enrolled in each course, filtering for courses with more than 5 students.
select studentid, count(*) as student_count
from enrollments GROUP BY studentid;

--Find students who are enrolled in both 'Introduction to SQL' and 'Data Structures'.
select enrollmentid, studentid
from enrollments
where studentid in(SELECT studentid from enrollments where courseid in (101, 103));

--Find students who are either enrolled in 'Introduction to SQL' or 'Data Structures'.
select enrollmentid, studentid
from enrollments
where studentid = (SELECT studentid from enrollments where courseid in (101, 103));

--Calculate the average number of credits for all courses.
select avg(credits) from courses;

--Find the maximum salary of instructors in the Computer Science department.
select max(credits) from courses;

--Count the number of students enrolled in each department.
select studentid, count(*) as student_count
from enrollments GROUP BY studentid;

--INNER JOIN: Retrieve students and their corresponding courses.
select d.departmentname, c.coursename
from departments d INNER JOIN courses c 
ON d.departmentid = c.courseid;

--LEFT JOIN: Retrieve all students and their corresponding courses, if any.
select d.departmentname, c.coursename
from departments d LEFT JOIN courses c 
ON d.departmentid = c.courseid;

--Subquery: Find students enrolled in courses that have more than 10 students.
select s.studentid, s.firstname
from student s 
    INNER JOIN enrollments e 
ON e.studentid = s.studentid
where e.courseid = 
(select courseid from enrollments
GROUP BY courseid
HAVING count(studentid) >= 10);

--Extract the year from the EnrollmentDate of students.
SELECT studentid, firstname, lastname, enrollmentdate,
       YEAR(enrollmentdate) AS enrollment_year
FROM student;

--Concatenate the instructor’s first and last name.
select firstname, lastname,
CONCAT(firstname, '', lastname) as full_name from instructors;

--Calculate the running total of students enrolled in courses.
select COUNT(studentid) from student;

--Label students as ‘Senior’ or ‘Junior’ based on their year of enrollment.(If the enrollment date is more than 4 years from the current date, put the label ‘Senior’, otherwise ‘Junior’).
SELECT 
    firstname,
    CASE 
        WHEN DATEDIFF(CURDATE(), enrollmentdate) > 4 THEN 'senior' 
        WHEN DATEDIFF(CURDATE(), enrollmentdate) < 4 THEN 'junior'  
        ELSE 0                                           
    END AS sen_jun
FROM student;