create database TiendaSQL;

use TiendaSQL
go

create table Clientes (
   
   Cliente_ID int not null primary key,
   Nombre varchar (50) not null,
   Edad int not null,
   Ciudad varchar(50) not null
   );

create table Productos (

Producto_ID int not null primary key,
Nombre_Producto varchar(50) not null,
Categoria varchar(50) not null,
Precio decimal(10,2) not null
);

create table Empleados (

Empleado_ID int not null primary key,
Nombre varchar(50) not null,
Cargo varchar(50) not null,
Ciudad varchar(50) not null
);

create table Ventas (

Venta_ID int not null primary key,
Cliente_ID int not null,
Producto_ID int not null,
Empleado_ID int not null,
Fecha_Venta date not null,
Cantidad int not null,
constraint FK_Ventas_Clientes foreign key (Cliente_ID) 
references Clientes (Cliente_ID) on delete cascade,
constraint FK_Ventas_Productos foreign key (Producto_ID)
references Productos (Producto_ID) on delete cascade,
constraint FK_Ventas_Empleados foreign key (Empleado_ID)
references Empleados (Empleado_ID) on delete cascade
);

/* ========================================
   REPORTE 1: Mostrar los 5 clientes más jóvenes
   Tabla: Clientes
======================================== */

select top 5 * from Clientes
order by Edad

/* ========================================
   REPORTE 2: Mostrar productos con Precio entre 50 y 200
   Tabla: Productos
======================================== */

select Nombre_Producto, Precio from Productos
where Precio between 50 and 200
order by Precio desc

/* ========================================
   REPORTE 3: Mostrar clientes cuyo nombre contiene 'a'
   Tabla: Clientes
======================================== */

select Nombre from Clientes
where Nombre like '%a%'

/* ========================================
   REPORTE 4: Mostrar productos que NO sean de la categoría
   'Electrónica'
   Tabla: Productos
======================================== */

select Nombre_Producto, Categoria from Productos
where Categoria not like 'Electrónica'

/* ========================================
   REPORTE 5: Mostrar empleados cuyo cargo sea 'Vendedor' 
   y trabajen en 'Santo Domingo'
   Tabla: Empleados
======================================== */

select Nombre, Cargo, Ciudad from Empleados
where Cargo = 'Vendedor' and Ciudad = 'Santo Domingo'

/* ========================================
   REPORTE 6: Mostrar clientes mayores de 30 o que vivan 
   en 'Santiago'
   Tabla: Clientes
======================================== */

select Nombre, Edad , Ciudad from Clientes
where Edad > 30 or Ciudad = 'Santiago'

/* ========================================
   REPORTE 7: Contar cuántos clientes hay por ciudad
   Tabla: Clientes
======================================== */

select Ciudad, COUNT(*) as Clientes_Ciudad from Clientes
group by Ciudad
order by Clientes_Ciudad desc

/* ========================================
   REPORTE 8: Sumar la cantidad de ventas realizadas
   por producto
   Tabla: Ventas
======================================== */

select Producto_ID as Producto, SUM(Cantidad) as Total_Ventas
from Ventas
group by Producto_ID
order by Total_Ventas desc

/* ========================================
   REPORTE 9: Obtener el promedio de Precio de los productos
   por categoría
   Tabla: Productos
======================================== */

select Categoria, AVG(Precio) as Promedio_Precio
from Productos
group by Categoria
order by Promedio_Precio desc

/* ========================================
   REPORTE 10: Mostrar el producto más caro y el más barato
   Tabla: Productos
======================================== */

SELECT MAX(Precio) AS Producto_Mas_Caro, MIN(Precio)
AS Producto_Mas_Barato
FROM Productos;

/* ========================================
   REPORTE 11: Crear un alias para mostrar NombreProducto
   como 'Producto'
   Tabla: Productos
======================================== */

select Nombre_Producto as Producto from Productos

/* ========================================
   REPORTE 12: Mostrar clientes sin repetir ciudades
   Tabla: Clientes
======================================== */

select distinct Ciudad from Clientes

/* ========================================
   REPORTE 13: Actualizar el Precio de un producto
   específico
   Tabla: Productos
======================================== */

update Productos set Precio = 35
where Producto_ID = 7

/* ========================================
   REPORTE 14: Eliminar un cliente por su ClienteID
   Tabla: Clientes
======================================== */

delete from Clientes
where Cliente_ID = 10

/* ========================================
   REPORTE 15: Crear una vista para mostrar todos
   los productos con Precio > 100
   Tabla: Productos
======================================== */

create view Productos_Mayores
as
select Nombre_Producto, Precio from Productos
where Precio > 100

/* ========================================
   REPORTE 16: Crear un índice sobre la columna 
   Nombre de Clientes
   Tabla: Clientes
======================================== */

create index Nombre_Clientes
on Clientes (Nombre)

/* ========================================
   REPORTE 17: Crear un esquema llamado 'Tienda' 
   y mover la tabla Productos ahí
   Tabla: Productos
======================================== */

create schema Tienda

create table Tienda.Productos (

Producto_ID int not null primary key,
Nombre_Producto varchar(50) not null,
Categoria varchar(50) not null,
Precio decimal(10,2) not null
);

/* ========================================
   REPORTE 18: Mostrar ventas donde Cantidad NO sea 1
   Tabla: Ventas
======================================== */

select * from Ventas
where Cantidad <> 1
order by Cantidad desc

/* ========================================
   REPORTE 19: Mostrar clientes mayores de 20 y menores
   de 40
   Tabla: Clientes
   Conceptos: AND, BETWEEN
======================================== */

select Nombre, Edad from Clientes
where Edad between 20 and 40
order by Edad

/* ========================================
   REPORTE 20: Ordenar empleados por Nombre descendente
   Tabla: Empleados
======================================== */

select Nombre from Empleados
order by Nombre desc

select Fecha_Venta from Ventas
where YEAR(Fecha_Venta) = 2024

select Fecha_Venta from Ventas
where YEAR(Fecha_Venta) = 2025

/* ========================================
   REPORTE 21: Mostrar el nombre del cliente,
   el producto comprado y la cantidad de cada venta
   Tablas: Clientes, Ventas, Productos
======================================== */

select Clientes.Nombre, Productos.Nombre_Producto, Ventas.Cantidad
from Clientes
inner join Productos 
on Clientes.Cliente_ID = Productos.Producto_ID
inner join Ventas 
on Clientes.Cliente_ID = Ventas.Venta_ID
order by Ventas.Cantidad desc

/* ========================================
   REPORTE 22: Mostrar el nombre del empleado
   que realizó cada venta junto con el cliente atendido
   y la fecha de venta
   Tablas: Empleados, Ventas, Clientes
======================================== */

select Empleados.Nombre as Nombre_Empleado, Clientes.Nombre as Nombre_Cliente, 
Ventas.Fecha_Venta from Empleados
inner join Clientes on Empleados.Empleado_ID = Clientes.Cliente_ID
inner join Ventas on Empleados.Empleado_ID = Ventas.Venta_ID

/* ========================================
   REPORTE 23: Obtener las ventas mostrando nombre del
   producto, su categoría y el nombre del cliente que lo compró
   Tablas: Productos, Ventas, Clientes
======================================== */

select Productos.Nombre_Producto, Productos.Categoria,
Clientes.Nombre as Nombre_Cliente, Ventas.Cantidad, Ventas.Fecha_Venta from Productos
inner join Clientes on Productos.Producto_ID = Clientes.Cliente_ID
inner join Ventas on Productos.Producto_ID = Ventas.Venta_ID

/* ========================================
   REPORTE 24: Mostrar los empleados que atendieron ventas
   en la misma ciudad donde vive el cliente
   Tablas: Empleados, Ventas, Clientes
======================================== */

select distinct Empleados.Nombre as Empleado,  Empleados.Ciudad as Ciudad_Empleado,
Clientes.Nombre as Cliente, Clientes.Ciudad as Ciudad_Cliente, Ventas.Cantidad,
Ventas.Fecha_Venta from Empleados
inner join Clientes on Empleados.Empleado_ID = Clientes.Cliente_ID
inner join Ventas on Empleados.Empleado_ID = Ventas.Venta_ID
where Empleados.Ciudad = Clientes.Ciudad
order by Empleados.Nombre 

/* ========================================
   REPORTE 25: Calcular el total de productos vendidos por
   cada empleado, mostrando el nombre del empleado y la suma
   de cantidades
   Tablas: Empleados, Ventas
======================================== */

select Empleados.Nombre as Empleado, SUM(Ventas.Cantidad) as Total_Ventas
from Ventas
inner join Empleados on Empleados.Empleado_ID = Ventas.Empleado_ID
group by Empleados.Nombre
order by Total_Ventas desc

/* ========================================
   REPORTE 26: Mostrar el total de ventas (SUM de Cantidad)
   por cada cliente mayor de 30 años.
   Tablas: Clientes, Ventas
   Conceptos: INNER JOIN + SUM + GROUP BY + WHERE
======================================== */

select Clientes.Nombre as Clientes, Clientes.Edad as Edad, SUM(Ventas.Cantidad) as Total_Venas
from Ventas
inner join Clientes on Clientes.Cliente_ID = Ventas.Cliente_ID
where Clientes.Edad > 30
group by Clientes.Nombre, Clientes.Edad
order by Total_Venas desc

/* ========================================
   REPORTE 27: Calcular el promedio del precio de los productos
   vendidos en el año 2025.
   Tablas: Ventas, Productos
   Conceptos: INNER JOIN + AVG + WHERE YEAR() + GROUP BY
======================================== */

select Productos.Nombre_Producto as Productos, AVG(Productos.Precio)
as Promedio_Precio, Ventas.Fecha_Venta as Fecha from Ventas
inner join Productos on Productos.Producto_ID = Ventas.Producto_ID
where YEAR(Ventas.Fecha_Venta) = 2025
group by Productos.Nombre_Producto, Ventas.Fecha_Venta
order by Promedio_Precio desc

/* ========================================
   REPORTE 28: Contar cuántas ventas realizó cada empleado
   en la ciudad de 'Santo Domingo'.
   Tablas: Ventas, Empleados 
   Conceptos: INNER JOIN + COUNT + GROUP BY + WHERE
======================================== */

select Empleados.Nombre as Empleados, Empleados.Ciudad as Ciudad_Empleados,
COUNT(Ventas.Cantidad) as Ventas_Empleados from Ventas
inner join Empleados on Empleados.Empleado_ID = Ventas.Empleado_ID
where Empleados.Ciudad = 'Santo Domingo'
group by Empleados.Nombre,Empleados.Ciudad
order by Ventas_Empleados desc

/* ========================================
   REPORTE 29: Mostrar el total de productos vendidos (SUM)
   por cada empleado que tenga el cargo de 'Vendedor'.
   Tablas: Empleados, Ventas
   Conceptos: INNER JOIN + SUM + GROUP BY + WHERE
======================================== */

select Empleados.Nombre as Empleado, Empleados.Cargo as Cargo, SUM(Ventas.Cantidad) as Total_Vendido
from Empleados
inner join Ventas on Ventas.Venta_ID = Empleados.Empleado_ID
where Empleados.Cargo = 'Vendedor'
group by Empleados.Nombre, Empleados.Cargo
order by Total_Vendido desc

/* ========================================
   REPORTE 30: Mostrar el nombre del cliente,
   el producto comprado y la cantidad de cada venta
   Tablas: Clientes, Ventas, Productos
======================================== */

select Clientes.Nombre as Cliente, Productos.Nombre_Producto as Producto, Ventas.Cantidad as Venta
from Ventas
inner join Productos on Productos.Producto_ID = Ventas.Producto_ID
inner join Clientes on Clientes.Cliente_ID = Ventas.Cliente_ID
ORDER BY Ventas.Cantidad desc
