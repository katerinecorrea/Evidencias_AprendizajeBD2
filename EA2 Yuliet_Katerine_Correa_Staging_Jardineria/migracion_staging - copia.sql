-- Migrar Categoría de Producto
INSERT INTO stagingjardineria.dbo.dim_categoria_producto (ID_categoria, nombre_categoria, tipo_categoria)
SELECT Id_Categoria, Desc_Categoria, descripcion_texto
FROM Jardineria.dbo.Categoria_producto;

-- Migrar Producto
INSERT INTO stagingjardineria.dbo.dim_producto (ID_producto, ID_categoria, nombre_producto, descripcion, precio_venta, proveedor, cantidad_en_stock)
SELECT ID_producto, Categoria, nombre, descripcion, precio_venta, proveedor, cantidad_en_stock
FROM Jardineria.dbo.producto;

-- Migrar Cliente
INSERT INTO stagingjardineria.dbo.dim_cliente (ID_cliente, nombre_cliente, telefono, direccion)
SELECT ID_cliente, nombre_cliente, telefono, linea_direccion1
FROM Jardineria.dbo.cliente;

-- Migrar Empleado
INSERT INTO stagingjardineria.dbo.dim_empleado (ID_empleado, nombre, apellido, puesto)
SELECT ID_empleado, nombre, apellido1, puesto
FROM Jardineria.dbo.empleado;

-- Migrar Pago
INSERT INTO stagingjardineria.dbo.dim_pago (ID_pago, forma_pago, ID_transaccion, ID_cliente, fecha_pago)
SELECT ID_pago, forma_pago, id_transaccion, ID_cliente, fecha_pago
FROM Jardineria.dbo.pago;

-- Migrar Hechos de Venta
INSERT INTO stagingjardineria.dbo.hecho_venta (ID_producto, ID_cliente, ID_empleado, ID_pago, cantidad)
SELECT ID_producto, 0, 0, 0, cantidad -- Ejemplo simple, valores por defecto si no se tiene la relación
FROM Jardineria.dbo.detalle_pedido;