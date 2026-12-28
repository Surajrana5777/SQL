CREATE DATABASE MyCompanyDB;
USE MyCompanyDB;

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    Department VARCHAR(30),
    Salary INT,
    Age INT,
    City VARCHAR(30),
    JoiningDate DATE
);

INSERT INTO Employees VALUES
(1, 'Amit', 'IT', 75000, 28, 'Delhi', '2022-01-15'),
(2, 'Rahul', 'HR', 35000, 32, 'Mohali', '2021-03-10'),
(3, 'Priya', 'Sales', 45000, 24, 'Chandigarh', '2023-05-20'),
(4, 'Neha', 'IT', 60000, 27, 'Delhi', '2022-07-12'),
(5, 'Karan', 'Finance', 25000, 22, 'Ludhiana', '2024-02-18'),
(6, 'Simran', 'HR', 55000, 35, 'Mohali', '2020-08-25'),
(7, 'Arjun', 'IT', 80000, 42, 'Delhi', '2019-06-15'),
(8, 'Anjali', 'Sales', 30000, 26, 'Amritsar', '2023-09-11'),
(9, 'Vikas', 'Finance', 40000, 30, 'Chandigarh', '2021-11-05'),
(10, 'Pooja', 'IT', 65000, 29, 'Mohali', '2022-04-22'),
(11, 'Rohit', 'Sales', 28000, 23, 'Delhi', '2024-01-10'),
(12, 'Sneha', 'HR', 70000, 38, 'Chandigarh', '2020-12-15'),
(13, 'Manish', 'Finance', 50000, 45, 'Ludhiana', '2018-05-19'),
(14, 'Divya', 'IT', 90000, 31, 'Mohali', '2019-10-08'),
(15, 'Akash', 'Sales', 38000, 21, 'Amritsar', '2024-06-14'),
(16, 'Riya', 'HR', 42000, 25, 'Delhi', '2022-09-30'),
(17, 'Varun', 'IT', 48000, 39, 'Chandigarh', '2021-02-17'),
(18, 'Nisha', 'Finance', 32000, 27, 'Mohali', '2023-03-21'),
(19, 'Deepak', 'Sales', 72000, 44, 'Ludhiana', '2018-07-09'),
(20, 'Kavita', 'IT', 55000, 34, 'Delhi', '2020-11-25');

SELECT * FROM Employees;
#Q1.  Display employee names and salaries. Use CASE to categorize employees:
-- Salary above 50000 = High Salary
-- Salary between 30000 and 50000 = Medium Salary
-- Salary below 30000 = Low Salary
SELECT
EmployeeName,
Salary,
CASE
    WHEN Salary > 50000 THEN 'High Salary'
    WHEN Salary BETWEEN 30000 AND 50000 THEN 'Medium Salary'
    ELSE 'Low Salary'
END AS Salary_Category
FROM Employees;

#Q2.Display employee names and ages. Use CASE to classify:
-- Age below 25 = Young
-- Age between 25 and 40 = Adult
-- Age above 40 = Senior
SELECT
EmployeeName,
Age,
CASE
    WHEN Age < 25 THEN 'Young'
    WHEN Age BETWEEN 25 AND 40 THEN 'Adult'
    ELSE 'Senior'
END AS Age_Category
FROM Employees;

#Q3.Use CASE to assign a bonus category:
-- Salary above 60000 = 20% Bonus
-- Salary between 40000 and 60000 = 10% Bonus
-- Salary below 40000 = 5% Bonus
SELECT
EmployeeName,
Salary,
CASE
    WHEN Salary > 60000 THEN '20% Bonus'
    WHEN Salary BETWEEN 40000 AND 60000 THEN '10% Bonus'
    ELSE '5% Bonus'
END AS Bonus_Category
FROM Employees;

#Q4.Display employee names and departments. Use CASE to assign department labels:
-- IT = Technology
-- HR = Human Resources
-- Sales = Sales Team
-- All other departments = Other Department
SELECT
EmployeeName,
Department,
CASE
    WHEN Department = 'IT' THEN 'Technology'
    WHEN Department = 'HR' THEN 'Human Resources'
    WHEN Department = 'Sales' THEN 'Sales Team'
    ELSE 'Other Department'
END AS Department_Label
FROM Employees;

#Q5.Use CASE to display employee performance categories based on salary:
-- Salary above 70000 = Excellent
-- Salary between 40000 and 70000 = Good
-- Salary below 40000 = Average
SELECT
EmployeeName,
Salary,
CASE
    WHEN Salary > 70000 THEN 'Excellent'
    WHEN Salary BETWEEN 40000 AND 70000 THEN 'Good'
    ELSE 'Average'
END AS Performance
FROM Employees;

#Q6.Create a CTE named `HighSalary` to display employees earning more than 50000.
WITH HighSalary AS
(
    SELECT *
    FROM Employees
    WHERE Salary > 50000
)
SELECT *
FROM HighSalary;

#Q7. Create a CTE named `ITEmployees` to display employees working in the IT department.
WITH ITEmployees AS
(
    SELECT *
    FROM Employees
    WHERE Department = 'IT'
)
SELECT *
FROM ITEmployees;

#Q8.Create a CTE named `DepartmentSalary` to calculate the total salary of each department.
WITH DepartmentSalary AS
(
    SELECT
    Department,
    SUM(Salary) AS Total_Salary
    FROM Employees
    GROUP BY Department
)
SELECT *
FROM DepartmentSalary;

#Q9.Create a CTE named `YoungEmployees` to display employees whose age is below 30.
-- Display their names, ages, and departments.
WITH YoungEmployees AS
(
    SELECT
    EmployeeName,
    Age,
    Department
    FROM Employees
    WHERE Age < 30
)
SELECT *
FROM YoungEmployees;

#Q10.Create a CTE named `TopEmployees` to find the top 5 highest-paid employees using ORDER BY and LIMIT.
WITH TopEmployees AS
(
    SELECT *
    FROM Employees
    ORDER BY Salary DESC
    LIMIT 5
)
SELECT *
FROM TopEmployees;