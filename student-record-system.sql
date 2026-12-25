CREATE TABLE student_details(
student_id INTEGER ,
student_name VARCHAR(30),
department VARCHAR(30),
status VARCHAR(15));

CREATE TABLE grades(
grade_id INTEGER,
student_id INTEGER ,
subject VARCHAR(10),
marks INTEGER,
grade VARCHAR(5));

CREATE TABLE Attendance (
attendance_id INTEGER,
student_id INTEGER,
total_classes INTEGER,
attended_classes INTEGER,
attendance_percentage DECIMAL(5,2)
);

INSERT INTO student_details VALUES 
(1,'Anju','IT','Active'),
(2,'Rahul','CSE','Active'),
(3,'Priya','ECE','Active'),
(4,'Amit','IT','Inactive'),
(5,'Sneha','CSE','Active');

INSERT INTO grades VALUES 
(101, 1, 'SQL', 85, 'A'),
(102, 2, 'SQL', 72, 'B'),
(103, 3, 'SQL', 68, 'C'),
(104, 4, 'SQL', 55, 'D'),
(105, 5, 'SQL', 90, 'A');

INSERT INTO Attendance VALUES 
(201, 1, 100, 82, 82),
(202, 2, 100, 76, 76),
(203, 3, 100, 70, 70),
(204, 4, 100, 60, 60);

SELECT * FROM student_details;

SELECT * FROM student_details WHERE status='Inactive';

DELETE FROM student_details WHERE status='Inactive';

UPDATE grades
SET marks=95,
grade= 'A'
WHERE student_id=3;

SELECT s.student_name,s.department,a.attendance_percentage FROM student_details s 
INNER JOIN  Attendance a
ON s.student_id=a.student_id WHERE a.attendance_percentage>75;