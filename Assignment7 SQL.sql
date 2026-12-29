#Q1.Create Database
CREATE DATABASE InstituteDB;
USE InstituteDB;

#Q2.Create Table
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100),
    Age INT,
    Course VARCHAR(100),
    City VARCHAR(50),
    Fees DECIMAL(10,2)
);

#Q3.Insert Single Record
INSERT INTO Students
(StudentID, StudentName, Age, Course, City, Fees)
VALUES
(1, 'Rahul Sharma', 22, 'Python', 'Mohali', 15000);
SELECT * FROM Students;

#Q4. Insert Multiple Records
INSERT INTO Students
(StudentID, StudentName, Age, Course, City, Fees)
VALUES
(2, 'Priya Verma', 21, 'Web Development', 'Chandigarh', 20000),
(3, 'Amit Kumar', 23, 'Python', 'Delhi', 15000),
(4, 'Neha Singh', 22, 'Data Analytics', 'Mohali', 25000),
(5, 'Rohit Gupta', 24, 'Web Development', 'Panchkula', 22000),
(6, 'Anjali Mehta', 20, 'Python', 'Delhi', 14000),
(7, 'Vikas Yadav', 25, 'Web Development', 'Mohali', 18000),
(8, 'Pooja Sharma', 21, 'Data Analytics', 'Chandigarh', 26000),
(9, 'Karan Malhotra', 23, 'Python', 'Panchkula', 16000),
(10, 'Simran Kaur', 22, 'Web Development', 'Delhi', 21000),
(11, 'Deepak Verma', 24, 'Data Analytics', 'Mohali', 24000);

#Q5.Display Records
select * from students;

#Q6.Update Student Details
update students set city="Mohali" where studentID =3;
select * from Students;

#Q7.Update Course fees
UPDATE Students
SET Fees = Fees * 1.10
WHERE Course = 'Web Development';
SELECT
    StudentID,
    StudentName,
    Course,
    Fees
FROM Students
WHERE Course = 'Web Development';

#Q8.Delete Single Record
DELETE FROM Students
WHERE StudentID = 5;
SELECT * FROM Students
WHERE StudentID = 5;

#Q10.Delete Records
DELETE FROM Students
WHERE Course = 'Python';
SELECT * FROM Students
WHERE Course = 'Python';

select * from Students;

