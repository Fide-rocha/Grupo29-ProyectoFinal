-- =====================================================================
-- SISCORE CR - Script 05: Triggers (Disparadores)
-- Total: 3 triggers (avance del 50% de los 5 requeridos)
-- =====================================================================

-- TRIGGER 01: Calcular subtotal automaticamente al insertar/actualizar
-- un detalle de venta (usa la funcion fn_calcular_subtotal)
CREATE OR REPLACE TRIGGER trg_calcular_subtotal
BEFORE INSERT OR UPDATE OF cantidad, precio_unitario ON DETALLE_VENTA
FOR EACH ROW
BEGIN
    :NEW.subtotal := fn_calcular_subtotal(:NEW.cantidad, :NEW.precio_unitario);
END;
/

-- TRIGGER 02: Validar y descontar stock automaticamente al registrar
-- una venta (RF-05). Impide vender sin existencias suficientes.
CREATE OR REPLACE TRIGGER trg_descontar_stock
AFTER INSERT ON DETALLE_VENTA
FOR EACH ROW
DECLARE
    v_stock PRODUCTOS.stock%TYPE;
BEGIN
    SELECT stock INTO v_stock FROM PRODUCTOS
     WHERE id_producto = :NEW.id_producto;

    IF v_stock < :NEW.cantidad THEN
        RAISE_APPLICATION_ERROR(-20010,
            'Stock insuficiente para el producto ' || :NEW.id_producto ||
            '. Disponible: ' || v_stock || ', solicitado: ' || :NEW.cantidad);
    END IF;

    UPDATE PRODUCTOS
       SET stock = stock - :NEW.cantidad
     WHERE id_producto = :NEW.id_producto;
END;
/

-- TRIGGER 03: Devolver stock al eliminar un detalle de venta
-- (anulacion o correccion de una venta)
CREATE OR REPLACE TRIGGER trg_devolver_stock
AFTER DELETE ON DETALLE_VENTA
FOR EACH ROW
BEGIN
    UPDATE PRODUCTOS
       SET stock = stock + :OLD.cantidad
     WHERE id_producto = :OLD.id_producto;
END;
/
