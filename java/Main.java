import java.sql.SQLException;

/**
 * SISCORE CR - Programa de demostracion del Avance 2.
 * Ejecuta las operaciones CRUD contra Oracle Database usando
 * exclusivamente procedimientos almacenados, funciones y paquetes.
 */
public class Main {

    public static void main(String[] args) {
        ClienteDAO clientes = new ClienteDAO();
        VentaDAO ventas = new VentaDAO();

        try {
            // CREATE: registrar un cliente nuevo
            int idCliente = clientes.insertar("Dani Rocha", "8888-9999", "dani@siscore.cr");

            // READ: listar clientes
            clientes.listar();

            // UPDATE: actualizar el cliente recien creado
            clientes.actualizar(idCliente, "Jose Daniel Rocha", "8888-9999", "dani@siscore.cr");

            // Verificar stock antes de vender (funcion PL/SQL)
            String estado = ventas.verificarStock(1, 2);
            System.out.println("Estado del stock: " + estado);

            // Registrar una venta completa (paquete pkg_ventas +
            // triggers descuentan el stock automaticamente)
            if ("DISPONIBLE".equals(estado)) {
                ventas.registrarVenta(idCliente, 1, 1, 2);
            }

            // READ: historial de ventas
            ventas.listarVentas();

        } catch (SQLException e) {
            System.err.println("Error de base de datos: " + e.getMessage());
        } finally {
            ConexionOracle.cerrar();
        }
    }
}
