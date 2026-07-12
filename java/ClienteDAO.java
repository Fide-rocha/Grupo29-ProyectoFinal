import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Types;

/**
 * SISCORE CR - DAO de la tabla CLIENTES.
 *
 * IMPORTANTE: Todas las operaciones CRUD se ejecutan mediante
 * PROCEDIMIENTOS ALMACENADOS con CallableStatement. No se utilizan
 * consultas SQL directas en el codigo (requisito del Avance 2).
 */
public class ClienteDAO {

    /** CREATE - llama a sp_cliente_insertar */
    public int insertar(String nombre, String telefono, String correo) throws SQLException {
        Connection con = ConexionOracle.getConexion();
        try (CallableStatement cs = con.prepareCall("{call sp_cliente_insertar(?,?,?,?)}")) {
            cs.setString(1, nombre);
            cs.setString(2, telefono);
            cs.setString(3, correo);
            cs.registerOutParameter(4, Types.NUMERIC);
            cs.execute();
            con.commit();
            int idGenerado = cs.getInt(4);
            System.out.println("Cliente registrado con ID: " + idGenerado);
            return idGenerado;
        } catch (SQLException e) {
            con.rollback();
            throw e;
        }
    }

    /** READ - llama a sp_cliente_consultar (retorna SYS_REFCURSOR) */
    public void listar() throws SQLException {
        Connection con = ConexionOracle.getConexion();
        try (CallableStatement cs = con.prepareCall("{call sp_cliente_consultar(?)}")) {
            cs.registerOutParameter(1, oracle.jdbc.OracleTypes.CURSOR);
            cs.execute();
            try (ResultSet rs = (ResultSet) cs.getObject(1)) {
                System.out.println("--- LISTA DE CLIENTES ---");
                while (rs.next()) {
                    System.out.printf("%d | %s | %s | %s%n",
                        rs.getInt("id_cliente"),
                        rs.getString("nombre"),
                        rs.getString("telefono"),
                        rs.getString("correo"));
                }
            }
        }
    }

    /** UPDATE - llama a sp_cliente_actualizar */
    public void actualizar(int id, String nombre, String telefono, String correo) throws SQLException {
        Connection con = ConexionOracle.getConexion();
        try (CallableStatement cs = con.prepareCall("{call sp_cliente_actualizar(?,?,?,?)}")) {
            cs.setInt(1, id);
            cs.setString(2, nombre);
            cs.setString(3, telefono);
            cs.setString(4, correo);
            cs.execute();
            con.commit();
            System.out.println("Cliente " + id + " actualizado.");
        } catch (SQLException e) {
            con.rollback();
            throw e;
        }
    }

    /** DELETE - llama a sp_cliente_eliminar */
    public void eliminar(int id) throws SQLException {
        Connection con = ConexionOracle.getConexion();
        try (CallableStatement cs = con.prepareCall("{call sp_cliente_eliminar(?)}")) {
            cs.setInt(1, id);
            cs.execute();
            con.commit();
            System.out.println("Cliente " + id + " eliminado.");
        } catch (SQLException e) {
            con.rollback();
            throw e;
        }
    }
}
