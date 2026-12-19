create database companydb;
use companydb;
Create table Employees( Emp_id int,
Emp_name varchar(50),
Department Varchar(30),
City varchar(30),
Salary int,
Age int,
Gender varchar(10),
Experience int );
select * from Employees;
INSERT INTO Employees
(Emp_ID, Emp_Name, Department, City, Salary, Age, Gender, Experience)
VALUES
(1, 'Aman', 'IT', 'Delhi', 45000, 24, 'Male', 2),
(2, 'Priya', 'HR', 'Mumbai', 30000, 26, 'Female', 3),
(3, 'Rahul', 'Sales', 'Chandigarh', 25000, 22, 'Male', 1),
(4, 'Anjali', 'Finance', 'Delhi', 55000, 29, 'Female', 5),
(5, 'Karan', 'IT', 'Mohali', 65000, 30, 'Male', 6),
(6, 'Neha', 'HR', 'Chandigarh', 35000, 25, 'Female', 2),
(7, 'Rohan', 'Sales', 'Mumbai', 28000, 23, 'Male', 1),
(8, 'Simran', 'IT', 'Delhi', 50000, 27, 'Female', 4),
(9, 'Arjun', 'Finance', 'Mohali', 42000, 28, 'Male', 3),
(10, 'Pooja', 'HR', 'Delhi', 22000, 21, 'Female', 0),
(11, 'Nitin', 'IT', 'Mumbai', 38000, 24, 'Male', 2),
(12, 'Meena', 'Sales', 'Chandigarh', 32000, 26, 'Female', 3),
(13, 'Varun', 'Finance', 'Delhi', 70000, 32, 'Male', 7),
(14, 'Ananya', 'IT', 'Mohali', 48000, 25, 'Female', 3),
(15, 'Deepak', 'HR', 'Mumbai', 26000, 23, 'Male', 1),
(16, 'Sonia', 'Sales', 'Delhi', 40000, 28, 'Female', 4),
(17, 'Manish', 'IT', 'Chandigarh', 60000, 30, 'Male', 5),
(18, 'Kavita', 'Finance', 'Mohali', 33000, 24, 'Female', 2),
(19, 'Amit', 'HR', 'Delhi', 24000, 22, 'Male', 1),
(20, 'Nisha', 'Sales', 'Mumbai', 52000, 29, 'Female', 5),
(21, 'Sahil', 'IT', 'Mohali', 75000, 33, 'Male', 8),
(22, 'Riya', 'Finance', 'Chandigarh', 46000, 27, 'Female', 4),
(23, 'Anil', 'Sales', 'Delhi', 29000, 25, 'Male', 2),
(24, 'Tanya', 'HR', 'Mohali', 37000, 28, 'Female', 3),
(25, 'Mohit', 'IT', 'Mumbai', 55000, 26, 'Male', 4),
(26, 'Pankaj', 'Finance', 'Delhi', 20000, 21, 'Male', 0),
(27, 'Kiran', 'Sales', 'Chandigarh', 44000, 30, 'Female', 6),
(28, 'Gaurav', 'IT', 'Mohali', 31000, 23, 'Male', 1),
(29, 'Naina', 'HR', 'Mumbai', 58000, 31, 'Female', 6),
(30, 'Vikas', 'Finance', 'Delhi', 39000, 26, 'Male', 3);

-- Q1. Display all records from the Employees table
select * from Employees;

-- Q2. Display only Emp_Name, Department, and Salary
select Emp_name,Department,Salary from Employees;

-- Q3. Display employees whose salary is greater than 30000
select * from Employees Where Salary > 30000;

-- Q4. Display employees who belong to the IT department
select * from Employees where Department = "IT";

-- Q5. Display employees whose age is less than 25
Select * from Employees where Age<25;

-- Q6. Display employees whose department is IT and salary is greater than 40000
select * from Employees where Department = 'IT' and Salary > 40000;

-- Q7. Display employees who belong to either HR or Finance department using OR
select * from Employees Where Department = 'HR' or Department = 'Finance';

-- Q8. Display employees whose city is Delhi and age is greater than 25
select * from Employees where City = 'delhi' and Age > 25;

-- Q9. Display employees who do not belong to the IT department
select * from Employees where  not Department = 'IT';

-- Q10. Display employees whose salary is less than 25000 or greater than 60000
select * from Employees Where Salary < 25000 or Salary > 60000;

-- Q11. Display employees who belong to IT, HR, or Sales departments using IN
select * from Employees where Department in  ('IT','HR','Sales');

-- Q12.  Display employees who live in Delhi, Mumbai, or Chandigarh
select * from Employees where City in  ('Delhi','Mumbai','Chandigarh');

-- Q13. Display employees who do not belong to HR or Finance departments using NOT IN
select * from Employees where Department   Not in  ('HR','Finance');

-- Q14. Display employees whose names start with the letter 'A'
select * from Employees Where Emp_name like 'A%';

-- Q15. Display employees whose names end with the letter 'a'
select * from Employees Where Emp_name like '%a';

-- Q16. Display employees whose names contain the letter 'n'
select * from Employees Where Emp_name like '%n%';

-- Q17. Display employees whose salary is between 30000 and 60000
select * from Employees where Salary between 30000 and 60000;

-- Q18. Display employees whose age is between 22 and 30
select * from Employees where Age between 22 and 30 ;

-- Q19. Display Emp_Name and Salary, but display Salary with the column alias Monthly_Salary using AS
Select Emp_name ,Salary as Monthly_Salary From Employees;

-- Q20. Display Emp_Name, Department, and Salary for employees whose salary is between 25000 and 50000.
-- Rename Emp_Name as Employee_Name and Salary as Employee_Salary using AS 
Select Emp_name as Employee_Name,
Department,
Salary as Employee_Salary
from Employees 
where Salary between 25000 and 50000;


