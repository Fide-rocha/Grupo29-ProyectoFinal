import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Types;

/**
 * SISCORE CR - DAO de VENTAS.
 * Toda la logica de negocio (validacion de stock, calculo de subtotal,
 * descuento de inventario) vive en la base de datos: procedimientos,
 * funciones, triggers y el paquete pkg_ventas.
 */
public class VentaDAO {

    /** Registrar una venta completa mediante el paquete pkg_ventas */
    public int registrarVenta(int idCliente, int idEmpleado,
                              int idProducto, int cantidad) throws SQLException {
        Connection con = ConexionOracle.getConexion();
        try (CallableStatement cs =
                 con.prepareCall("{call pkg_ventas.nueva_venta(?,?,?,?,?)}")) {
            cs.setInt(1, idCliente);
            cs.setInt(2, idEmpleado);
            cs.setInt(3, idProducto);
            cs.setInt(4, cantidad);
            cs.registerOutParameter(5, Types.NUMERIC);
            cs.execute();
            con.commit();
            int idVenta = cs.getInt(5);
            System.out.println("Venta registrada con ID: " + idVenta);
            return idVenta;
        } catch (SQLException e) {
            con.rollback();
            throw e;
        }
    }

    /** Consultar todas las ventas mediante sp_venta_consultar */
    public void listarVentas() throws SQLException {
        Connection con = ConexionOracle.getConexion();
        try (CallableStatement cs = con.prepareCall("{call sp_venta_consultar(?)}")) {
            cs.registerOutParameter(1, oracle.jdbc.OracleTypes.CURSOR);
            cs.execute();
            try (ResultSet rs = (ResultSet) cs.getObject(1)) {
                System.out.println("--- HISTORIAL DE VENTAS ---");
                while (rs.next()) {
                    System.out.printf("Venta #%d | %s | Total: %.2f%n",
                        rs.getInt("id_venta"),
                        rs.getDate("fecha_venta"),
                        rs.getDouble("total"));
                }
            }
        }
    }

    /** Verificar stock mediante la funcion fn_verificar_stock */
    public String verificarStock(int idProducto, int cantidad) throws SQLException {
        Connection con = ConexionOracle.getConexion();
        try (CallableStatement cs =
                 con.prepareCall("{? = call fn_verificar_stock(?,?)}")) {
            cs.registerOutParameter(1, Types.VARCHAR);
            cs.setInt(2, idProducto);
            cs.setInt(3, cantidad);
            cs.execute();
            return cs.getString(1);
        }
    }
}
