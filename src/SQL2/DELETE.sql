USE Jardineria;

SELECT * INTO españa FROM Oficinas
	WHERE Pais='España';

SELECT * FROM españa;
SELECT * FROM Oficinas;

DELETE FROM Oficinas
	WHERE Pais='España' AND CodigoOficina NOT IN (SELECT CodigoOficina FROM Empleados);

INSERT INTO Oficinas
(CodigoOficina,Ciudad,Pais,Region,CodigoPostal,Telefono,LineaDireccion1,LineaDireccion2) VALUES
('LGR-es','Logroño','España','La Rioja','26006','+34 682 45 01 85','C/ Fuenmayor 8',null);