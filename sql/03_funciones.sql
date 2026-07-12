-- =====================================================================
-- SISCORE CR - Script 03: Funciones PL/SQL
-- Total: 8 funciones (50% de las 15 requeridas para el proyecto final)
-- =====================================================================

-- FUNC 01: Calcular subtotal de una linea de detalle
CREATE OR REPLACE FUNCTION fn_calcular_subtotal (
    p_cantidad IN NUMBER,
    p_precio   IN NUMBER
) RETURN NUMBER AS
BEGIN
    RETURN NVL(p_cantidad, 0) * NVL(p_precio, 0);
END fn_calcular_subtotal;
/

-- FUNC 02: Verificar disponibilidad de stock antes de una venta
CREATE OR REPLACE FUNCTION fn_verificar_stock (
    p_id_producto IN NUMBER,
    p_cantidad    IN NUMBER
) RETURN VARCHAR2 AS
    v_stock PRODUCTOS.stock%TYPE;
BEGIN
    SELECT stock INTO v_stock FROM PRODUCTOS WHERE id_producto = p_id_producto;
    IF v_stock >= p_cantidad THEN
        RETURN 'DISPONIBLE';
    ELSE
        RETURN 'INSUFICIENTE';
    END IF;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN 'NO_EXISTE';
END fn_verificar_stock;
/

-- FUNC 03: Obtener el stock actual de un producto
CREATE OR REPLACE FUNCTION fn_stock_actual (
    p_id_producto IN NUMBER
) RETURN NUMBER AS
    v_stock PRODUCTOS.stock%TYPE;
BEGIN
    SELECT stock INTO v_stock FROM PRODUCTOS WHERE id_producto = p_id_producto;
    RETURN v_stock;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN -1;
END fn_stock_actual;
/

-- FUNC 04: Total de ventas acumulado en un periodo
CREATE OR REPLACE FUNCTION fn_total_ventas_periodo (
    p_fecha_inicio IN DATE,
    p_fecha_fin    IN DATE
) RETURN NUMBER AS
    v_total NUMBER;
BEGIN
    SELECT NVL(SUM(total), 0) INTO v_total
      FROM VENTAS
     WHERE fecha_venta BETWEEN p_fecha_inicio AND p_fecha_fin;
    RETURN v_total;
END fn_total_ventas_periodo;
/

-- FUNC 05: Obtener el nombre de un cliente por su ID
CREATE OR REPLACE FUNCTION fn_nombre_cliente (
    p_id_cliente IN NUMBER
) RETURN VARCHAR2 AS
    v_nombre CLIENTES.nombre%TYPE;
BEGIN
    SELECT nombre INTO v_nombre FROM CLIENTES WHERE id_cliente = p_id_cliente;
    RETURN v_nombre;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN 'CLIENTE NO REGISTRADO';
END fn_nombre_cliente;
/

-- FUNC 06: Contar la cantidad de ventas realizadas a un cliente
CREATE OR REPLACE FUNCTION fn_contar_ventas_cliente (
    p_id_cliente IN NUMBER
) RETURN NUMBER AS
    v_cantidad NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_cantidad FROM VENTAS WHERE id_cliente = p_id_cliente;
    RETURN v_cantidad;
END fn_contar_ventas_cliente;
/

-- FUNC 07: Obtener el precio vigente de un producto
CREATE OR REPLACE FUNCTION fn_precio_producto (
    p_id_producto IN NUMBER
) RETURN NUMBER AS
    v_precio PRODUCTOS.precio%TYPE;
BEGIN
    SELECT precio INTO v_precio FROM PRODUCTOS WHERE id_producto = p_id_producto;
    RETURN v_precio;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN NULL;
END fn_precio_producto;
/

-- FUNC 08: Calcular el valor total del inventario (precio x stock)
CREATE OR REPLACE FUNCTION fn_valor_inventario
RETURN NUMBER AS
    v_valor NUMBER;
BEGIN
    SELECT NVL(SUM(precio * stock), 0) INTO v_valor FROM PRODUCTOS;
    RETURN v_valor;
END fn_valor_inventario;
/
