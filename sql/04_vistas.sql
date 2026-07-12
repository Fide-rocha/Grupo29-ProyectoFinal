-- =====================================================================
-- SISCORE CR - Script 04: Vistas
-- Total: 6 vistas (avance del 50% de las 10 requeridas)
-- =====================================================================

-- VISTA 01: Productos con stock bajo (alerta de inventario, RF-10)
CREATE OR REPLACE VIEW v_productos_stock_bajo AS
SELECT id_producto, nombre, stock, precio
  FROM PRODUCTOS
 WHERE stock <= 5;

-- VISTA 02: Ventas detalladas con cliente y empleado
CREATE OR REPLACE VIEW v_ventas_detalladas AS
SELECT v.id_venta,
       v.fecha_venta,
       c.nombre AS cliente,
       e.nombre AS empleado,
       v.total
  FROM VENTAS v
  JOIN CLIENTES  c ON c.id_cliente  = v.id_cliente
  JOIN EMPLEADOS e ON e.id_empleado = v.id_empleado;

-- VISTA 03: Historial de compras por cliente (RF-07)
CREATE OR REPLACE VIEW v_historial_cliente AS
SELECT c.id_cliente,
       c.nombre AS cliente,
       v.id_venta,
       v.fecha_venta,
       p.nombre AS producto,
       d.cantidad,
       d.subtotal
  FROM CLIENTES c
  JOIN VENTAS v        ON v.id_cliente  = c.id_cliente
  JOIN DETALLE_VENTA d ON d.id_venta    = v.id_venta
  JOIN PRODUCTOS p     ON p.id_producto = d.id_producto;

-- VISTA 04: Inventario valorizado (existencias, RF-09)
CREATE OR REPLACE VIEW v_inventario_valorizado AS
SELECT p.id_producto,
       p.nombre,
       p.stock,
       p.precio,
       (p.stock * p.precio) AS valor_total,
       pr.nombre AS proveedor
  FROM PRODUCTOS p
  LEFT JOIN PROVEEDORES pr ON pr.id_proveedor = p.id_proveedor;

-- VISTA 05: Resumen de ventas por empleado
CREATE OR REPLACE VIEW v_ventas_por_empleado AS
SELECT e.id_empleado,
       e.nombre AS empleado,
       COUNT(v.id_venta)     AS cantidad_ventas,
       NVL(SUM(v.total), 0)  AS monto_total
  FROM EMPLEADOS e
  LEFT JOIN VENTAS v ON v.id_empleado = e.id_empleado
 GROUP BY e.id_empleado, e.nombre;

-- VISTA 06: Productos por proveedor
CREATE OR REPLACE VIEW v_productos_proveedor AS
SELECT pr.id_proveedor,
       pr.nombre AS proveedor,
       p.id_producto,
       p.nombre AS producto,
       p.stock,
       p.precio
  FROM PROVEEDORES pr
  JOIN PRODUCTOS p ON p.id_proveedor = pr.id_proveedor;
