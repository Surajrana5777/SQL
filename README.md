# SQL Practice

A collection of beginner SQL practice queries using a MySQL employee database.

## Contents

- [`Assignment 1 Sql.sql`](Assignment%201%20Sql.sql) - creates the `companydb` database, adds an `Employees` table, inserts 30 records, and provides 20 query exercises.
- [`Assignment2 SQL.sql`](Assignment2%20SQL.sql) - creates the `mydb` database, adds an `Employees` table, inserts 25 records, and provides 20 aggregate, string, sorting, and grouping exercises.
- [`Assignment_1_Photos/`](Assignment_1_Photos/) - screenshots associated with Assignment 1.
- [`Assignment_2_Photos/`](Assignment_2_Photos/) - screenshots associated with Assignment 2.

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
