-- =====================================================================
-- SISCORE CR - Sistema de Gestion de Inventario y Ventas
-- Script 01: Creacion de tablas y secuencias
-- Curso: Lenguaje de Base de Datos - Universidad Fidelitas
-- Grupo 29: Jose Daniel Rocha Mora, Juan Jose Umana Arce,
--           Gustavo Adolfo Guzman Morales
-- =====================================================================

-- ============================ SECUENCIAS =============================
CREATE SEQUENCE seq_clientes      START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_empleados     START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_proveedores   START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_productos     START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_ventas        START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_detalle_venta START WITH 1 INCREMENT BY 1 NOCACHE;

-- ============================== TABLAS ===============================

CREATE TABLE CLIENTES (
    id_cliente   NUMBER        PRIMARY KEY,
    nombre       VARCHAR2(100) NOT NULL,
    telefono     VARCHAR2(20),
    correo       VARCHAR2(100)
);

CREATE TABLE EMPLEADOS (
    id_empleado  NUMBER        PRIMARY KEY,
    nombre       VARCHAR2(100) NOT NULL,
    puesto       VARCHAR2(50)
);

CREATE TABLE PROVEEDORES (
    id_proveedor NUMBER        PRIMARY KEY,
    nombre       VARCHAR2(100) NOT NULL,
    telefono     VARCHAR2(20),
    correo       VARCHAR2(100)
);

CREATE TABLE PRODUCTOS (
    id_producto  NUMBER        PRIMARY KEY,
    nombre       VARCHAR2(100) NOT NULL,
    descripcion  VARCHAR2(255),
    precio       NUMBER(10,2)  NOT NULL CHECK (precio >= 0),
    stock        NUMBER        DEFAULT 0 NOT NULL CHECK (stock >= 0),
    id_proveedor NUMBER,
    CONSTRAINT fk_prod_proveedor FOREIGN KEY (id_proveedor)
        REFERENCES PROVEEDORES (id_proveedor) ON DELETE SET NULL
);

CREATE TABLE VENTAS (
    id_venta     NUMBER        PRIMARY KEY,
    fecha_venta  DATE          DEFAULT SYSDATE NOT NULL,
    total        NUMBER(12,2)  DEFAULT 0,
    id_cliente   NUMBER        NOT NULL,
    id_empleado  NUMBER        NOT NULL,
    CONSTRAINT fk_venta_cliente FOREIGN KEY (id_cliente)
        REFERENCES CLIENTES (id_cliente),
    CONSTRAINT fk_venta_empleado FOREIGN KEY (id_empleado)
        REFERENCES EMPLEADOS (id_empleado)
);

CREATE TABLE DETALLE_VENTA (
    id_detalle      NUMBER       PRIMARY KEY,
    id_venta        NUMBER       NOT NULL,
    id_producto     NUMBER       NOT NULL,
    cantidad        NUMBER       NOT NULL CHECK (cantidad > 0),
    precio_unitario NUMBER(10,2) NOT NULL,
    subtotal        NUMBER(12,2),
    CONSTRAINT fk_det_venta FOREIGN KEY (id_venta)
        REFERENCES VENTAS (id_venta) ON DELETE CASCADE,
    CONSTRAINT fk_det_producto FOREIGN KEY (id_producto)
        REFERENCES PRODUCTOS (id_producto)
);

-- ========================= DATOS DE PRUEBA ===========================
INSERT INTO CLIENTES VALUES (seq_clientes.NEXTVAL, 'Maria Fernandez', '8888-1111', 'maria@gmail.com');
INSERT INTO CLIENTES VALUES (seq_clientes.NEXTVAL, 'Carlos Jimenez', '8888-2222', 'carlos@gmail.com');
INSERT INTO EMPLEADOS VALUES (seq_empleados.NEXTVAL, 'Laura Solano', 'Vendedora');
INSERT INTO EMPLEADOS VALUES (seq_empleados.NEXTVAL, 'Pedro Mora', 'Cajero');
INSERT INTO PROVEEDORES VALUES (seq_proveedores.NEXTVAL, 'TecnoImport CR', '2222-3333', 'ventas@tecnoimport.cr');
INSERT INTO PROVEEDORES VALUES (seq_proveedores.NEXTVAL, 'Distribuidora HW', '2222-4444', 'info@dhw.cr');
INSERT INTO PRODUCTOS VALUES (seq_productos.NEXTVAL, 'Laptop Lenovo LOQ', 'Laptop gamer RTX 5050', 850000, 10, 1);
INSERT INTO PRODUCTOS VALUES (seq_productos.NEXTVAL, 'Monitor LG 24"', 'Monitor IPS Full HD', 95000, 25, 1);
INSERT INTO PRODUCTOS VALUES (seq_productos.NEXTVAL, 'Memoria USB 64GB', 'USB 3.0 Kingston', 7500, 100, 2);
COMMIT;
