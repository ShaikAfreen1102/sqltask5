USE sqltask;
CREATE TABLE employees_task_5 (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    age INT
);
INSERT INTO employees_task_5 (name, department, salary, age) VALUES
('Afreen', 'IT', 60000, 22),
('Maahi', 'HR', 45000, 25),
('Nandhini', 'IT', 70000, 28),
('Nikki', 'Finance', 55000, 30),
('Parushni', 'HR', 48000, 26);

-- Arithmetic operations
SELECT name, salary * 12 AS annual_salary, age % 2 AS age_remainder FROM employees_task_5;

-- Aggregate functions
SELECT COUNT(*) AS total_employees, SUM(salary) AS total_monthly_salary, MAX(age) AS max_age FROM employees_task_5;

-- Combined calculations
SELECT SUM(salary * 12) AS total_annual_salary_cost FROM employees_task_5;

-- Grouping and filtering(HAVING)
SELECT department, COUNT(*) AS employee_count, AVG(salary) AS avg_salary
FROM employees_task_5
GROUP BY department
HAVING AVG(salary) > 50000;