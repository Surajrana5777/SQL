# SQL Practice

A collection of beginner SQL practice queries using a MySQL employee database.

## Contents

- [`Assignment 1 Sql.sql`](Assignment%201%20Sql.sql) - creates the `companydb` database, adds an `Employees` table, inserts 30 records, and provides 20 query exercises.
- [`Assignment2 SQL.sql`](Assignment2%20SQL.sql) - creates the `mydb` database, adds an `Employees` table, inserts 25 records, and provides 20 aggregate, string, sorting, and grouping exercises.
- [`Assignment3 SQL.sql`](Assignment3%20SQL.sql) - creates the `Employees2` table in `mydb`, inserts 20 records, and provides 15 aggregate, date, sorting, and grouping exercises.
- [`Assignment4 SQL.sql`](Assignment4%20SQL.sql) - creates the `Schooldb` database with `Students` and `Courses` tables and provides 10 JOIN exercises.
- [`Assignment5 SQL.sql`](Assignment5%20SQL.sql) - creates the `MyCompanyDB` database with an `Employees` table and provides 10 `CASE` and CTE exercises.
- [`Assignment6 SQL.sql`](Assignment6%20SQL.sql) - creates the `SQL_Window_Assignment` database with an `Employees` table and provides SQL window-function and view exercises.
- [`Assignment7 SQL.sql`](Assignment7%20SQL.sql) - creates the `InstituteDB` database and demonstrates student record insertion, updates, and deletion.
- [`Assignment_1_Photos/`](Assignment_1_Photos/) - screenshots associated with Assignment 1.
- [`Assignment_2_Photos/`](Assignment_2_Photos/) - screenshots associated with Assignment 2.
- [`Assignment_3_Photos/`](Assignment_3_Photos/) - screenshots associated with Assignment 3.
- [`Assignment_4_Photos/`](Assignment_4_Photos/) - screenshots associated with Assignment 4.
- [`Assignment_5_Photos/`](Assignment_5_Photos/) - screenshots associated with Assignment 5.
- [`Assignment_6_Photos/`](Assignment_6_Photos/) - screenshots associated with Assignment 6.
- [`Assignment_7_Photos/`](Assignment_7_Photos/) - screenshots associated with Assignment 7.

## Database Setup

The assignment uses MySQL. Create and populate the database by running:

```bash
mysql -u <username> -p < "Assignment 1 Sql.sql"
```

You can also open the SQL file in MySQL Workbench or another MySQL client and execute it.

## Employee Table

The `companydb` database contains an `Employees` table with the following columns:

| Column | Type | Description |
| --- | --- | --- |
| `Emp_id` | `INT` | Employee identifier |
| `Emp_name` | `VARCHAR(50)` | Employee name |
| `Department` | `VARCHAR(30)` | Department name |
| `City` | `VARCHAR(30)` | City of employment |
| `Salary` | `INT` | Monthly salary |
| `Age` | `INT` | Employee age |
| `Gender` | `VARCHAR(10)` | Employee gender |
| `Experience` | `INT` | Years of experience |

## Topics Practiced

- Creating databases and tables
- Inserting multiple records
- Selecting columns and all records
- Filtering with `WHERE`
- Combining conditions with `AND`, `OR`, and `NOT`
- Filtering lists with `IN` and `NOT IN`
- Pattern matching with `LIKE`
- Filtering ranges with `BETWEEN`
- Creating column aliases with `AS`

## Example Queries

Display employees with a salary greater than 30,000:

```sql
SELECT *
FROM Employees
WHERE Salary > 30000;
```

Display IT employees and rename the selected columns:

```sql
SELECT Emp_name AS Employee_Name,
       Department,
       Salary AS Employee_Salary
FROM Employees
WHERE Department = 'IT';
```

### Assignment 1 Screenshots

| Screenshot | Screenshot |
| --- | --- |
| ![Assignment 1 screenshot 1](Assignment_1_Photos/Screenshot%202026-12-18%20204852.png) | ![Assignment 1 screenshot 2](Assignment_1_Photos/Screenshot%202026-12-18%20205319.png) |

## Assignment 2

Assignment 2 uses the `mydb` database and an `Employees` table containing 25 employee records.

### Employee Table

| Column | Type | Description |
| --- | --- | --- |
| `EmployeeID` | `INT` | Primary key for each employee |
| `EmployeeName` | `VARCHAR(50)` | Employee name |
| `Department` | `VARCHAR(30)` | Department name |
| `City` | `VARCHAR(30)` | City of employment |
| `Salary` | `DECIMAL(10,2)` | Employee salary |
| `Age` | `INT` | Employee age |
| `Email` | `VARCHAR(100)` | Employee email address |

### Topics Practiced

- Sorting records with `ORDER BY`
- Calculating totals with `SUM()`
- Finding minimum and maximum values with `MIN()` and `MAX()`
- Converting text with `UPPER()` and `LOWER()`
- Limiting result sets with `LIMIT`
- Counting records and values with `COUNT()`
- Returning unique values with `DISTINCT`
- Measuring text length with `LENGTH()`
- Combining text with `CONCAT()`
- Replacing text with `REPLACE()`
- Removing whitespace with `TRIM()`
- Rounding numeric values with `ROUND()`
- Creating aliases with `AS`
- Grouping records with `GROUP BY`

### Example Queries

Sort employees from the highest to lowest salary:

```sql
SELECT *
FROM Employees
ORDER BY Salary DESC;
```

Find the total salary paid in each department:

```sql
SELECT Department,
       SUM(Salary) AS Total_Salary
FROM Employees
GROUP BY Department;
```

### Assignment 2 Screenshots

| Screenshot | Screenshot |
| --- | --- |
| ![Assignment 2 screenshot 1](Assignment_2_Photos/Screenshot%202026-12-21%20112930.png) | ![Assignment 2 screenshot 2](Assignment_2_Photos/Screenshot%202026-12-21%20113307.png) |
| ![Assignment 2 screenshot 3](Assignment_2_Photos/Screenshot%202026-12-21%20114054.png) | ![Assignment 2 screenshot 4](Assignment_2_Photos/Screenshot%202026-12-21%20114356.png) |
| ![Assignment 2 screenshot 5](Assignment_2_Photos/Screenshot%202026-12-21%20114949.png) | ![Assignment 2 screenshot 6](Assignment_2_Photos/Screenshot%202026-12-21%20115208.png) |
| ![Assignment 2 screenshot 7](Assignment_2_Photos/Screenshot%202026-12-21%20115353.png) | ![Assignment 2 screenshot 8](Assignment_2_Photos/Screenshot%202026-12-21%20115541.png) |
| ![Assignment 2 screenshot 9](Assignment_2_Photos/Screenshot%202026-12-21%20115927.png) | ![Assignment 2 screenshot 10](Assignment_2_Photos/Screenshot%202026-12-21%20120408.png) |
| ![Assignment 2 screenshot 11](Assignment_2_Photos/Screenshot%202026-12-21%20121142.png) | ![Assignment 2 screenshot 12](Assignment_2_Photos/Screenshot%202026-12-21%20121525.png) |
| ![Assignment 2 screenshot 13](Assignment_2_Photos/Screenshot%202026-12-21%20121745.png) | ![Assignment 2 screenshot 14](Assignment_2_Photos/Screenshot%202026-12-21%20121943.png) |
| ![Assignment 2 screenshot 15](Assignment_2_Photos/Screenshot%202026-12-21%20122152.png) | ![Assignment 2 screenshot 16](Assignment_2_Photos/Screenshot%202026-12-21%20123338.png) |
| ![Assignment 2 screenshot 17](Assignment_2_Photos/Screenshot%202026-12-21%20123621.png) | ![Assignment 2 screenshot 18](Assignment_2_Photos/Screenshot%202026-12-21%20124221.png) |

## Assignment 3

Assignment 3 uses the `mydb` database and an `Employees2` table containing 20 employee records.

### Employee Table

| Column | Type | Description |
| --- | --- | --- |
| `Employeeid` | `INT` | Primary key for each employee |
| `Employeename` | `VARCHAR(50)` | Employee name |
| `Department` | `VARCHAR(30)` | Department name |
| `Salary` | `DECIMAL(10,2)` | Employee salary |
| `Joining_date` | `DATE` | Employee joining date |
| `Date_of_birth` | `DATE` | Employee date of birth |
| `City` | `VARCHAR(30)` | City of employment |
| `Bonus` | `DECIMAL(10,2)` | Employee bonus; may be `NULL` |

### Topics Practiced

- Calculating department totals and averages with `SUM()` and `AVG()`
- Counting department employees with `COUNT()`
- Finding department salaries with `MIN()` and `MAX()`
- Sorting records with `ORDER BY`
- Working with dates using `YEAR()`, `MONTH()`, `CURDATE()`, and `DATEDIFF()`
- Rounding values with `FLOOR()` and `CEIL()`
- Filtering `NULL` and non-`NULL` values
- Grouping and sorting aggregated results with `GROUP BY` and `ORDER BY`

### Example Queries

Find the average salary in each department:

```sql
SELECT Department,
       AVG(Salary) AS Average_Salary
FROM Employees2
GROUP BY Department;
```

Calculate how many days each employee has worked:

```sql
SELECT Employeename,
       DATEDIFF(CURDATE(), Joining_date) AS Working_days
FROM Employees2;
```

### Assignment 3 Screenshots

| Screenshot | Screenshot |
| --- | --- |
| ![Assignment 3 screenshot 1](Assignment_3_Photos/Screenshot%202026-12-22%20113101.png) | ![Assignment 3 screenshot 2](Assignment_3_Photos/Screenshot%202026-12-22%20113515.png) |
| ![Assignment 3 screenshot 3](Assignment_3_Photos/Screenshot%202026-12-22%20114420.png) | ![Assignment 3 screenshot 4](Assignment_3_Photos/Screenshot%202026-12-22%20115152.png) |
| ![Assignment 3 screenshot 5](Assignment_3_Photos/Screenshot%202026-12-22%20115840.png) | ![Assignment 3 screenshot 6](Assignment_3_Photos/Screenshot%202026-12-22%20120212.png) |
| ![Assignment 3 screenshot 7](Assignment_3_Photos/Screenshot%202026-12-22%20120958.png) | ![Assignment 3 screenshot 8](Assignment_3_Photos/Screenshot%202026-12-22%20121354.png) |
| ![Assignment 3 screenshot 9](Assignment_3_Photos/Screenshot%202026-12-22%20121520.png) | ![Assignment 3 screenshot 10](Assignment_3_Photos/Screenshot%202026-12-22%20123609.png) |
| ![Assignment 3 screenshot 11](Assignment_3_Photos/Screenshot%202026-12-22%20123915.png) | ![Assignment 3 screenshot 12](Assignment_3_Photos/Screenshot%202026-12-22%20130132.png) |
| ![Assignment 3 screenshot 13](Assignment_3_Photos/Screenshot%202026-12-22%20130515.png) | ![Assignment 3 screenshot 14](Assignment_3_Photos/Screenshot%202026-12-22%20130643.png) |
| ![Assignment 3 screenshot 15](Assignment_3_Photos/Screenshot%202026-12-22%20131348.png) |

## Assignment 4

Assignment 4 uses the `Schooldb` database and contains `Students` and `Courses` tables.

### Student Table

| Column | Type | Description |
| --- | --- | --- |
| `Student_id` | `INT` | Primary key for each student |
| `Student_name` | `VARCHAR(30)` | Student name |
| `City` | `VARCHAR(30)` | Student city |
| `Course_id` | `INT` | ID of the course selected by the student; may be `NULL` |

### Course Table

| Column | Type | Description |
| --- | --- | --- |
| `CourseID` | `INT` | Primary key for each course |
| `CourseName` | `VARCHAR(50)` | Course name |
| `Fees` | `INT` | Course fee |

### Topics Practiced

- Joining tables with `INNER JOIN`
- Returning unmatched rows with `LEFT JOIN`
- Returning unmatched courses with `RIGHT JOIN`
- Selecting student and course details
- Finding students without courses using `LEFT JOIN` and `IS NULL`
- Finding courses without students using `RIGHT JOIN` and `IS NULL`

### Example Queries

Display student names along with their course names:

```sql
SELECT Students.Student_name,
       Courses.CourseName
FROM Students
INNER JOIN Courses
ON Students.Course_id = Courses.CourseID;
```

Find students who have not enrolled in a course:

```sql
SELECT Students.Student_id,
       Students.Student_name,
       Courses.CourseName
FROM Students
LEFT JOIN Courses
ON Students.Course_id = Courses.CourseID
WHERE Courses.CourseID IS NULL;
```

### Assignment 4 Screenshots

| Screenshot | Screenshot |
| --- | --- |
| ![Assignment 4 screenshot 1](Assignment_4_Photos/Screenshot%202026-12-23%20115524.png) | ![Assignment 4 screenshot 2](Assignment_4_Photos/Screenshot%202026-12-23%20120906.png) |
| ![Assignment 4 screenshot 3](Assignment_4_Photos/Screenshot%202026-12-23%20121341.png) | ![Assignment 4 screenshot 4](Assignment_4_Photos/Screenshot%202026-12-23%20211245.png) |
| ![Assignment 4 screenshot 5](Assignment_4_Photos/Screenshot%202026-12-23%20212106.png) | ![Assignment 4 screenshot 6](Assignment_4_Photos/Screenshot%202026-12-23%20213033.png) |
| ![Assignment 4 screenshot 7](Assignment_4_Photos/Screenshot%202026-12-23%20213518.png) | ![Assignment 4 screenshot 8](Assignment_4_Photos/Screenshot%202026-12-23%20213541.png) |

## Assignment 5

Assignment 5 uses the `MyCompanyDB` database and an `Employees` table containing 20 employee records.

### Employee Table

| Column | Type | Description |
| --- | --- | --- |
| `EmployeeID` | `INT` | Primary key for each employee |
| `EmployeeName` | `VARCHAR(50)` | Employee name |
| `Department` | `VARCHAR(30)` | Employee department |
| `Salary` | `INT` | Employee salary |
| `Age` | `INT` | Employee age |
| `City` | `VARCHAR(30)` | Employee city |
| `JoiningDate` | `DATE` | Employee joining date |

### Topics Practiced

- Categorizing values with `CASE`
- Assigning salary ranges and salary categories
- Classifying employees by age
- Mapping departments to descriptive labels
- Creating bonus and performance categories
- Defining common table expressions with `WITH`
- Filtering and grouping records inside CTEs
- Selecting the highest-paid employees with `ORDER BY` and `LIMIT`

### Example Queries

Categorize employees according to their salary:

```sql
SELECT EmployeeName,
       Salary,
       CASE
           WHEN Salary > 50000 THEN 'High Salary'
           WHEN Salary BETWEEN 30000 AND 50000 THEN 'Medium Salary'
           ELSE 'Low Salary'
       END AS Salary_Category
FROM Employees;
```

Create a CTE that returns employees earning more than 50,000:

```sql
WITH HighSalary AS (
    SELECT *
    FROM Employees
    WHERE Salary > 50000
)
SELECT *
FROM HighSalary;
```

### Assignment 5 Screenshots

| Screenshot | Screenshot |
| --- | --- |
| ![Assignment 5 screenshot 1](Assignment_5_Photos/Screenshot%202026-12-28%20104332.png) | ![Assignment 5 screenshot 2](Assignment_5_Photos/Screenshot%202026-12-28%20104455.png) |
| ![Assignment 5 screenshot 3](Assignment_5_Photos/Screenshot%202026-12-28%20104715.png) | ![Assignment 5 screenshot 4](Assignment_5_Photos/Screenshot%202026-12-28%20104819.png) |

## Assignment 6

Assignment 6 uses the `SQL_Window_Assignment` database and an `Employees` table containing 25 employee records.

### Employee Table

| Column | Type | Description |
| --- | --- | --- |
| `EmployeeID` | `INT` | Primary key for each employee |
| `EmployeeName` | `VARCHAR(100)` | Employee name |
| `Department` | `VARCHAR(50)` | Employee department |
| `Age` | `INT` | Employee age |
| `Salary` | `DECIMAL(10,2)` | Employee salary |
| `City` | `VARCHAR(50)` | Employee city |

### Topics Practiced

- Calculating values across result sets with `AVG() OVER()` and `SUM() OVER()`
- Calculating department averages with `AVG() OVER(PARTITION BY Department)`
- Ranking employees with `RANK() OVER(ORDER BY Salary DESC)`
- Creating department-specific salary ranks with `RANK() OVER(PARTITION BY Department ORDER BY Salary DESC)`
- Creating views with `CREATE VIEW`
- Filtering view data using `WHERE`
- Selecting data from views

### Example Queries

Display each employee's department and salary along with the average salary for that department:

```sql
SELECT
    EmployeeName,
    Department,
    Salary,
    AVG(Salary) OVER(
        PARTITION BY Department
    ) AS DepartmentAverageSalary
FROM Employees;
```

Create a view containing employees older than 40:

```sql
CREATE VIEW SeniorEmployees AS
SELECT *
FROM Employees
WHERE Age > 40;

SELECT * FROM SeniorEmployees;
```

### Assignment 6 Screenshots

| Screenshot | Screenshot |
| --- | --- |
| ![Assignment 6 screenshot 1](Assignment_6_Photos/Screenshot%202026-12-29%20105100.png) | ![Assignment 6 screenshot 2](Assignment_6_Photos/Screenshot%202026-12-29%20105324.png) |
| ![Assignment 6 screenshot 3](Assignment_6_Photos/Screenshot%202026-12-29%20105633.png) | ![Assignment 6 screenshot 4](Assignment_6_Photos/Screenshot%202026-12-29%20105814.png) |
| ![Assignment 6 screenshot 5](Assignment_6_Photos/Screenshot%202026-12-29%20110823.png) |  |

## Assignment 7

Assignment 7 uses the `InstituteDB` database and a `Students` table for practicing record insertion and modification.

### Student Table

| Column | Type | Description |
| --- | --- | --- |
| `StudentID` | `INT` | Primary key for each student |
| `StudentName` | `VARCHAR(100)` | Student name |
| `Age` | `INT` | Student age |
| `Course` | `VARCHAR(100)` | Course selected by the student |
| `City` | `VARCHAR(50)` | Student city |
| `Fees` | `DECIMAL(10,2)` | Course fee |

### Topics Practiced

- Creating databases with `CREATE DATABASE`
- Selecting a database with `USE`
- Creating a primary-key table with `CREATE TABLE`
- Inserting single and multiple records with `INSERT INTO`
- Displaying records with `SELECT`
- Updating column values with `UPDATE`
- Applying percentage-based fee increases
- Deleting individual and grouped records with `DELETE`
- Verifying changes after insert, update, and delete operations

### Example Queries

Insert a single student record:

```sql
INSERT INTO Students
(StudentID, StudentName, Age, Course, City, Fees)
VALUES
(1, 'Rahul Sharma', 22, 'Python', 'Mohali', 15000);
```

Increase the fees for all Web Development students by 10 percent:

```sql
UPDATE Students
SET Fees = Fees * 1.10
WHERE Course = 'Web Development';
```

Delete all Python course records:

```sql
DELETE FROM Students
WHERE Course = 'Python';
```

### Assignment 7 Screenshots

| Screenshot | Screenshot |
| --- | --- |
| ![Assignment 7 screenshot 1](Assignment_7_Photos/Screenshot%202026-12-29%20113951.png) | ![Assignment 7 screenshot 2](Assignment_7_Photos/Screenshot%202026-12-29%20114134.png) |
| ![Assignment 7 screenshot 3](Assignment_7_Photos/Screenshot%202026-12-29%20114150.png) |  |
