
-- 40 emps: 3 sin dept, 37 con dept
-- 13 depts: 2 sin emps, 11 con emps

-- first_name, department_name, con:
-- . INNER JOIN: 37
SELECT first_name, department_name 
FROM employees e
INNER JOIN departments d
	ON e.department_id=d.department_id

-- . LEFT JOIN: 40
SELECT first_name, department_name 
FROM employees e
LEFT JOIN departments d
	ON e.department_id=d.department_id

-- . RIGHT JOIN: 39
SELECT first_name, department_name 
FROM employees e
RIGHT JOIN departments d
	ON e.department_id=d.department_id

-- . FULL JOIN: 42
SELECT first_name, department_name 
FROM employees e
FULL JOIN departments d
	ON e.department_id=d.department_id

