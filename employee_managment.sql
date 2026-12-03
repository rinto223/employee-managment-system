CREATE DATABASE employee_management;

USE employee_management;
CREATE TABLE departments (department_id INT PRIMARY KEY AUTO_INCREMENT,department_name VARCHAR(50) NOT NULL,location VARCHAR(50));
CREATE TABLE employees (employee_id INT PRIMARY KEY AUTO_INCREMENT,first_name VARCHAR(50) NOT NULL,last_name VARCHAR(50),email VARCHAR(100),salary DECIMAL(10,2),hire_date DATE,department_id INT,FOREIGN KEY (department_id)
REFERENCES departments(department_id));
INSERT INTO departments (department_name, location)VALUES('HR', 'Trivandrum'),('IT', 'Kochi'),('Finance', 'Calicut'),('Marketing', 'Trivandrum'),('Sales', 'Kochi');
INSERT INTO employees
(first_name, last_name, email, salary, hire_date, department_id)
VALUES
('Arun', 'Kumar', 'arun@gmail.com', 30000, '2024-01-10', 1),
('Rahul', 'Raj', 'rahul@gmail.com', 35000, '2024-02-15', 2),
('Akhil', 'Das', 'akhil@gmail.com', 40000, '2024-03-20', 3),
('Anu', 'Thomas', 'anu@gmail.com', 32000, '2024-04-05', 4),
('Vishnu', 'Mohan', 'vishnu@gmail.com', 45000, '2024-05-12', 5);
select * from employees;
SELECT employees.employee_id,employees.first_name,employees.last_name,employees.salary,departments.department_name FROM employees INNER JOIN departments ON employees. department_id = departments.department_id;
SELECT
    employees.first_name,
    departments.department_name
FROM employees
LEFT JOIN departments
ON employees.department_id = departments.department_id;
update employees set salary =40000 where employee_id=2;
select * from employees where employee_id=2;
delete from employees where employee_id=5;
select count(*) as total_employees from employees;
select avg(salary) as average_salary from employees;
SELECT department_id, COUNT(*) AS total_employees
FROM employees
GROUP BY department_id;
select * from employees order by salary desc;
SELECT department_id, AVG(salary)
FROM employees
GROUP BY department_id
HAVING AVG(salary) > 35000;
SELECT *FROM employees WHERE salary > (SELECT AVG(salary)FROM employees);
SELECT first_name,salary,CASE WHEN salary >= 40000 THEN 'High Salary' WHEN salary >= 30000 THEN 'Medium Salary'ELSE 'Low Salary'END AS salary_category FROM employees;
select sum(salary) as total_salary from employees;
select max(salary) as highest_salary from employees;
select min(salary) as lowest_salary from employees;