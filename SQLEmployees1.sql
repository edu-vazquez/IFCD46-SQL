-- emps del depts marketing
SELECT * 
FROM employees 
WHERE department_id = 2

-- emps del depts IT cuyo nombre empieza por D

SELECT * 
FROM employees
WHERE department_id = 6 and first_name LIKE 'D%'

-- emps que cobran entre 5000 y 15000
SELECT * 
FROM employees
WHERE salary >= 5000 and salary <= 15000 

-- Emps fichado en 1995
SELECT * 
FROM employees
WHERE hire_date BETWEEN '1995-01-01' AND '1995-12-31';

-- Emps fichado el primer mes de un trimestre
SELECT * 
FROM employees
WHERE MONTH(hire_date) IN (1, 4, 7, 10);

-- Emps fichados hace + de 30 años
SELECT *
FROM employees
WHERE hire_date < DATEADD(YEAR, -30, GETDATE());

-- Emps del depto 'IT' (sin conocer el ID)
SELECT *
FROM employees

SELECT MIN(salary), SUM(salary) 
FROM employees

SELECT COUNT(*) 
FROM employees

SELECT COUNT(salary) 
FROM employees
WHERE salary > 10000

SELECT COUNT(DISTINCT phone_number) 
FROM employees

-- Funciones de agregado:

-- Total de filas con salary NOT NULL
SELECT COUNT(salary) 
FROM employees

-- Num. de emps que trabajan en el dept de 'IT'
SELECT COUNT(*) 
FROM employees
WHERE department_id = ( SELECT department_id FROM departments WHERE department_name = 'IT')

-- Num. de depts con algún emp asignado
SELECT COUNT(DISTINCT department_id)
FROM employees

-- Num. de emps que NO tienen jefe
SELECT COUNT(*) 
FROM employees
WHERE manager_id IS NUll

-- Lista de los emps que cobran el salario más alto
SELECT * 
FROM employees
WHERE salary = (SELECT Max(salary) FROM employees)

-- Lista de emps con su nombbre/apellido y el nombre de su departamento
-- ESTO ES UN JOIN IMPLICITO
SELECT first_name, last_name, department_name
FROM employees, departments
WHERE employees.department_id = departments.department_id

-- Join implicito, explicito

-- Lista de depts con su ciudad
-- JOIN IMPLICITO
SELECT department_name, city
FROM departments, locations
WHERE departments.location_id = locations.location_id

-- JOIN EXPLICITO
SELECT department_name, city
FROM departments 
INNER JOIN locations
	ON departments.location_id = locations.location_id

-- Emps con cargo de manager o que cobren más de 8000
SELECT *
FROM employees
INNER JOIN jobs
	ON employees.job_id = jobs.job_id
WHERE salary >= 8000 or job_title LIKE 'Manager'

-- Nombre de emps y sus hijos (dependents)
SELECT employees.first_name 'Employee First Name', employees.last_name 'Employee Last Name', dependents.first_name 'Dependant First Name', dependents.last_name 'Dependant Last Name'
FROM employees
INNER JOIN dependents
	ON employees.employee_id = dependents.employee_id

-- Lista de los emps que trabajan en Toronto
SELECT *
FROM employees
WHERE department_id = (
						SELECT department_id
						FROM departments
						INNER JOIN locations
							ON departments.location_id = locations.location_id
						WHERE city = 'Toronto'
						)

-- Emps cuyo jefe cobra +10000
SELECT *
FROM employees employee
INNER JOIN employees manager
	ON employee.manager_id = manager.employee_id
WHERE manager.salary > 10000

-- Lista de emps con salario absurdo - 
--   (i.e. fuera de rango de salario, indicado en jobs)

SELECT *
FROM employees
INNER JOIN jobs
	ON employees.job_id = jobs.job_id
where salary < jobs.min_salary and salary > jobs.max_salary


-- #################### INNER LEFT RIGHT FULL JOINS

SELECT * 
FROM employees INNER JOIN departments
ON employees.department_id = departments.department_id

SELECT *
FROM employees LEFT JOIN departments
ON employees.department_id = departments.department_id

SELECT *
FROM employees RIGHT JOIN departments
ON employees.department_id = departments.department_id

SELECT *
FROM employees FULL JOIN departments
ON employees.department_id = departments.department_id