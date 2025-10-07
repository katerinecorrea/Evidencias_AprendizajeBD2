-- Crear la base de datos Staging
CREATE DATABASE stagingjardineria;
GO
USE stagingjardineria;
GO

-- Tabla de dimensión: Categoría de Producto
CREATE TABLE dim_categoria_producto (
    ID_categoria INT PRIMARY KEY,
    nombre_categoria NVARCHAR(50),
    tipo_categoria NVARCHAR(500)
);
GO

-- Tabla de dimensión: Producto
CREATE TABLE dim_producto (
    ID_producto INT PRIMARY KEY,
    ID_categoria INT,
    nombre_producto NVARCHAR(70),
    descripcion NVARCHAR(1000),
    precio_venta DECIMAL(15,2),
    proveedor NVARCHAR(50),
    cantidad_en_stock SMALLINT
);
GO

-- Tabla de dimensión: Cliente
CREATE TABLE dim_cliente (
    ID_cliente INT PRIMARY KEY,
    nombre_cliente NVARCHAR(50),
    telefono NVARCHAR(15),
    direccion NVARCHAR(200)
);
GO

-- Tabla de dimensión: Empleado
CREATE TABLE dim_empleado (
    ID_empleado INT PRIMARY KEY,
    nombre NVARCHAR(50),
    apellido NVARCHAR(50),
    puesto NVARCHAR(50)
);
GO

-- Tabla de dimensión: Pago
CREATE TABLE dim_pago (
    ID_pago INT PRIMARY KEY,
    forma_pago NVARCHAR(40),
    ID_transaccion NVARCHAR(50),
    ID_cliente INT,
    fecha_pago DATE
);
GO

-- Tabla de hechos: Venta
CREATE TABLE hecho_venta (
    ID_hecho INT IDENTITY(1,1) PRIMARY KEY,
    ID_producto INT,
    ID_cliente INT,
    ID_empleado INT,
    ID_pago INT,
    cantidad INT
);
GO