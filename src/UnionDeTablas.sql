USE compras;

SELECT codigart, preunart FROM Articulos
	WHERE preunart >12
UNION
SELECT codigart, preunlin*unilin FROM Lineas
	WHERE (preunlin*unilin)>300;

	/* TODOS LOS ARTICULOS QUE NO HAN SIDO PEDIDOS */
	/* Al DE ARRIBA LE RESTO EL DE ABAJO */
SELECT codigart FROM Articulos
EXCEPT
SELECT codigart FROM lineas;

	/* TODOS LOS ARTICULOS QUE SI HAN SIDO PEDIDOS */
	/* TODOS LOS QUE SON COMUNES */
SELECT codigart FROM Articulos
EXCEPT
SELECT codigart FROM lineas;