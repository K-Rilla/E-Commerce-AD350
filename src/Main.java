import java.sql.*;

public class Main {
    public static void main(String[] args) throws SQLException {
        System.out.println("Hello world!");
        APIConnector apiConnector = new APIConnector();
        Connection connection = apiConnector.connect();
        listProducts(connection);
        //createProduct(connection, 31, "BlackBerry", 300.00, 2.00);
        updateQuantity(connection, 4, 2, 8);
        deleteProduct(connection,3, 2);
        userInterface(connection);
        connection.close();
    }

    public static void userInterface(Connection connection) {
        System.out.println("Select an option: ");
    }


    public static void listProducts(Connection connection) throws SQLException{
        Statement statement = connection.createStatement();
        String sql = "{CALL GetTable(?)}";
        CallableStatement callableStatement = connection.prepareCall(sql);
        callableStatement.setString(1, "INVENTORY");

        ResultSet resultSet = callableStatement.executeQuery();

        while (resultSet.next()) {
            int productID = resultSet.getInt("ProductID");
            int warehouseID = resultSet.getInt("WarehouseID");
            int currentQty = resultSet.getInt("CurrentQty");
            System.out.println("Product ID: " + productID + ", Warehouse ID: " + warehouseID +
                                ", Current Quantity: " +  currentQty);
        }
    }

    public static void createProduct(Connection connection, int productID, String productName,
                                     double buyingPrice, double sellingPrice) throws SQLException {
        Statement statement = connection.createStatement();
        String query = "INSERT INTO PRODUCT (ProductID, ProductName, BuyingPrice, SellingPrice) VALUES (?, ?, ?, ?)";

        PreparedStatement preparedStatement = connection.prepareStatement(query);
        preparedStatement.setInt(1, productID);
        preparedStatement.setString(2, productName);
        preparedStatement.setDouble(3, buyingPrice);
        preparedStatement.setDouble(4, sellingPrice);

        int rowsAffected = preparedStatement.executeUpdate();
        System.out.println("Successfully added to table!");
    }

    public static void updateQuantity(Connection connection, int productID, int warehouseID, int newQuantity) throws SQLException{
        Statement statement = connection.createStatement();
        String query = "UPDATE INVENTORY SET CurrentQty = ? WHERE ProductID = ? AND WarehouseID = ?";
        PreparedStatement preparedStatement = connection.prepareStatement(query);
        preparedStatement.setInt(1, newQuantity);
        preparedStatement.setInt(2, productID);
        preparedStatement.setInt(3, warehouseID);

        int rowsAffected = preparedStatement.executeUpdate();
        System.out.println("Successfully updated quantity!");
    }

    public static void deleteProduct(Connection connection, int productID, int warehouseID) throws SQLException{
        Statement statement = connection.createStatement();
        String query = "DELETE FROM INVENTORY WHERE ProductID = ? AND WarehouseID = ?";
        PreparedStatement preparedStatement = connection.prepareStatement(query);
        preparedStatement.setInt(1, productID);
        preparedStatement.setInt(2, warehouseID);

        int rowsAffected = preparedStatement.executeUpdate();
        System.out.println("Successfully deleted product!");
    }
}