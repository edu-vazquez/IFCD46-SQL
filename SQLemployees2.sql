UPDATE employees
	SET salary = salary * 1.1
WHERE department_id = (SELECT department_id FROM departments WHERE department_name = 'IT')

SELECT first_name + ' cobra ' + CAST(salary AS varchar(10)) AS name_and_salary
FROM employees;

SELECT first_name + ' con telefono: ' + CAST(phone_number AS varchar(10)) AS name_and_telefone
FROM employees

--OPCION 1
SELECT first_name + ' (' + CAST(phone_number AS varchar(10))  + ' )' AS name_and_telefone
FROM employees
WHERE phone_number IS NOT NULL

UNION ALL

SELECT first_name AS name_and_telefone
FROM employees
WHERE phone_number IS NULL

--OPCION 2
SELECT first_name + CASE 
						WHEN phone_number IS NOT NULL 
							THEN ' (' + CAST(phone_number AS varchar(20))  + ')'
						ELSE '' 
					END AS name_and_telefone
FROM employees

--num emps por depto 
SELECT departments.department_name, COUNT(*)
FROM employees
INNER JOIN departments
	ON employees.department_id = departments.department_id
GROUP BY departments.department_name, departments.department_id

-- num de empleados por ciudad
SELECT locations.city, COUNT(*)
FROM employees
INNER JOIN departments
	ON employees.department_id = departments.department_id
INNER JOIN locations
	ON departments.location_id = locations.location_id
GROUP BY locations.city

-- num de deps donde hay mas de 3 empleados
SELECT 
    d.department_name Departamento, 
    COUNT(*) CantEmpleados
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.department_id
GROUP BY d.department_name
HAVING COUNT(*) > 3

-- num de emps para departamentos cuyo nombre empieza son S
SELECT 
    d.department_name Departamento, 
    COUNT(*) CantEmpleados
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.department_id
GROUP BY d.department_name
HAVING d.department_name LIKE 'S%'
