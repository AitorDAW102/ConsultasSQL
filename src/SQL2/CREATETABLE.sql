USE compras;

CREATE TABLE kk
(id char(6),campo char(40));

SELECT * FROM kk;

INSERT INTO kk
	SELECT codigart,descrart FROM Articulos
		WHERE preunart >=3000;

SELECT * FROM kk;