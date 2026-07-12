-- =====================================================================
-- SISCORE CR - Script 02: Procedimientos almacenados (CRUD)
-- Total: 26 procedimientos (4 CRUD por cada una de las 6 tablas + 2 extra)
-- Toda operacion sobre la BD se ejecuta via procedimientos, sin
-- consultas directas en el codigo cliente (requisito del Avance 2).
-- =====================================================================

-- ============================ CLIENTES ===============================

-- PROC 01: Insertar cliente
CREATE OR REPLACE PROCEDURE sp_cliente_insertar (
    p_nombre   IN VARCHAR2,
    p_telefono IN VARCHAR2,
    p_correo   IN VARCHAR2,
    p_id_out   OUT NUMBER
) AS
BEGIN
    INSERT INTO CLIENTES (id_cliente, nombre, telefono, correo)
    VALUES (seq_clientes.NEXTVAL, p_nombre, p_telefono, p_correo)
    RETURNING id_cliente INTO p_id_out;
    COMMIT;
END sp_cliente_insertar;
/

-- PROC 02: Consultar clientes (retorna cursor de referencia)
CREATE OR REPLACE PROCEDURE sp_cliente_consultar (
    p_cursor OUT SYS_REFCURSOR
) AS
BEGIN
    OPEN p_cursor FOR
        SELECT id_cliente, nombre, telefono, correo
        FROM CLIENTES ORDER BY id_cliente;
END sp_cliente_consultar;
/

-- PROC 03: Actualizar cliente
CREATE OR REPLACE PROCEDURE sp_cliente_actualizar (
    p_id       IN NUMBER,
    p_nombre   IN VARCHAR2,
    p_telefono IN VARCHAR2,
    p_correo   IN VARCHAR2
) AS
BEGIN
    UPDATE CLIENTES
       SET nombre = p_nombre, telefono = p_telefono, correo = p_correo
     WHERE id_cliente = p_id;
    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Cliente no encontrado: ' || p_id);
    END IF;
    COMMIT;
END sp_cliente_actualizar;
/

-- PROC 04: Eliminar cliente
CREATE OR REPLACE PROCEDURE sp_cliente_eliminar (p_id IN NUMBER) AS
BEGIN
    DELETE FROM CLIENTES WHERE id_cliente = p_id;
    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Cliente no encontrado: ' || p_id);
    END IF;
    COMMIT;
END sp_cliente_eliminar;
/

-- ============================ EMPLEADOS ==============================

-- PROC 05: Insertar empleado
CREATE OR REPLACE PROCEDURE sp_empleado_insertar (
    p_nombre IN VARCHAR2,
    p_puesto IN VARCHAR2,
    p_id_out OUT NUMBER
) AS
BEGIN
    INSERT INTO EMPLEADOS (id_empleado, nombre, puesto)
    VALUES (seq_empleados.NEXTVAL, p_nombre, p_puesto)
    RETURNING id_empleado INTO p_id_out;
    COMMIT;
END sp_empleado_insertar;
/

-- PROC 06: Consultar empleados
CREATE OR REPLACE PROCEDURE sp_empleado_consultar (
    p_cursor OUT SYS_REFCURSOR
) AS
BEGIN
    OPEN p_cursor FOR
        SELECT id_empleado, nombre, puesto FROM EMPLEADOS ORDER BY id_empleado;
END sp_empleado_consultar;
/

-- PROC 07: Actualizar empleado
CREATE OR REPLACE PROCEDURE sp_empleado_actualizar (
    p_id     IN NUMBER,
    p_nombre IN VARCHAR2,
    p_puesto IN VARCHAR2
) AS
BEGIN
    UPDATE EMPLEADOS SET nombre = p_nombre, puesto = p_puesto
     WHERE id_empleado = p_id;
    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Empleado no encontrado: ' || p_id);
    END IF;
    COMMIT;
END sp_empleado_actualizar;
/

-- PROC 08: Eliminar empleado
CREATE OR REPLACE PROCEDURE sp_empleado_eliminar (p_id IN NUMBER) AS
BEGIN
    DELETE FROM EMPLEADOS WHERE id_empleado = p_id;
    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Empleado no encontrado: ' || p_id);
    END IF;
    COMMIT;
END sp_empleado_eliminar;
/

-- =========================== PROVEEDORES =============================

-- PROC 09: Insertar proveedor
CREATE OR REPLACE PROCEDURE sp_proveedor_insertar (
    p_nombre   IN VARCHAR2,
    p_telefono IN VARCHAR2,
    p_correo   IN VARCHAR2,
    p_id_out   OUT NUMBER
) AS
BEGIN
    INSERT INTO PROVEEDORES (id_proveedor, nombre, telefono, correo)
    VALUES (seq_proveedores.NEXTVAL, p_nombre, p_telefono, p_correo)
    RETURNING id_proveedor INTO p_id_out;
    COMMIT;
END sp_proveedor_insertar;
/

-- PROC 10: Consultar proveedores
CREATE OR REPLACE PROCEDURE sp_proveedor_consultar (
    p_cursor OUT SYS_REFCURSOR
) AS
BEGIN
    OPEN p_cursor FOR
        SELECT id_proveedor, nombre, telefono, correo
        FROM PROVEEDORES ORDER BY id_proveedor;
END sp_proveedor_consultar;
/

-- PROC 11: Actualizar proveedor
CREATE OR REPLACE PROCEDURE sp_proveedor_actualizar (
    p_id       IN NUMBER,
    p_nombre   IN VARCHAR2,
    p_telefono IN VARCHAR2,
    p_correo   IN VARCHAR2
) AS
BEGIN
    UPDATE PROVEEDORES
       SET nombre = p_nombre, telefono = p_telefono, correo = p_correo
     WHERE id_proveedor = p_id;
    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20003, 'Proveedor no encontrado: ' || p_id);
    END IF;
    COMMIT;
END sp_proveedor_actualizar;
/

-- PROC 12: Eliminar proveedor
CREATE OR REPLACE PROCEDURE sp_proveedor_eliminar (p_id IN NUMBER) AS
BEGIN
    DELETE FROM PROVEEDORES WHERE id_proveedor = p_id;
    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20003, 'Proveedor no encontrado: ' || p_id);
    END IF;
    COMMIT;
END sp_proveedor_eliminar;
/

-- ============================ PRODUCTOS ==============================

-- PROC 13: Insertar producto
CREATE OR REPLACE PROCEDURE sp_producto_insertar (
    p_nombre      IN VARCHAR2,
    p_descripcion IN VARCHAR2,
    p_precio      IN NUMBER,
    p_stock       IN NUMBER,
    p_proveedor   IN NUMBER,
    p_id_out      OUT NUMBER
) AS
BEGIN
    INSERT INTO PRODUCTOS (id_producto, nombre, descripcion, precio, stock, id_proveedor)
    VALUES (seq_productos.NEXTVAL, p_nombre, p_descripcion, p_precio, p_stock, p_proveedor)
    RETURNING id_producto INTO p_id_out;
    COMMIT;
END sp_producto_insertar;
/

-- PROC 14: Consultar productos
CREATE OR REPLACE PROCEDURE sp_producto_consultar (
    p_cursor OUT SYS_REFCURSOR
) AS
BEGIN
    OPEN p_cursor FOR
        SELECT id_producto, nombre, descripcion, precio, stock, id_proveedor
        FROM PRODUCTOS ORDER BY id_producto;
END sp_producto_consultar;
/

-- PROC 15: Actualizar producto
CREATE OR REPLACE PROCEDURE sp_producto_actualizar (
    p_id          IN NUMBER,
    p_nombre      IN VARCHAR2,
    p_descripcion IN VARCHAR2,
    p_precio      IN NUMBER,
    p_stock       IN NUMBER,
    p_proveedor   IN NUMBER
) AS
BEGIN
    UPDATE PRODUCTOS
       SET nombre = p_nombre, descripcion = p_descripcion,
           precio = p_precio, stock = p_stock, id_proveedor = p_proveedor
     WHERE id_producto = p_id;
    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20004, 'Producto no encontrado: ' || p_id);
    END IF;
    COMMIT;
END sp_producto_actualizar;
/

-- PROC 16: Eliminar producto
CREATE OR REPLACE PROCEDURE sp_producto_eliminar (p_id IN NUMBER) AS
BEGIN
    DELETE FROM PRODUCTOS WHERE id_producto = p_id;
    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20004, 'Producto no encontrado: ' || p_id);
    END IF;
    COMMIT;
END sp_producto_eliminar;
/

-- ============================== VENTAS ===============================

-- PROC 17: Insertar venta (encabezado)
CREATE OR REPLACE PROCEDURE sp_venta_insertar (
    p_id_cliente  IN NUMBER,
    p_id_empleado IN NUMBER,
    p_id_out      OUT NUMBER
) AS
BEGIN
    INSERT INTO VENTAS (id_venta, fecha_venta, total, id_cliente, id_empleado)
    VALUES (seq_ventas.NEXTVAL, SYSDATE, 0, p_id_cliente, p_id_empleado)
    RETURNING id_venta INTO p_id_out;
    COMMIT;
END sp_venta_insertar;
/

-- PROC 18: Consultar ventas
CREATE OR REPLACE PROCEDURE sp_venta_consultar (
    p_cursor OUT SYS_REFCURSOR
) AS
BEGIN
    OPEN p_cursor FOR
        SELECT id_venta, fecha_venta, total, id_cliente, id_empleado
        FROM VENTAS ORDER BY fecha_venta DESC;
END sp_venta_consultar;
/

-- PROC 19: Actualizar venta
CREATE OR REPLACE PROCEDURE sp_venta_actualizar (
    p_id          IN NUMBER,
    p_id_cliente  IN NUMBER,
    p_id_empleado IN NUMBER
) AS
BEGIN
    UPDATE VENTAS SET id_cliente = p_id_cliente, id_empleado = p_id_empleado
     WHERE id_venta = p_id;
    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20005, 'Venta no encontrada: ' || p_id);
    END IF;
    COMMIT;
END sp_venta_actualizar;
/

-- PROC 20: Eliminar venta (elimina detalles por ON DELETE CASCADE)
CREATE OR REPLACE PROCEDURE sp_venta_eliminar (p_id IN NUMBER) AS
BEGIN
    DELETE FROM VENTAS WHERE id_venta = p_id;
    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20005, 'Venta no encontrada: ' || p_id);
    END IF;
    COMMIT;
END sp_venta_eliminar;
/

-- =========================== DETALLE_VENTA ===========================

-- PROC 21: Insertar detalle de venta
CREATE OR REPLACE PROCEDURE sp_detalle_insertar (
    p_id_venta    IN NUMBER,
    p_id_producto IN NUMBER,
    p_cantidad    IN NUMBER,
    p_id_out      OUT NUMBER
) AS
    v_precio PRODUCTOS.precio%TYPE;
BEGIN
    SELECT precio INTO v_precio FROM PRODUCTOS WHERE id_producto = p_id_producto;

    INSERT INTO DETALLE_VENTA (id_detalle, id_venta, id_producto, cantidad, precio_unitario)
    VALUES (seq_detalle_venta.NEXTVAL, p_id_venta, p_id_producto, p_cantidad, v_precio)
    RETURNING id_detalle INTO p_id_out;

    -- Recalcular el total del encabezado
    UPDATE VENTAS v
       SET v.total = (SELECT NVL(SUM(d.subtotal), 0)
                        FROM DETALLE_VENTA d
                       WHERE d.id_venta = p_id_venta)
     WHERE v.id_venta = p_id_venta;
    COMMIT;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20006, 'Producto no existe: ' || p_id_producto);
END sp_detalle_insertar;
/

-- PROC 22: Consultar detalles de una venta
CREATE OR REPLACE PROCEDURE sp_detalle_consultar (
    p_id_venta IN NUMBER,
    p_cursor   OUT SYS_REFCURSOR
) AS
BEGIN
    OPEN p_cursor FOR
        SELECT id_detalle, id_venta, id_producto, cantidad, precio_unitario, subtotal
        FROM DETALLE_VENTA WHERE id_venta = p_id_venta ORDER BY id_detalle;
END sp_detalle_consultar;
/

-- PROC 23: Actualizar detalle de venta
CREATE OR REPLACE PROCEDURE sp_detalle_actualizar (
    p_id       IN NUMBER,
    p_cantidad IN NUMBER
) AS
BEGIN
    UPDATE DETALLE_VENTA SET cantidad = p_cantidad WHERE id_detalle = p_id;
    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20007, 'Detalle no encontrado: ' || p_id);
    END IF;
    COMMIT;
END sp_detalle_actualizar;
/

-- PROC 24: Eliminar detalle de venta
CREATE OR REPLACE PROCEDURE sp_detalle_eliminar (p_id IN NUMBER) AS
BEGIN
    DELETE FROM DETALLE_VENTA WHERE id_detalle = p_id;
    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20007, 'Detalle no encontrado: ' || p_id);
    END IF;
    COMMIT;
END sp_detalle_eliminar;
/

-- ======================= PROCESOS DE NEGOCIO =========================

-- PROC 25: Registrar venta completa (encabezado + detalle en una transaccion)
CREATE OR REPLACE PROCEDURE sp_registrar_venta_completa (
    p_id_cliente  IN NUMBER,
    p_id_empleado IN NUMBER,
    p_id_producto IN NUMBER,
    p_cantidad    IN NUMBER,
    p_id_venta    OUT NUMBER
) AS
    v_precio PRODUCTOS.precio%TYPE;
BEGIN
    SELECT precio INTO v_precio FROM PRODUCTOS WHERE id_producto = p_id_producto;

    INSERT INTO VENTAS (id_venta, fecha_venta, total, id_cliente, id_empleado)
    VALUES (seq_ventas.NEXTVAL, SYSDATE, 0, p_id_cliente, p_id_empleado)
    RETURNING id_venta INTO p_id_venta;

    INSERT INTO DETALLE_VENTA (id_detalle, id_venta, id_producto, cantidad, precio_unitario)
    VALUES (seq_detalle_venta.NEXTVAL, p_id_venta, p_id_producto, p_cantidad, v_precio);

    UPDATE VENTAS SET total = v_precio * p_cantidad WHERE id_venta = p_id_venta;
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END sp_registrar_venta_completa;
/

-- PROC 26: Ajustar stock de un producto (entradas de inventario)
CREATE OR REPLACE PROCEDURE sp_ajustar_stock (
    p_id_producto IN NUMBER,
    p_cantidad    IN NUMBER  -- positivo = entrada, negativo = salida
) AS
BEGIN
    UPDATE PRODUCTOS SET stock = stock + p_cantidad
     WHERE id_producto = p_id_producto;
    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20004, 'Producto no encontrado: ' || p_id_producto);
    END IF;
    COMMIT;
END sp_ajustar_stock;
/
