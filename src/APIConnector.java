import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class APIConnector {
    private String url = "jdbc:mysql://localhost:3306/ecommerce";
    private String username = "root";
    private String password = "Insert Password Here!";

    private Connection connectController;

    public Connection connect() throws SQLException{
        connectController = DriverManager.getConnection(url, username, password);
        System.out.println("Connection Successful!\n");
        return connectController;
    }
}

