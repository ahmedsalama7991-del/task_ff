create Database companyDB
go
create schema sales
go
CREATE SEQUENCE Sales.EmpSeq
START WITH 1
INCREMENT BY 1;
GO

CREATE TABLE Sales.employees
(
    employee_id INT PRIMARY KEY DEFAULT (NEXT VALUE FOR Sales.EmpSeq),
    first_name VARCHAR(20),
    last_name VARCHAR(20),
    salary DECIMAL(10,2)
)
ALTER TABLE Sales.employees
ADD hire_date DATE

SELECT *
FROM Sales.employees;

select first_name,last_name
from  Sales.employees;

select CONCAT (first_name,'',last_name)As [full name]
from  Sales.employees;

select AVG (salary) AS AverageSalary
from  Sales.employees;

SELECT *
FROM Sales.employees
WHERE salary > 50000;

SELECT *
FROM Sales.employees
WHERE YEAR(hire_date) = 2020

SELECT *
FROM Sales.employees
WHERE last_name LIKE 'S%'

SELECT TOP 10 *
FROM Sales.employees
ORDER BY salary DESC;

SELECT *
FROM Sales.employees
WHERE salary BETWEEN 40000 AND 60000;

SELECT *
FROM Sales.employees
WHERE first_name LIKE '%man%'
   OR last_name LIKE '%man%';

   SELECT *
FROM Sales.employees
WHERE hire_date IS NULL;

SELECT *
FROM Sales.employees
WHERE salary IN (40000, 45000, 50000)

SELECT *
FROM Sales.employees
WHERE hire_date BETWEEN '2020-01-01' AND '2021-01-01'

SELECT *
FROM Sales.employees
ORDER BY salary DESC;

SELECT TOP 5 *
FROM Sales.employees
ORDER BY last_name ASC;

SELECT *
FROM Sales.employees
WHERE salary > 55000
AND YEAR(hire_date) = 2020

SELECT *
FROM Sales.employees
WHERE first_name = 'John'
OR first_name = 'Jane';

SELECT *
FROM Sales.employees
WHERE salary <= 55000
AND hire_date > '2022-01-01';

SELECT *
FROM Sales.employees
WHERE salary > (
    SELECT AVG(salary)
    FROM Sales.employees
);

SELECT *
FROM Sales.employees
ORDER BY salary DESC
OFFSET 2 ROWS
FETCH NEXT 5 ROWS ONLY;

SELECT *
FROM Sales.employees
WHERE hire_date > '2021-01-01'
ORDER BY first_name ASC

SELECT *
FROM Sales.employees
WHERE salary > 50000
AND last_name NOT LIKE 'A%';

SELECT *
FROM Sales.employees
WHERE salary IS NOT NULL;

SELECT *
FROM Sales.employees
WHERE (
    first_name LIKE '%e%'
    OR first_name LIKE '%i%'
    OR last_name LIKE '%e%'
    OR last_name LIKE '%i%'
)
AND salary > 45000;

CREATE TABLE Sales.departments
(
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50),
    manager_id INT REFERENCES Sales.employees(employee_id)
);
 
 ALTER TABLE Sales.employees
ADD department_id INT REFERENCES Sales.departments(department_id);

SELECT
    employees.first_name,
    employees.last_name,
    departments.department_name
FROM Sales.employees
INNER JOIN Sales.departments
ON employees.department_id = departments.department_id;

SELECT employees.*
FROM Sales.employees
LEFT JOIN Sales.departments
ON employees.department_id = departments.department_id
WHERE departments.department_id IS NULL;