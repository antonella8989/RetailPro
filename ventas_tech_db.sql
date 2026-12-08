/* Creacion de la base de datos para la pre-entrega 3 */

CREATE DATABASE Ventas_Tech_DB;

USE Ventas_Tech_DB;

/* Seccion 1 DROP TABLES*/
DROP TABLE IF EXISTS ventas;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS clientes;
DROP TABLE IF EXISTS categorias;

/*Seccion 2 CREATE TABLES*/
/*Creacion de tabla categorias*/
CREATE TABLE Categorias(
ID_Categoria int PRIMARY KEY,
Nombre_Categoria varchar(50) NOT NULL, 
Descripcion varchar(200) NULL
);

/*Creacion de tabla clientes*/
CREATE TABLE Clientes(
ID_Cliente int PRIMARY KEY,
Nombre varchar(100) NOT NULL,
email varchar(100) UNIQUE,
ciudad varchar(50) NULL,
fecha_registro date NOT NULL
);

/*Creacion de tabla productos*/
CREATE TABLE Productos(
ID_producto INT PRIMARY KEY,
Nombre_producto varchar(100) NOT NULL,
precio DECIMAL(10,2) NOT NULL,
stock INT DEFAULT 0,
activo BIT DEFAULT 1,
ID_Categoria INT NOT NULL,
FOREIGN KEY (id_categoria)
REFERENCES categorias(id_categoria)
);

/*Creacion de tabla Ventas (tabla de hechos)*/
CREATE TABLE Ventas (
ID_Venta INT PRIMARY KEY,
fecha_venta DATE NOT NULL,
ID_cliente INT NOT NULL,
ID_PRODUCTO INT NOT NULL,
cantidad int not null,
precio_unitario DECIMAL(10,2) NOT NULL,
FOREIGN KEY (id_cliente)
REFERENCES clientes(id_cliente),
FOREIGN KEY (id_producto)
REFERENCES productos(id_producto)
);

/*Seccion 3 INSERT DATA*/
/*Insercion datos en tabla categorias*/
INSERT INTO Categorias (id_categoria, nombre_categoria, descripcion)
VALUES
(1, 'Computación',    'Laptops, PCs y monitores'),
(2, 'Accesorios',     'Periféricos y complementos'),
(3, 'Audio',          'Auriculares y parlantes'),
(4, 'Almacenamiento', 'Discos y memorias');

/*Insercion datos en tabla clientes*/
INSERT INTO clientes (id_cliente, Nombre, email, ciudad, fecha_registro)
VALUES
(1, 'María López',  'maria@mail.com',  'Buenos Aires', '2024-01-05'),
(2, 'Carlos Ruiz',  'carlos@mail.com', 'Córdoba',      '2024-01-10'),
(3, 'Ana Gómez',    'ana@mail.com',    'Rosario',      '2024-02-01'),
(4, 'Pedro Sanz',   'pedro@mail.com',  'Mendoza',      '2024-02-15'),
(5, 'Laura Torres', 'laura@mail.com',  'Tucumán',      '2024-03-01');

/*Insercion datos en tabla productos*/
INSERT INTO productos (id_producto, nombre_producto, id_categoria, precio, stock, activo)
VALUES
(1, 'Laptop Pro 15',      1, 1200.00, 15, 1),
(2, 'Mouse Inalámbrico',  2,   28.00, 80, 1),
(3, 'Monitor 4K 27',      1,  450.00, 12, 1),
(4, 'Auriculares BT Pro', 3,  120.00, 35, 1),
(5, 'SSD Externo 1TB',    4,  130.00, 18, 1),
(6, 'Teclado Mecánico',   2,   95.00, 40, 1);

/*Insercion datos en tabla ventas*/
INSERT INTO ventas (id_venta, id_cliente, id_producto, cantidad, precio_unitario, fecha_venta)
VALUES
( 1, 1, 1, 2, 1200.00, '2024-03-05'),
( 2, 2, 2, 5,   28.00, '2024-03-06'),
( 3, 3, 3, 1,  450.00, '2024-03-07'),
( 4, 1, 4, 2,  120.00, '2024-03-08'),
( 5, 4, 5, 3,  130.00, '2024-03-10'),
( 6, 2, 6, 4,   95.00, '2024-03-11'),
( 7, 5, 1, 1, 1200.00, '2024-03-12'),
( 8, 3, 2, 8,   28.00, '2024-03-13'),
( 9, 4, 4, 1,  120.00, '2024-03-14'),
(10, 5, 3, 2,  450.00, '2024-03-15');

/*Seccion 4 VALIDACION*/

SELECT * FROM categorias;
SELECT * FROM clientes;  
SELECT * FROM productos; 
SELECT * FROM ventas; 

