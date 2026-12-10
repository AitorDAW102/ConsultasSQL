USE empdept

SELECT * FROM departamentos;
SELECT * FROM empleados;

--1--
SELECT d.dnombre, COUNT(e.emp_no) AS numeroEmpleados FROM departamentos d JOIN empleados e ON d.dept_no=e.dept_no
	GROUP BY d.dnombre
	HAVING COUNT(e.emp_no)=(SELECT TOP 1 COUNT(e.emp_no) FROM departamentos d JOIN empleados e ON d.dept_no=e.dept_no
		GROUP BY d.dnombre
		ORDER BY COUNT(e.emp_no) DESC);


--2--
SELECT d.dnombre, AVG(e.salario) AS salarioMedio FROM departamentos d JOIN empleados e ON d.dept_no=e.dept_no
	GROUP BY d.dnombre
	HAVING AVG(e.salario)>(SELECT AVG(salario) FROM empleados);


--3--
SELECT d.dnombre, SUM(ISNULL(e.salario,0)+ISNULL(e.comision,0)) AS presupuesto FROM departamentos d JOIN empleados e ON d.dept_no=e.dept_no
	GROUP BY d.dnombre
	HAVING SUM(ISNULL(e.salario,0)+ISNULL(e.comision,0))=(SELECT TOP 1 SUM(ISNULL(e.salario,0)+ISNULL(e.comision,0)) AS presupuesto FROM departamentos d JOIN empleados e ON d.dept_no=e.dept_no
	GROUP BY d.dnombre
	ORDER BY presupuesto DESC);


--4--
SELECT d.dnombre, COUNT(e.emp_no) AS numeroEmpleados FROM departamentos d JOIN empleados e ON d.dept_no=e.dept_no
	WHERE e.oficio='EMPLEADO'
	GROUP BY d.dnombre 
	HAVING COUNT(e.emp_no)=(SELECT TOP 1 COUNT(e.emp_no) FROM departamentos d JOIN empleados e ON d.dept_no=e.dept_no
		WHERE e.oficio='EMPLEADO'
		GROUP BY d.dnombre
		ORDER BY COUNT(e.emp_no) DESC);


--5--
SELECT oficio FROM empleados
	WHERE dept_no=20
	GROUP BY oficio
	HAVING COUNT(emp_no) >=ALL
						(SELECT COUNT(emp_no) AS numero FROM empleados
							WHERE dept_no=20
							GROUP BY oficio)


--6--
SELECT dnombre FROM departamentos
	WHERE dept_no IN (SELECT dept_no FROM empleados
	WHERE oficio='EMPLEADO'
	GROUP BY dept_no
	HAVING COUNT(emp_no)=(SELECT COUNT(emp_no) FROM empleados
	WHERE oficio='EMPLEADO'
	GROUP BY dept_no
	HAVING COUNT(emp_no)>=2));

	
	--6.b--
SELECT dnombre FROM departamentos
WHERE dept_no IN (SELECT dept_no FROM empleados
	GROUP BY dept_no
	HAVING COUNT(emp_no)>=2);

/*Visualizar el número de departamento, el oficio y el salario de los oficios con mayor salario de cada departamento.*/
SELECT DISTINCT dept_no, salario, oficio FROM empleados e
	WHERE salario IN (SELECT MAX(e2.salario) FROM empleados e2
		WHERE e.dept_no=e2.dept_no)

SELECT DISTINCT e.dept_no, salario, oficio FROM empleados e JOIN
(SELECT e2.dept_no, MAX(e2.salario) AS salarioMAX FROM empleados e2
	GROUP BY e2.dept_no) a ON e.dept_no=a.dept_no
	GROUP BY e.dept_no
