import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * SISCORE CR - Clase de conexion a Oracle Database mediante JDBC.
 * Utiliza el driver Thin de Oracle (ojdbc11.jar), que se conecta
 * directamente por TCP/IP sin instalacion adicional en el cliente.
 *
 * Curso: Lenguaje de Base de Datos - Universidad Fidelitas
 * Grupo 29
 */
public class ConexionOracle {

    // Parametros de conexion (ajustar segun el ambiente local)
    private static final String URL  = "jdbc:oracle:thin:@localhost:1521/XEPDB1";
    private static final String USER = "SISCORE";
    private static final String PASS = "Admin123";

    private static Connection conexion = null;

    /** Obtiene (o reutiliza) la conexion a la base de datos. */
    public static Connection getConexion() throws SQLException {
        if (conexion == null || conexion.isClosed()) {
            conexion = DriverManager.getConnection(URL, USER, PASS);
            // Desactivar auto-commit: las transacciones criticas se
            // confirman manualmente con commit() (buena practica JDBC).
            conexion.setAutoCommit(false);
            System.out.println("Conexion establecida con Oracle Database.");
        }
        return conexion;
    }

    /** Cierra la conexion activa. */
    public static void cerrar() {
        try {
            if (conexion != null && !conexion.isClosed()) {
                conexion.close();
                System.out.println("Conexion cerrada.");
            }
        } catch (SQLException e) {
            System.err.println("Error al cerrar la conexion: " + e.getMessage());
        }
    }
}
