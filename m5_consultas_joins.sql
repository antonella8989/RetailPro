/* Pre-entrega: Consultas con JOINs para el proyecto */
/* Título: Cruzando tablas para enriquecer el análisiS */

USE Ventas_Tech_DB;

/* Consulta 1 — Vista base del proyecto (INNER JOIN) */ 
/* Proposito: Combinar la tabla Ventas con las tablas descriptivas modeladas */

SELECT * FROM Ventas;
SELECT * FROM Categorias;
SELECT * FROM Clientes;
SELECT * FROM Productos;

ALTER TABLE Ventas
ADD Canal varchar (50) NULL;

ALTER TABLE Clientes
ADD Segmento_Cliente varchar (50) NULL;

UPDATE ventas 
SET canal = 'Online' 
WHERE id_venta IN (1, 3, 4, 5, 7)

UPDATE ventas 
SET canal = 'Presencial' 
WHERE id_venta IN (2, 6, 8, 9, 10)

UPDATE Clientes
SET Segmento_cliente = 'Consumidor Final' 
WHERE id_cliente IN (1, 3, 5)

UPDATE Clientes
SET Segmento_cliente = 'RI' 
WHERE id_cliente IN (2, 4)

SELECT
Ventas.fecha_venta,
Clientes.Nombre,
Clientes.ciudad,
Productos.Nombre_producto,
Categorias.Nombre_Categoria,
Ventas.cantidad, 
Ventas.precio_unitario, 
(cantidad* precio_unitario) AS Total_Ventas, 
Clientes.Segmento_Cliente,
Ventas.canal
FROM Ventas
INNER JOIN Clientes
ON Ventas.ID_cliente = clientes.id_cliente
INNER JOIN Productos
ON Ventas.id_producto = productos.id_producto
INNER JOIN Categorias
ON productos.ID_Categoria = Categorias.id_Categoria
/* Hallazgo: 
Mas de 75% del importe facturado es a traves de ventas online.
El producto de menor valor es el mas vendido
La venta en el mes de marzo fue orientada mas al segmento de consumo minorista*/

/* Consulta 2 — Clientes sin ventas (LEFT JOIN) */
/* Proposito: Identificar clientes que no realizaron compras, para que CRM los contacte*/

SELECT
Clientes.Nombre,
Clientes.email,
Clientes.fecha_registro
FROM Clientes
LEFT JOIN Ventas
ON Clientes.ID_Cliente = Ventas.ID_cliente
WHERE Ventas.id_cliente IS NULL;

/* Hallazgo: Todos los clientes realizaron al menos una compra, por lo tanto la consulta sale vacia*/

/* Consulta 3 — Productos sin ventas*/
/* Proposito:Identificar productos que no se han vendido*/

SELECT
Productos.Nombre_producto,
Categorias.Nombre_Categoria,
Productos.precio
FROM Productos
LEFT JOIN Ventas
ON productos.ID_producto = Ventas.ID_PRODUCTO
INNER JOIN Categorias
ON Productos.ID_Categoria = Categorias.ID_Categoria
WHERE Ventas.ID_PRODUCTO IS NULL;

/* Hallazgo: Todos los productos se vendiero al menos en una unidad, por lo tanto la consulta sale vacia*/

/*Consulta 4 — Consolidado por canal */
/* Proposito: Generar valores para la columna canal*/

/* La columna canal ya la cree en la consulta 1 para poder mostrarla .
Lo realice de la siguiente forma:
ALTER TABLE Ventas
ADD Canal varchar (50) NULL;
UPDATE ventas 
SET canal = 'Online' 
WHERE id_venta IN (1, 3, 4, 5, 7)
UPDATE ventas 
SET canal = 'Presencial' 
WHERE id_venta IN (2, 6, 8, 9, 10)*/

SELECT 
canal, 
SUM(total) AS total_canal
FROM (
SELECT 
Fecha_Venta, 
(cantidad* precio_unitario) AS total, 
'Online' AS canal
FROM Ventas v 
WHERE 
v.Fecha_Venta IN ( '2024-03-05', '2024-03-07','2024-03-08', '2024-03-10', '2024-03-12' )
UNION ALL
SELECT
Fecha_Venta,
(cantidad* precio_unitario) AS total,
'Presencial' AS canal
FROM Ventas v
WHERE v.Fecha_Venta IN ( '2024-03-06', '2024-03-11','2024-03-13', '2024-03-14', '2024-03-15' )
) AS consolidado
GROUP BY canal;

/* Hallazgo: El canal de venta online supero ampliamente al presencial en $2.916  */


