USE compras;

CREATE TABLE kk
(id char(6),campo char(40));

SELECT * FROM kk;

INSERT INTO kk
	SELECT codigart,descrart FROM Articulos
		WHERE preunart >=3000;

SELECT * FROM kk;

CREATE TABLE ow(
codigo int identity,
heroe varchar(40) not null,
rol varchar(10) not null,
HP int,
damage float);

INSERT INTO ow
values('widow','dps',250,250);

SELECT * FROM ow;

UPDATE ow SET damage=70
	WHERE heroe='rein';

SELECT * FROM ow

SELECT * FROM Articulos;

UPDATE Articulos SET preunart=preunart+67
	WHERE preunart < 300

SELECT * FROM Articulos;

SELECT * FROM Articulos;

UPDATE Articulos SET preunart=(SELECT preunart FROM Articulos
		WHERE codigart='0001')
	WHERE codigart=7;

SELECT * FROM Articulos;