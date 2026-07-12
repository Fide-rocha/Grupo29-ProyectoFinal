-- =====================================================================
-- SISCORE CR - Script 07: Paquetes (Packages)
-- Total: 5 paquetes (avance del 50% de los 10 requeridos)
-- =====================================================================

-- ========================= PAQUETE 01: CLIENTES ======================
CREATE OR REPLACE PACKAGE pkg_clientes AS
    PROCEDURE registrar (p_nombre VARCHAR2, p_telefono VARCHAR2,
                         p_correo VARCHAR2, p_id OUT NUMBER);
    FUNCTION existe (p_id NUMBER) RETURN BOOLEAN;
    FUNCTION obtener_correo (p_id NUMBER) RETURN VARCHAR2;
END pkg_clientes;
/
CREATE OR REPLACE PACKAGE BODY pkg_clientes AS
    PROCEDURE registrar (p_nombre VARCHAR2, p_telefono VARCHAR2,
                         p_correo VARCHAR2, p_id OUT NUMBER) IS
    BEGIN
        sp_cliente_insertar(p_nombre, p_telefono, p_correo, p_id);
    END registrar;

    FUNCTION existe (p_id NUMBER) RETURN BOOLEAN IS
        v_count NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_count FROM CLIENTES WHERE id_cliente = p_id;
        RETURN v_count > 0;
    END existe;

    FUNCTION obtener_correo (p_id NUMBER) RETURN VARCHAR2 IS
        v_correo CLIENTES.correo%TYPE;
    BEGIN
        SELECT correo INTO v_correo FROM CLIENTES WHERE id_cliente = p_id;
        RETURN v_correo;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN RETURN NULL;
    END obtener_correo;
END pkg_clientes;
/

-- ======================= PAQUETE 02: INVENTARIO ======================
CREATE OR REPLACE PACKAGE pkg_inventario AS
    c_stock_minimo CONSTANT NUMBER := 5;
    PROCEDURE entrada_producto (p_id_producto NUMBER, p_cantidad NUMBER);
    FUNCTION hay_stock (p_id_producto NUMBER, p_cantidad NUMBER) RETURN BOOLEAN;
    PROCEDURE alerta_stock_bajo;
END pkg_inventario;
/
CREATE OR REPLACE PACKAGE BODY pkg_inventario AS
    PROCEDURE entrada_producto (p_id_producto NUMBER, p_cantidad NUMBER) IS
    BEGIN
        IF p_cantidad <= 0 THEN
            RAISE_APPLICATION_ERROR(-20020, 'La cantidad debe ser positiva');
        END IF;
        sp_ajustar_stock(p_id_producto, p_cantidad);
    END entrada_producto;

    FUNCTION hay_stock (p_id_producto NUMBER, p_cantidad NUMBER) RETURN BOOLEAN IS
    BEGIN
        RETURN fn_verificar_stock(p_id_producto, p_cantidad) = 'DISPONIBLE';
    END hay_stock;

    PROCEDURE alerta_stock_bajo IS
    BEGIN
        sp_cur_productos_agotandose(c_stock_minimo);
    END alerta_stock_bajo;
END pkg_inventario;
/

-- ========================= PAQUETE 03: VENTAS ========================
CREATE OR REPLACE PACKAGE pkg_ventas AS
    PROCEDURE nueva_venta (p_id_cliente NUMBER, p_id_empleado NUMBER,
                           p_id_producto NUMBER, p_cantidad NUMBER,
                           p_id_venta OUT NUMBER);
    PROCEDURE agregar_producto (p_id_venta NUMBER, p_id_producto NUMBER,
                                p_cantidad NUMBER);
    FUNCTION total_venta (p_id_venta NUMBER) RETURN NUMBER;
END pkg_ventas;
/
CREATE OR REPLACE PACKAGE BODY pkg_ventas AS
    PROCEDURE nueva_venta (p_id_cliente NUMBER, p_id_empleado NUMBER,
                           p_id_producto NUMBER, p_cantidad NUMBER,
                           p_id_venta OUT NUMBER) IS
    BEGIN
        IF NOT pkg_inventario.hay_stock(p_id_producto, p_cantidad) THEN
            RAISE_APPLICATION_ERROR(-20021, 'Stock insuficiente para la venta');
        END IF;
        sp_registrar_venta_completa(p_id_cliente, p_id_empleado,
                                    p_id_producto, p_cantidad, p_id_venta);
    END nueva_venta;

    PROCEDURE agregar_producto (p_id_venta NUMBER, p_id_producto NUMBER,
                                p_cantidad NUMBER) IS
        v_id_detalle NUMBER;
    BEGIN
        sp_detalle_insertar(p_id_venta, p_id_producto, p_cantidad, v_id_detalle);
    END agregar_producto;

    FUNCTION total_venta (p_id_venta NUMBER) RETURN NUMBER IS
        v_total VENTAS.total%TYPE;
    BEGIN
        SELECT total INTO v_total FROM VENTAS WHERE id_venta = p_id_venta;
        RETURN v_total;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN RETURN 0;
    END total_venta;
END pkg_ventas;
/

-- ======================== PAQUETE 04: REPORTES =======================
CREATE OR REPLACE PACKAGE pkg_reportes AS
    PROCEDURE reporte_diario;
    PROCEDURE reporte_periodo (p_inicio DATE, p_fin DATE);
    PROCEDURE reporte_inventario;
END pkg_reportes;
/
CREATE OR REPLACE PACKAGE BODY pkg_reportes AS
    PROCEDURE reporte_diario IS
    BEGIN
        sp_cur_ventas_del_dia;
    END reporte_diario;

    PROCEDURE reporte_periodo (p_inicio DATE, p_fin DATE) IS
    BEGIN
        sp_cur_ventas_por_periodo(p_inicio, p_fin);
        DBMS_OUTPUT.PUT_LINE('TOTAL PERIODO: ' ||
            fn_total_ventas_periodo(p_inicio, p_fin));
    END reporte_periodo;

    PROCEDURE reporte_inventario IS
    BEGIN
        sp_cur_reporte_inventario;
    END reporte_inventario;
END pkg_reportes;
/

-- ====================== PAQUETE 05: UTILIDADES =======================
CREATE OR REPLACE PACKAGE pkg_utilidades AS
    FUNCTION formatear_colones (p_monto NUMBER) RETURN VARCHAR2;
    FUNCTION validar_correo (p_correo VARCHAR2) RETURN BOOLEAN;
    PROCEDURE log_evento (p_mensaje VARCHAR2);
END pkg_utilidades;
/
CREATE OR REPLACE PACKAGE BODY pkg_utilidades AS
    FUNCTION formatear_colones (p_monto NUMBER) RETURN VARCHAR2 IS
    BEGIN
        RETURN 'CRC ' || TO_CHAR(NVL(p_monto, 0), 'FM999G999G999D00');
    END formatear_colones;

    FUNCTION validar_correo (p_correo VARCHAR2) RETURN BOOLEAN IS
    BEGIN
        RETURN REGEXP_LIKE(p_correo, '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$');
    END validar_correo;

    PROCEDURE log_evento (p_mensaje VARCHAR2) IS
    BEGIN
        DBMS_OUTPUT.PUT_LINE('[' || TO_CHAR(SYSDATE, 'DD/MM/YYYY HH24:MI:SS') ||
                             '] ' || p_mensaje);
    END log_evento;
END pkg_utilidades;
/
