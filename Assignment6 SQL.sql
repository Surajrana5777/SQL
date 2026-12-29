CREATE DATABASE SQL_Window_Assignment;

USE SQL_Window_Assignment;

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(100),
    Department VARCHAR(50),
    Age INT,
    Salary DECIMAL(10,2),
    City VARCHAR(50)
);

INSERT INTO Employees
(EmployeeID, EmployeeName, Department, Age, Salary, City)
VALUES
(101, 'Rahul Sharma', 'IT', 28, 65000, 'Mohali'),
(102, 'Priya Verma', 'HR', 35, 55000, 'Chandigarh'),
(103, 'Amit Kumar', 'Finance', 42, 75000, 'Delhi'),
(104, 'Neha Singh', 'IT', 30, 80000, 'Mohali'),
(105, 'Rohit Gupta', 'Marketing', 45, 60000, 'Panchkula'),
(106, 'Anjali Mehta', 'HR', 29, 48000, 'Delhi'),
(107, 'Vikas Yadav', 'Finance', 38, 70000, 'Mohali'),
(108, 'Pooja Sharma', 'IT', 41, 90000, 'Chandigarh'),
(109, 'Karan Malhotra', 'Marketing', 32, 52000, 'Delhi'),
(110, 'Simran Kaur', 'HR', 43, 68000, 'Mohali'),
(111, 'Deepak Verma', 'Finance', 27, 58000, 'Chandigarh'),
(112, 'Riya Kapoor', 'IT', 36, 75000, 'Delhi'),
(113, 'Manish Jain', 'Marketing', 48, 85000, 'Mohali'),
(114, 'Kavita Rao', 'HR', 39, 62000, 'Panchkula'),
(115, 'Arjun Patel', 'Finance', 31, 65000, 'Delhi'),
(116, 'Sneha Das', 'IT', 26, 55000, 'Mohali'),
(117, 'Mohit Bansal', 'Marketing', 44, 72000, 'Chandigarh'),
(118, 'Divya Nair', 'HR', 33, 75000, 'Delhi'),
(119, 'Sandeep Gill', 'Finance', 52, 95000, 'Mohali'),
(120, 'Tanya Roy', 'IT', 40, 70000, 'Panchkula'),
(121, 'Nitin Saini', 'Marketing', 29, 60000, 'Delhi'),
(122, 'Meena Joshi', 'HR', 46, 80000, 'Mohali'),
(123, 'Akash Thakur', 'Finance', 34, 85000, 'Chandigarh'),
(124, 'Ishita Bose', 'IT', 37, 65000, 'Delhi'),
(125, 'Varun Khanna', 'Marketing', 41, 75000, 'Mohali');

select *  from Employees;

#Q1.Display all employee names, departments, 
-- and salaries along with the average salary of all employees using `AVG() OVER()`.
SELECT
    EmployeeName,
    Department,
    Salary,
    AVG(Salary) OVER() AS AverageSalary
FROM Employees;

#Q2.Display employee names, departments, and salaries 
-- along with the total salary of all employees using `SUM() OVER()`.
SELECT
    EmployeeName,
    Department,
    Salary,
    SUM(Salary) OVER() AS TotalSalary
FROM Employees;

#Q3.Calculate the average salary department-wise using `AVG() OVER(PARTITION BY Department)`.
SELECT
    EmployeeName,
    Department,
    Salary,
    AVG(Salary) OVER(
        PARTITION BY Department
    ) AS DepartmentAverageSalary
FROM Employees;

#Q4.Assign a rank to all employees based on their salary in descending order 
-- using `RANK() OVER(ORDER BY Salary DESC)`.
SELECT
    EmployeeName,
    Department,
    Salary,
    RANK() OVER(
        ORDER BY Salary DESC
    ) AS SalaryRank
FROM Employees;

#Q5.Assign a separate salary rank to employees within each department 
-- using `RANK() OVER(PARTITION BY Department ORDER BY Salary DESC)`.
SELECT
    EmployeeName,
    Department,
    Salary,
    RANK() OVER(
        PARTITION BY Department
        ORDER BY Salary DESC
    ) AS DepartmentSalaryRank
FROM Employees;

#Q6.Employee Details View
CREATE VIEW EmployeeDetails AS
SELECT
    EmployeeID,
    EmployeeName,
    Department,
    City
FROM Employees;

SELECT * FROM EmployeeDetails;

#Q7.High Salary View
CREATE VIEW HighSalaryEmployees AS
SELECT *
FROM Employees
WHERE Salary > 50000;

SELECT * FROM HighSalaryEmployees;

#Q8.Department View
CREATE VIEW DepartmentEmployees AS
SELECT
    EmployeeName,
    Department,
    Salary
FROM Employees;
select * from DepartmentEmployees;

#Q9.Senior Employees View
CREATE VIEW SeniorEmployees AS
SELECT *
FROM Employees
WHERE Age > 40;
SELECT * FROM SeniorEmployees;

#Q10.Top Salary View
CREATE VIEW TopSalaryEmployees AS
SELECT
    EmployeeID,
    EmployeeName,
    Department,
    Salary
FROM Employees
WHERE Salary > 70000;
SELECT * FROM TopSalaryEmployees;


