-- 20251103
-- ######################################################
-- ################## FUNCIONES SCALAR ##################
-- ######################################################
CREATE OR ALTER FUNCTION NumDeEmpleados ()
RETURNS INT
AS
BEGIN
    DECLARE @numEmpleados INT

    
    SELECT @numEmpleados = COUNT(*) 
	FROM employees  

    RETURN @numEmpleados
END

SELECT dbo.NumDeEmpleados() 

-- 1- Num. de emps de UN dept concreto (por su id)
CREATE OR ALTER FUNCTION NumDeEmpleadosPorDepartamento (@IdDepto INT)
RETURNS INT
AS
BEGIN
    DECLARE @numEmpleados INT

    SELECT @numEmpleados = COUNT(*) 
	FROM employees 
	WHERE department_id = @IdDepto

    RETURN @numEmpleados
END

-- 2- SELECT que devuelve la lista de los depts con el num. de sus emps (usando la función 00)
SELECT 
    department_name,
    dbo.NumDeEmpleadosPorDepartamento(department_id) AS num_empleados
FROM departments;
 
-- 3- Función NombreDepartamento
CREATE OR ALTER FUNCTION NombreDepartamento (@IdDepto INT)
RETURNS VARCHAR(50)
AS
BEGIN
    DECLARE @nombreDepartamento VARCHAR(50)

    SELECT @nombreDepartamento = department_name 
	FROM departments
	WHERE department_id = @IdDepto

    RETURN @nombreDepartamento
END

-- 	recibe idDept, devuelve Nombre del dept
SELECT dbo.NombreDepartamento(3) AS NombreDepartamento

-- 4- Función NumEmpsPosteriorA <fecha contratación>
CREATE OR ALTER FUNCTION NumEmpsPosteriorA (@fecha DATE)
RETURNS INT
AS
BEGIN
	DECLARE @numEmpleados INT

	SELECT @numEmpleados =  COUNT(*)
	FROM employees
	WHERE hire_date > @fecha

	RETURN @numEmpleados
END

-- 	recibe fechaContratación, devuelve num de emps
SELECT dbo.NumEmpsPosteriorA(DATEADD(YEAR, -30, GETDATE())) AS CantidadEmpleados


-- 5- Función NumEmpsCiudad
CREATE OR ALTER FUNCTION NumEmpsCiudad (@city VARCHAR(30))
RETURNS INT
AS
BEGIN
    DECLARE @numEmpleados INT

    SELECT @numEmpleados = COUNT(*) 
	FROM employees e
	INNER JOIN departments d
		ON e.department_id = d.department_id
	INNER JOIN locations l
		ON d.location_id = l.location_id
	WHERE l.city = @city

    RETURN @numEmpleados
END

-- 	recibe nombre ciudad, devuelve num de emps en esta ciudad
SELECT dbo.NumEmpsCiudad('Toronto') AS NumEmpleados

-- ######################################################
-- ################# FUNCIONES DE TABLA #################
-- ######################################################

CREATE OR ALTER FUNCTION ListaEmpleados(@DeptoId INT)
RETURNS TABLE
AS
RETURN 
(
	SELECT first_name, last_name FROM employees
	WHERE department_id = @DeptoId
)

SELECT * FROM ListaEmpleados(6)

-- 6- lista de depts con el num. de emps de ese dept que cobran más de X
CREATE OR ALTER FUNCTION ListaDepsConEmpladosCobranMasDe (@salaryToCheck INT)
RETURNS TABLE
AS
RETURN 
(
	SELECT d.department_name, COUNT(*) AS NumEmpleados
	FROM employees e
	LEFT JOIN departments d
		ON e.department_id = d.department_id
	WHERE salary > @salaryToCheck
	GROUP BY department_name
)

SELECT * FROM ListaDepsConEmpladosCobranMasDe(8000)


-- 7- Función AntiguedadMedia por depto 
-- no recibe nada, devuelve la antiguedad media de los emps (en dias) por depto
-- (usar DATEDIFF)
CREATE OR ALTER FUNCTION AntiguedadMedia ()
RETURNS TABLE
AS
RETURN 
(
	SELECT
		d.department_name,
		AVG(DATEDIFF(DAY, e.hire_date, GETDATE())) AS AntiguedadMediaDias
	FROM employees e
	LEFT JOIN departments d
		ON e.department_id = d.department_id
	GROUP BY d.department_name
)

SELECT * FROM AntiguedadMedia ()

-- 8- Función NumEmpsJobsEnCiudad 
-- recibe nombre de cargo, nombre ciudad
-- devuelve num de emps que ostentan este cargo EN dicha ciudad
CREATE OR ALTER FUNCTION NumEmpsJobsEnCiudad (
    @jobTitle VARCHAR(50),
    @city VARCHAR(30)
)
RETURNS INT
AS
BEGIN
    DECLARE @numEmpleados INT;

    SELECT @numEmpleados = COUNT(*)
    FROM employees e
    INNER JOIN departments d
        ON e.department_id = d.department_id
    INNER JOIN locations l
        ON d.location_id = l.location_id
    INNER JOIN jobs j
        ON e.job_id = j.job_id
    WHERE j.job_title = @jobTitle
      AND l.city = @city;

    RETURN @numEmpleados;
END;

SELECT dbo.NumEmpsJobsEnCiudad('Sales Representative', 'Toronto') AS NumEmpleados;


-- ######################################################
-- ################## STORED PROCEDURE ##################
-- ######################################################
-- Stored procedure (SP): permite modificar datos en la BDD (al contrario de la function que sólo permite calcular/leer valores y devolverlo/s)

--1) SP para aumento de sueldo del 10%
CREATE OR ALTER PROCEDURE AumentarSalario10
AS
BEGIN
	UPDATE employees
		SET salary = salary * 1.1
END

SELECT * FROM employees
EXEC AumentarSalario10
SELECT * FROM employees

--2) SP para aumento de sueldo del x (pasado como parametro)
CREATE OR ALTER PROCEDURE AumentarSalarioX
    @Porcentaje DECIMAL(5,2)
AS
BEGIN
    UPDATE employees
	SET salary = CAST(salary * (1 + @Porcentaje / 100.0) AS DECIMAL(12,2));
END

SELECT * FROM employees;
EXEC AumentarSalarioX @Porcentaje = 15.00
SELECT * FROM employees;

-- **********esto es porque la hacer el aumento algunos salarios se desbordaron
ALTER TABLE employees
ALTER COLUMN salary DECIMAL(10,2)

-- 3) SP para aumento de sueldo del x a los emps del depto y
CREATE OR ALTER PROCEDURE AumentarSalarioXaEmpsDeptY
    @Porcentaje DECIMAL(5,2),
    @Depto VARCHAR(30)
AS
BEGIN
    UPDATE e
    SET e.salary = e.salary * (1 + @Porcentaje / 100.0)
    FROM employees e
    INNER JOIN departments d
        ON e.department_id = d.department_id
    WHERE d.department_name = @Depto;
END

SELECT * FROM employees;
EXEC AumentarSalarioXaEmpsDeptY @Porcentaje = 10, @Depto = 'IT';
SELECT * FROM employees;

-- 4) idem, que si pongo NULL como dept, me aplique al aumento a TODOS los emps
CREATE OR ALTER PROCEDURE AumentarSalarioXaEmpsDeptY
    @Porcent DECIMAL(5,2),
    @Depto VARCHAR(30)
AS
BEGIN
	IF @Depto IS NULL
	BEGIN 
		EXEC AumentarSalarioX @Porcent
		RETURN
	END

	UPDATE e
    SET e.salary = e.salary * (1 + @Porcentaje / 100.0)
    FROM employees e
    INNER JOIN departments d
        ON e.department_id = d.department_id
    WHERE d.department_name = @Depto;
END

EXEC AumentarSalarioXaEmpsDeptY @Porcentaje = 10, @Depto = 'IT';

EXEC AumentarSalarioXaEmpsDeptY @Porcentaje = 20, @Depto = NULL;		
 

-- 5) SP para insertar un nuevo JOB en la tabla con los valores de campo que yo diga
CREATE OR ALTER PROCEDURE InsertarNuevoJob
    @job_title VARCHAR(50),
    @min_salary DECIMAL(10,2),
    @max_salary DECIMAL(10,2)
AS
BEGIN
    INSERT INTO jobs (job_title, min_salary, max_salary)
    VALUES (@job_title, @min_salary, @max_salary);
END;

SELECT * FROM jobs
EXEC InsertarNuevoJob 
    @job_title = 'developer',
    @min_salary = 3000,
    @max_salary = 6000;
SELECT * FROM jobs