USE nba;

SELECT Nombre FROM jugadores
	ORDER BY Nombre DESC;

SELECT Nombre,Nombre_equipo FROM jugadores 
	WHERE Nombre = 'Pau Gasol';

UPDATE  jugadores SET Nombre_equipo='Lakers'
	WHERE Nombre='Pau Gasol';

SELECT Nombre,Nombre_equipo FROM jugadores 
	WHERE Nombre = 'Pau Gasol';

UPDATE jugadores SET Peso=Peso*0.45;

SELECT nombre, peso FROM jugadores
	ORDER BY Peso ASC;