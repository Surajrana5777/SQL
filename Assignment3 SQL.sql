use mydb;
create table Employees2(
Employeeid int primary key,
Employeename varchar(50),
Department varchar(30),
Salary decimal(10,2),
Joining_date date,
Date_of_birth date,
City varchar(30),
Bonus decimal(10,2) null
);
select * from Employees2;
INSERT INTO Employees2 VALUES
(1, 'Aman', 'IT', 45000.75, '2022-01-15', '1999-05-10', 'Delhi', 5000),
(2, 'Priya', 'HR', 30000.50, '2021-03-20', '1998-08-15', 'Mumbai', 3000),
(3, 'Rahul', 'Sales', 25000.25, '2023-06-10', '2000-02-12', 'Chandigarh', NULL),
(4, 'Anjali', 'IT', 55000.80, '2020-07-12', '1997-11-20', 'Mohali', 6000),
(5, 'Vikas', 'Finance', 40000.60, '2022-09-05', '1996-04-18', 'Delhi', NULL),
(6, 'Neha', 'HR', 35000.90, '2023-02-14', '1999-09-25', 'Mumbai', 2500),
(7, 'Rohit', 'Sales', 28000.40, '2021-11-25', '1998-06-30', 'Pune', 2000),
(8, 'Simran', 'IT', 60000.50, '2019-04-18', '1995-12-05', 'Mohali', 7000),
(9, 'Karan', 'Finance', 42000.75, '2020-12-10', '1997-03-15', 'Delhi', 3500),
(10, 'Pooja', 'HR', 32000.20, '2022-05-22', '2000-07-19', 'Chandigarh', NULL),
(11, 'Arjun', 'IT', 48000.90, '2021-08-16', '1998-01-22', 'Delhi', 4000),
(12, 'Riya', 'Sales', 27000.50, '2023-09-11', '2001-10-10', 'Mumbai', NULL),
(13, 'Mohit', 'Finance', 45000.80, '2019-02-28', '1996-05-14', 'Pune', 4500),
(14, 'Kavita', 'HR', 38000.60, '2020-06-15', '1997-09-08', 'Mohali', 3000),
(15, 'Sahil', 'Sales', 30000.75, '2022-10-20', '1999-12-17', 'Delhi', 2500),
(16, 'Divya', 'IT', 52000.40, '2023-01-05', '2000-03-21', 'Chandigarh', NULL),
(17, 'Nikhil', 'Finance', 39000.90, '2021-04-12', '1998-07-11', 'Mumbai', 2000),
(18, 'Meena', 'HR', 33000.50, '2019-11-30', '1995-02-28', 'Pune', 1500),
(19, 'Varun', 'Sales', 32000.80, '2020-08-25', '1997-06-16', 'Mohali', 3000),
(20, 'Isha', 'IT', 58000.60, '2022-12-01', '1999-04-09', 'Delhi', NULL);

Select * from Employees2;

#Q1.Display the total salary of employees department-wise using `GROUP BY`.

select Department,sum(Salary) as Total_Salary From Employees2 Group by Department;

#Q2.Count the number of employees in each department using `GROUP BY` and `COUNT()
select Department, count(Employeeid)from Employees2 group by Department;

#Q3.Find the average salary of employees in each department using `GROUP BY` and `AVG()`
Select Department, avg(Salary) from Employees2 group by Department;

#Q4.Display department-wise maximum and minimum salaries using `MAX()` and `MIN()`
select Department, 
min(Salary) as Minimum_Salary ,
max(Salary) as Maximum_Salary 
from Employees2 
group by Department;

#Q5.Display all employee records in ascending order of their JoiningDate
Select * from Employees2 order by Joining_date asc;

#Q6.Display employee records in descending order of Salary
select * from Employees2 order by Salary desc;

#Q7.Extract the year from the JoiningDate of every employee using `YEAR()`
select Employeename, year(Joining_date) as Joining_year from Employees2;

#Q8.Extract the month from the JoiningDate using `MONTH()
select Employeename, month(joining_date) as Joining_month from Employees2;

#Q9.Display the current date using `CURDATE()`
 Select curdate();
 
#Q10.Calculate the number of days each employee has worked in the companyusing `DATEDIFF()` and the current date
select Employeename,
datediff(curdate(),Joining_date)
as Working_days from Employees2;

#Q11.Display employee salaries rounded down to the nearest whole number using `FLOOR()`
select Employeename,Salary,floor(Salary) as Rounded_salary from Employees2;

#Q12.Display employee salaries rounded up to the nearest whole number using `CEIL()`
select Employeename,Salary,ceil(Salary) from Employees2; 

#Q13.Display all employees whose Bonus value is NULL using `IS NULL`
select * from Employees2 where Bonus is null;

#Q14.Display all employees whose Bonus value is not NULL using `IS NOT NULL`
select * from Employees2 where Bonus is not null;

#Q15.Display department-wise total salary in descending order of total salary 
-- using `GROUP BY` and `ORDER BY`
select Department,
sum(Salary) As Total_Salary
from Employees2 
group by Department
order by Total_Salary desc;
