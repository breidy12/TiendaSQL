# 🛒 TiendaSQL

Proyecto de **base de datos en SQL Server** que simula una tienda.  
Incluye la creación de tablas, relaciones, llaves foráneas y **30 reportes prácticos** que cubren consultas básicas, intermedias y avanzadas en SQL.

---

## 📌 Descripción
Este proyecto está diseñado como práctica para aprender y reforzar conceptos de **SQL Server**.  
Se implementa una base de datos llamada **TiendaSQL**, que contiene información de **Clientes, Productos, Empleados y Ventas**.  

El objetivo es aplicar consultas SQL utilizando:
- `SELECT`, `WHERE`, `ORDER BY`, `LIKE`, `BETWEEN`
- Funciones de agregación (`MAX`, `MIN`, `AVG`, `COUNT`, `SUM`)
- `GROUP BY`, `HAVING`
- `INNER JOIN`, `DISTINCT`
- Creación de **índices**, **vistas** y **esquemas**

---

## 🗄️ Tablas principales
- **Clientes** → Información de clientes (Nombre, Edad, Ciudad).  
- **Productos** → Catálogo de productos (Nombre, Categoría, Precio).  
- **Empleados** → Datos de empleados (Nombre, Cargo, Ciudad).  
- **Ventas** → Registro de ventas con sus relaciones (Cliente, Producto, Empleado, Fecha, Cantidad).  

Cada tabla está relacionada mediante **claves foráneas** para mantener integridad referencial.

---

## 📊 Reportes incluidos
El proyecto contiene **30 reportes**, algunos ejemplos son:

- Top 5 clientes más jóvenes  
- Productos con precios entre 50 y 200  
- Clientes cuyo nombre contiene la letra "a"  
- Total de ventas realizadas por producto  
- Promedio de precio por categoría  
- Empleados que atendieron ventas en la misma ciudad que el cliente  
- Total de ventas por cada cliente mayor de 30 años  
- Promedio de precios de productos vendidos en 2025  
- Y muchos más...

---

## ⚙️ Cómo usar este proyecto
1. Clona este repositorio:
   ```bash
   git clone https://github.com/TU-USUARIO/TiendaSQL.git
