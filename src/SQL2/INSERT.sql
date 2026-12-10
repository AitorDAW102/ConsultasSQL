USE compras;

INSERT INTO Articulos (codigart,descrart,preunart,stockart,stockmin,fecbaja)
VALUES ((SELECT COUNT(codigart)+1 FROM Articulos),'PS5',3000,1,1,null);

SELECT * FROM Articulos;a