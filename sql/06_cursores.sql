-- =====================================================================
-- SISCORE CR - Script 06: Cursores explicitos
-- Total: 8 cursores (avance del 50% de los 15 requeridos)
-- Cada procedimiento declara y recorre un cursor explicito con
-- OPEN / FETCH / CLOSE o cursor FOR LOOP, e imprime con DBMS_OUTPUT.
-- =====================================================================

-- CURSOR 01: Listar todos los clientes
CREATE OR REPLACE PROCEDURE sp_cur_listar_clientes AS
    CURSOR c_clientes IS
        SELECT id_cliente, nombre, correo FROM CLIENTES ORDER BY nombre;
    v_reg c_clientes%ROWTYPE;
BEGIN
    OPEN c_clientes;
    LOOP
        FETCH c_clientes INTO v_reg;
        EXIT WHEN c_clientes%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(v_reg.id_cliente || ' - ' || v_reg.nombre ||
                             ' (' || NVL(v_reg.correo, 'sin correo') || ')');
    END LOOP;
    CLOSE c_clientes;
END sp_cur_listar_clientes;
/

-- CURSOR 02: Productos con stock por agotarse
CREATE OR REPLACE PROCEDURE sp_cur_productos_agotandose (
    p_limite IN NUMBER DEFAULT 5
) AS
    CURSOR c_prod (cp_limite NUMBER) IS
        SELECT nombre, stock FROM PRODUCTOS
         WHERE stock <= cp_limite ORDER BY stock;
BEGIN
    DBMS_OUTPUT.PUT_LINE('--- ALERTA DE INVENTARIO (stock <= ' || p_limite || ') ---');
    FOR v_reg IN c_prod(p_limite) LOOP
        DBMS_OUTPUT.PUT_LINE(v_reg.nombre || ': ' || v_reg.stock || ' unidades');
    END LOOP;
END sp_cur_productos_agotandose;
/

-- CURSOR 03: Ventas del dia actual
CREATE OR REPLACE PROCEDURE sp_cur_ventas_del_dia AS
    CURSOR c_ventas IS
        SELECT id_venta, total, fn_nombre_cliente(id_cliente) AS cliente
          FROM VENTAS
         WHERE TRUNC(fecha_venta) = TRUNC(SYSDATE);
    v_total_dia NUMBER := 0;
BEGIN
    FOR v_reg IN c_ventas LOOP
        DBMS_OUTPUT.PUT_LINE('Venta #' || v_reg.id_venta || ' - ' ||
                             v_reg.cliente || ' - Total: ' || v_reg.total);
        v_total_dia := v_total_dia + v_reg.total;
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('TOTAL DEL DIA: ' || v_total_dia);
END sp_cur_ventas_del_dia;
/

-- CURSOR 04: Historial de compras de un cliente (RF-07)
CREATE OR REPLACE PROCEDURE sp_cur_historial_cliente (
    p_id_cliente IN NUMBER
) AS
    CURSOR c_hist IS
        SELECT v.id_venta, v.fecha_venta, v.total
          FROM VENTAS v
         WHERE v.id_cliente = p_id_cliente
         ORDER BY v.fecha_venta DESC;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Historial de: ' || fn_nombre_cliente(p_id_cliente));
    FOR v_reg IN c_hist LOOP
        DBMS_OUTPUT.PUT_LINE('Venta #' || v_reg.id_venta || ' | ' ||
            TO_CHAR(v_reg.fecha_venta, 'DD/MM/YYYY') || ' | ' || v_reg.total);
    END LOOP;
END sp_cur_historial_cliente;
/

-- CURSOR 05: Reporte de inventario valorizado
CREATE OR REPLACE PROCEDURE sp_cur_reporte_inventario AS
    CURSOR c_inv IS
        SELECT nombre, stock, precio, (stock * precio) AS valor
          FROM PRODUCTOS ORDER BY valor DESC;
BEGIN
    DBMS_OUTPUT.PUT_LINE('--- REPORTE DE INVENTARIO ---');
    FOR v_reg IN c_inv LOOP
        DBMS_OUTPUT.PUT_LINE(RPAD(v_reg.nombre, 30) || ' Stock: ' ||
            v_reg.stock || ' | Valor: ' || v_reg.valor);
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('VALOR TOTAL: ' || fn_valor_inventario());
END sp_cur_reporte_inventario;
/

-- CURSOR 06: Ventas agrupadas por periodo (RF-08)
CREATE OR REPLACE PROCEDURE sp_cur_ventas_por_periodo (
    p_inicio IN DATE,
    p_fin    IN DATE
) AS
    CURSOR c_periodo IS
        SELECT TRUNC(fecha_venta) AS dia,
               COUNT(*) AS cantidad,
               SUM(total) AS monto
          FROM VENTAS
         WHERE fecha_venta BETWEEN p_inicio AND p_fin
         GROUP BY TRUNC(fecha_venta)
         ORDER BY dia;
BEGIN
    FOR v_reg IN c_periodo LOOP
        DBMS_OUTPUT.PUT_LINE(TO_CHAR(v_reg.dia, 'DD/MM/YYYY') || ' | Ventas: ' ||
            v_reg.cantidad || ' | Monto: ' || v_reg.monto);
    END LOOP;
END sp_cur_ventas_por_periodo;
/

-- CURSOR 07: Top de productos mas vendidos
CREATE OR REPLACE PROCEDURE sp_cur_top_productos AS
    CURSOR c_top IS
        SELECT p.nombre, SUM(d.cantidad) AS total_vendido
          FROM DETALLE_VENTA d
          JOIN PRODUCTOS p ON p.id_producto = d.id_producto
         GROUP BY p.nombre
         ORDER BY total_vendido DESC;
    v_pos NUMBER := 0;
BEGIN
    FOR v_reg IN c_top LOOP
        v_pos := v_pos + 1;
        DBMS_OUTPUT.PUT_LINE(v_pos || '. ' || v_reg.nombre ||
                             ' (' || v_reg.total_vendido || ' unidades)');
        EXIT WHEN v_pos = 10;
    END LOOP;
END sp_cur_top_productos;
/

-- CURSOR 08: Clientes frecuentes (mas de N compras)
CREATE OR REPLACE PROCEDURE sp_cur_clientes_frecuentes (
    p_minimo IN NUMBER DEFAULT 2
) AS
    CURSOR c_frec IS
        SELECT c.nombre, COUNT(v.id_venta) AS compras
          FROM CLIENTES c
          JOIN VENTAS v ON v.id_cliente = c.id_cliente
         GROUP BY c.nombre
        HAVING COUNT(v.id_venta) >= p_minimo
         ORDER BY compras DESC;
BEGIN
    DBMS_OUTPUT.PUT_LINE('--- CLIENTES FRECUENTES ---');
    FOR v_reg IN c_frec LOOP
        DBMS_OUTPUT.PUT_LINE(v_reg.nombre || ': ' || v_reg.compras || ' compras');
    END LOOP;
END sp_cur_clientes_frecuentes;
/
