# SQL Practice

A collection of beginner SQL practice queries using a MySQL employee database.

## Contents

- `Assignment 1 Sql.sql` - creates the `companydb` database, adds an `Employees` table, inserts 30 records, and provides 20 query exercises.
- `Assignment_1_Photos/` - screenshots associated with the assignment.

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
