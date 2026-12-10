/* Pre-entrega 4: Consultas SQL de negocio*/
/* Título: Extrayendo métricas clave con SQL*/

USE Ventas_Tech_DB;

/* Consulta 1: Resumen ejecutivo mensual*/

SELECT 
MONTH(fecha_venta) AS Mes,
SUM (cantidad * precio_unitario) AS Total_Facturado,
COUNT(ID_VENTA) AS Cantidad_Pedidos,
AVG (cantidad * precio_unitario) AS Ticket_Promedio
FROM Ventas
GROUP BY MONTH(fecha_venta);

/* Consulta 2: Ranking de productos */
SELECT TOP (5) (id_producto),
SUM (cantidad * precio_unitario) AS Total_Facturado,
SUM (cantidad) AS Unidades_vendidas
FROM Ventas
GROUP BY id_producto
ORDER BY Total_Facturado desc;

/* Consulta 3: Clientes recurrentes */
SELECT
id_cliente,
COUNT(ID_VENTA) AS Cantidad_Pedidos,
SUM (cantidad * precio_unitario) AS Total_Gastado
FROM Ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1
ORDER BY Total_Gastado desc;

/* Consulta 4: Productos por encima/por debajo del promedio */
WITH totales_por_producto AS (
SELECT
id_producto,
SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
)
SELECT
id_producto,
total_facturado,
CASE
WHEN total_facturado > (SELECT AVG(total_facturado) FROM totales_por_producto)
THEN 'Por encima'
ELSE 'Por debajo'
END AS comparacion
FROM totales_por_producto
ORDER BY total_facturado DESC;

/* Bloque de comentarios*/

/* 1) El producto 1 obtuvo el 56% de la facturacion total aunque en que lo refiere a las unidades vendidas fueron de las menos vendidas.*/
/* 2) Todos los clientes realizaron la misma cantidad de pedidos durante el mes de Marzo */
/* 3) El 33,33% de los productos obtuvo una facturacion por encima del promedio de venta por producto*/

