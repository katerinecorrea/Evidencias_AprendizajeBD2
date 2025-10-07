-- 1. Contar los Registros de la Dimensión Cliente
SELECT COUNT(*) AS TotalClientesMigrados FROM dim_cliente;

-- 2. Contar los Registros de la Dimensión Producto
SELECT COUNT(*) AS TotalProductosMigrados FROM dim_producto;

-- 3. Contar los Registros de la Dimensión Categoría
SELECT COUNT(*) AS TotalCategoriasMigradas FROM dim_categoria_producto;

-- 4. Contar los Registros de la Dimensión Empleado
SELECT COUNT(*) AS TotalEmpleadosMigrados FROM dim_empleado;

-- 5. Contar Registros de la Tabla de Hechos de Pago
SELECT COUNT(*) AS TotalHechosPagoMigrados FROM dim_pago;

-- 6. Contar Registros de la Tabla de Hechos de Venta
SELECT COUNT(*) AS TotalHechosVentaMigrados FROM hecho_venta;

--Contenido de la Dimensión Categoría
SELECT TOP 10 ID_categoria, nombre_categoria, tipo_categoria
FROM dim_categoria_producto;

--Contenido de la Dimensión Empleado
SELECT TOP 10 ID_empleado, nombre, apellido, puesto
FROM dim_empleado;

--Contenido de la Dimensión Cliente
SELECT TOP 10 ID_cliente, nombre_cliente, telefono, direccion
FROM dim_cliente;