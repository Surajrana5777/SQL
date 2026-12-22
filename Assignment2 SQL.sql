Create database mydb;
use mydb;
create table Employees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    Department VARCHAR(30),
    City VARCHAR(30),
    Salary DECIMAL(10,2),
    Age INT,
    Email VARCHAR(100)
);
Select * from Employees;
INSERT INTO Employees
(EmployeeID, EmployeeName, Department, City, Salary, Age, Email)
VALUES
(1, 'Aman Sharma', 'IT', 'Delhi', 45000, 24, 'aman@gmail.com'),
(2, 'Priya Verma', 'HR', 'Mumbai', 30000, 26, 'priya@gmail.com'),
(3, 'Rahul Kumar', 'Sales', 'Chandigarh', 25000, 22, 'rahul@gmail.com'),
(4, 'Anjali Singh', 'Finance', 'Mohali', 55000, 28, 'anjali@gmail.com'),
(5, 'Vikas Gupta', 'IT', 'Pune', 60000, 30, 'vikas@gmail.com'),
(6, 'Neha Sharma', 'Marketing', 'Delhi', 35000, 25, 'neha@gmail.com'),
(7, 'Rohit Verma', 'IT', 'Bangalore', 70000, 32, 'rohit@gmail.com'),
(8, 'Simran Kaur', 'HR', 'Mohali', 32000, 23, 'simran@gmail.com'),
(9, 'Arjun Mehta', 'Sales', 'Mumbai', 40000, 27, 'arjun@gmail.com'),
(10, 'Pooja Gupta', 'Finance', 'Pune', 50000, 29, 'pooja@gmail.com'),
(11, 'Karan Singh', 'IT', 'Chandigarh', 65000, 31, 'karan@gmail.com'),
(12, 'Riya Malhotra', 'Marketing', 'Delhi', 38000, 24, 'riya@gmail.com'),
(13, 'Deepak Yadav', 'Sales', 'Mohali', 28000, 26, 'deepak@gmail.com'),
(14, 'Sneha Kapoor', 'HR', 'Bangalore', 42000, 30, 'sneha@gmail.com'),
(15, 'Manish Kumar', 'Finance', 'Mumbai', 58000, 33, 'manish@gmail.com'),
(16, 'Tanya Arora', 'IT', 'Pune', 75000, 27, 'tanya@gmail.com'),
(17, 'Sahil Bansal', 'Marketing', 'Chandigarh', 36000, 25, 'sahil@gmail.com'),
(18, 'Komal Sharma', 'Sales', 'Delhi', 31000, 23, 'komal@gmail.com'),
(19, 'Nitin Verma', 'Finance', 'Mohali', 62000, 35, 'nitin@gmail.com'),
(20, 'Isha Mehta', 'HR', 'Mumbai', 34000, 22, 'isha@gmail.com'),
(21, 'Varun Saini', 'IT', 'Delhi', 80000, 34, 'varun@gmail.com'),
(22, 'Mehak Kaur', 'Marketing', 'Mohali', 39000, 28, 'mehak@gmail.com'),
(23, 'Ajay Thakur', 'Sales', 'Pune', 29000, 24, 'ajay@gmail.com'),
(24, 'Divya Jain', 'Finance', 'Bangalore', 67000, 32, 'divya@gmail.com'),
(25, 'Gaurav Rana', 'IT', 'Chandigarh', 72000, 29, 'gaurav@gmail.com');

select * from Employees;
#Q1. Display all employee records in ascending order of Salary using `ORDER BY` 
select * from Employees order by(Salary) asc;

#Q2. Display all employee records in descending order of Salary
select * from Employees order by(Salary) desc;

#Q3. Find the total salary of all employees using `SUM()`
select sum(Salary) as Total_Salary from Employees;

#Q4. Find the minimum salary from the Employees table using `MIN()
select min(Salary) as Minimum_Salary from Employees;

#Q5. Find the maximum salary from the Employees table using `MAX()
Select max(Salary) as Maximum_Salary from Employees;

#Q6. Display all employee names in uppercase using `UPPER()`
select ucase(EmployeeName) from Employees;

#Q7. Display all employee names in lowercase using `LOWER()`
select lower(EmployeeName) from Employees;

#Q8. Display only the first 5 employee records using `LIMIT`
select * from Employees limit 5;

#Q9. Count the total number of employees using `COUNT()`
select count(EmployeeId) as EmployeeCount from Employees;

#Q10. Display all unique department names using `DISTINCT` 
select distinct(Department) from Employees;

#Q11. Find the length of each employee's name using `LENGTH()`
select length(EmployeeName) as  Namelength from Employees;

#Q12. Display employee names and their city together in one column using `CONCAT()`
select concat(EmployeeName,'-',City) as Employee_Details from Employees;

#Q13. Replace the word "Delhi" with "New Delhi" in the City column using `REPLACE() 
select replace(City,'Delhi','New_Delhi') as Updated_city From Employees;

#Q14. Remove extra spaces from employee names using `TRIM()`
select trim(EmployeeName) from Employees;

#Q15. Display employee salaries rounded to the nearest whole number using `ROUND()`
select round(Salary) as Rounded_Salary From Employees;

#Q16. Display EmployeeName as `Name` and Salary as `Monthly_Salary` using `AS`
select EmployeeName as Name , Salary as Monthly_Salary From Employees;

#Q17. Display the top 3 highest-paid employees using `ORDER BY` and `LIMIT
select * from Employees order by Salary desc limit 3;

#Q18. Find the total number of employees in each department using `COUNT()` and `GROUP BY`
select Department , count(*) as Total_Employees from Employees group by Department;

#Q19. Find the total salary paid in each department using `SUM()` and `GROUP BY
Select Department, sum(Salary) as Total_salary from Employees group by Department;

#Q20.  Display the minimum and maximum salary of employees in each department 
-- using `MIN()`, `MAX()`, and `GROUP BY`
select Department,
min(Salary) as Minimum_salary , 
max(Salary) as Maximum_salary 
from Employees Group by Department; 