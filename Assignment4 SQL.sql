create database Schooldb;
use Schooldb;

create table Students (
    Student_id int primary key,
    Student_name varchar(30),
    City varchar(30),
    Course_id int null
);

insert into Students values
(1,'Amit','Delhi',101),
(2,'Rahul','Mohali',102),
(3,'Priya','Chandigarh',103),
(4,'Neha','Delhi',104),
(5,'Karan','Ludhiana',105),
(6,'Simran','Amritsar',null);

select  * from Students;

Create table Courses (
    CourseID int primary key,
    CourseName varchar(50),
    Fees int
    );
    
insert into Courses values
(101, 'Web Development', 15000),
(102, 'Data Analytics', 12000),
(103, 'Python', 10000),
(106, 'Java', 18000),
(107, 'Cloud Computing', 20000);

Select * from Courses;


#Q1.Display student names along with their course names using INNER JOIN
select 
Students.Student_name,
Courses.CourseName
from Students inner join Courses
on Students.Course_id = Courses.CourseID;

#Q2.Display StudentID, StudentName, CourseName, and Fees using INNER JOIN
select 
Students.Student_id,
Students.Student_name,
Courses.CourseName,
Courses.fees
from Students inner join Courses
on Students.Course_id = Courses. CourseID;

#Q3.Display all students along with their course names using LEFT JOIN
Select 
Students.Student_name,
Courses.CourseName
from Students left join Courses
on Students.Course_id = Courses.CourseID;

#Q4.Display all students, including those who have not selected any course, using LEFT JOIN
Select 
Students.Student_name,
Courses.CourseName
from Students left join Courses
on Students.Course_id = Courses.CourseID;

#Q5.Display all courses along with the student names using RIGHT JOIN.
Select 
Students.Student_name,
Courses.CourseName
from Students Right join Courses
on Students.Course_id = Courses.CourseID;

#Q6.Display all courses, including courses that have no students enrolled, using RIGHT JOIN.
Select 
Students.Student_name,
Courses.CourseName
from Students Right join Courses
on Students.Course_id = Courses.CourseID;

#Q7.Find students who have not enrolled in any course using LEFT JOIN and IS NULL.
Select
Students.Student_id,
Students.Student_Name,
Courses.CourseName
from Students left join Courses 
on Students.Course_id = Courses.CourseID
where CourseID is null;

#Q8.Find courses that have no students enrolled using RIGHT JOIN and IS NULL.
select 
Courses.CourseID,
Courses.CourseName
from Students right join Courses
on Students.Course_id = Courses.CourseID
where Students.Student_id is null;

#Q9.Display student names, course names, and fees for all matching records using INNER JOIN.
select 
Students.Student_name,
Courses.CourseName,
Courses.Fees
from Students inner join Courses
on Students.Course_id = Courses.CourseID;

#Q10.Display all students and all courses, including unmatched records, using LEFT JOIN and RIGHT JOIN.
-- Write separate queries for both.
select 
Students.Student_name,
Courses.CourseName
from Students left join Courses
on Students.Course_id = Courses.CourseID;

select 
Students.Student_name,
Courses.CourseName
from Students Right join Courses
on Students.Course_id = Courses.CourseID;
