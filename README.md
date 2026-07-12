# Siscore CR — Sistema de Gestión de Inventario y Ventas

Proyecto final del curso **Lenguaje de Base de Datos** — Universidad Fidélitas.

**Grupo 29:**
- Jose Daniel Rocha Mora
- Juan José Umaña Arce
- Gustavo Adolfo Guzmán Morales

**Profesor:** Gabriel Benavidez López

## Descripción

Sistema de gestión de inventario y ventas para la empresa Siscore CR (Heredia, Costa Rica), desarrollado sobre **Oracle Database** con lógica de negocio en **PL/SQL** y aplicación cliente en **Java (JDBC)**.

Toda operación sobre la base de datos se ejecuta mediante **procedimientos almacenados, funciones, paquetes, cursores y triggers** — no se utilizan consultas SQL directas en el código cliente.

## Estructura del repositorio

```
siscore-cr/
├── sql/
│   ├── 01_tablas_secuencias.sql    # 6 tablas + 6 secuencias + datos de prueba
│   ├── 02_procedimientos_crud.sql  # 26 procedimientos almacenados (CRUD completo)
│   ├── 03_funciones.sql            # 8 funciones
│   ├── 04_vistas.sql               # 6 vistas
│   ├── 05_triggers.sql             # 3 triggers
│   ├── 06_cursores.sql             # 8 cursores explícitos
│   └── 07_paquetes.sql             # 5 paquetes (spec + body)
├── java/
│   ├── ConexionOracle.java         # Conexión JDBC (driver Thin, ojdbc11)
│   ├── ClienteDAO.java             # CRUD de clientes vía CallableStatement
│   ├── VentaDAO.java               # Ventas vía paquete pkg_ventas
│   └── Main.java                   # Demostración del flujo completo
└── README.md
```

## Estado del avance (Avance 2 — 50% del código)

| Objeto | Requerido (final) | Entregado (50%) |
|---|---|---|
| Procedimientos almacenados | 25 | 26 ✅ |
| Vistas | 10 | 6 |
| Funciones | 15 | 8 |
| Paquetes | 10 | 5 |
| Triggers | 5 | 3 |
| Cursores | 15 | 8 |

## Instalación

1. Ejecutar los scripts SQL **en orden** (01 → 07) en Oracle Database 21c (SQL Developer o SQL*Plus).
2. Agregar el driver `ojdbc11.jar` al CLASSPATH del proyecto Java.
3. Ajustar credenciales en `ConexionOracle.java`.
4. Compilar y ejecutar `Main.java`.
