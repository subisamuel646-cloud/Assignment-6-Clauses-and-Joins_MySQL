# Assignment-6-Clauses-and-Joins_MySQL
Assignment 6: Clauses and Joins_MySQL
Instructions:
★ Continue from the previous assignment (database & table creation with constraints).
★ Use the provided DML insert codes to populate the tables from here: Employee Data
★ Execute the queries in this assignment after inserting the data.

Sol: use Employee;
---> INSERT INTO departments_info (Department_id, department_name) VALUES
(1, 'Software Development'),....;
---> INSERT INTO locations (location) VALUES
('Chennai'),....;
----> INSERT INTO employees (employee_id, employee_name, gender, age, hire_date, designation, department_id, location_id, salary) VALUES
(5001, 'Vihaan Singh', 'M', 27, '2015-01-20', 'Data Analyst', 3, 4, 60000),...;

1. Distinct Values:
⦿ a query to retrieve distinct salaries from the Employees table.

Sol: select distinct salary from employees;

2. Alias (AS):
⦿ Provide aliases for the "age" and "salary" columns as "Employee_Age" and "Employee_Salary", respectively.

Sol: select employee_id, employee_name, gender, age as employee_age, hire_date, designation, department_id, location_id, salary as employee_salary from employees;

3. Where Clause & Operators:
⦿ Retrieve employees with a salary greater than ₹50000 and hired before 2016-01-01.

Sol: select * from employees where salary > "50000" and hire_date < "2016-01-01";

⦿ Find the employee whose designation is missing and fill it with "Data Scientist".

Sol: SELECT * FROM Employees WHERE designation IS NULL OR designation = '';
UPDATE Employees SET designation = 'Data Scientist' WHERE designation IS NULL OR designation = '';

NOTE: Prefrences ---> SQL Editor --> Uncheck Safe Updates --> oK ---> Reconnect (To update or delete without a key)


Sorting and Grouping Data:
1. ORDER BY:
⦿ Find employees sorted by department ID in ascending order and salary in descending order.

Sol: SELECT * FROM Employees order by department_id , salary desc;

2. LIMIT:
⦿ Display the first 5 employees hired in the year 2018

Sol: select * from Employees where year(hire_date) = 2018 limit 5;

3. Aggregate Functions:
⦿ Calculate the sum of all salaries in the Finance department.

Sol: select sum(salary) as total_finance_Salary from Employees where Department_id = 7;

NOTE: We used above sql query as we found that department_id = 7 is "finance". If we doesnot know which department id is finance we can use join and rewrite the query as below

SELECT SUM(e.salary) AS total_finance_salary FROM Employees e
JOIN departments_info d ON e.department_id = d.department_id
WHERE d.department_name = 'Finance';

⦿ Find the minimum age among all employees.

Sol: select min(age) as Minimum_Age from Employees;

4. GROUP BY:
⦿ List the maximum salary for each location.

Sol: select location_id, max(salary) as maximum_salary from Employees group by location_id;

NOTE: Wrote above sql query as location_id is available in Employees table. If we want to group by location meaning location name, in an understandable format we can use join between Employees and Location as below

SELECT l.location , max(e.salary) AS maximum_salary FROM Employees e
JOIN locations l ON e.location_id = l.location_id
group by  l.location_id;


⦿ Calculate the average salary for each designation containing the word 'Analyst'.

Sol: SELECT designation, AVG(salary) AS average_salary FROM employees WHERE designation LIKE '%Analyst%' GROUP BY designation;

5. HAVING:
⦿ Find departments with less than 3 employees.

Sol: SELECT department_id, COUNT(*) AS employee_count FROM employees GROUP BY department_id HAVING COUNT(*) < 3;

NOTE: Wrote above sql query as department_id is available in Employees table but we cannot view the department name. If we want to group by department meaning department name, in an understandable format we can use join between Employees and Departments_info as below

SELECT d.department_name, COUNT(e.employee_id) AS employee_count FROM department d
LEFT JOIN employees e ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
HAVING COUNT(e.employee_id) < 3;

⦿ Find locations with female employees whose average age is below 30.

Sol: SELECT location_id, AVG(age) AS average_female_age FROM employees WHERE gender = 'Female' GROUP BY location_id HAVING AVG(age) < 30;

NOTE: We can rewrite the same query in a more understandable way and better output using joins between locations and Employees

SELECT l.location, AVG(e.age) AS average_female_age
FROM employees e
JOIN locations l ON e.location_id = l.location_id WHERE e.gender = 'Female' GROUP BY l.location HAVING AVG(e.age) < 30;

Joins:
1. Inner Join:
⦿ List employee names, their designations, and department names where employees are assigned to a department.

Sol: SELECT e.employee_name, e.designation, d.department_name FROM employees e
INNER JOIN departments_info d ON e.department_id = d.department_id;

2. Left Join:
⦿ List all departments along with the total number of employees in each department, including departments with no employees.

Sol: SELECT d.department_name, COUNT(e.employee_id) AS total_employees FROM departments_info d
LEFT JOIN employees e ON d.department_id = e.department_id GROUP BY d.department_id, d.department_name;

----To show all departments with no employees we need to use left join with first table as Departments_info then join with employees

3. Right Join:
⦿ Display all locations along with the names of employees assigned to each location. If no employees are assigned to a location, display NULL for employee name.

Sol: SELECT l.location, e.employee_name FROM employees e
RIGHT JOIN locations l ON e.location_id = l.location_id;
