import java.sql.*;
import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        System.out.println("Hello world!");
        try {
            APIConnector apiConnector = new APIConnector();
            Connection connect = apiConnector.connect();
            if (connect!= null) {
                userInterface(connect);
                connect.close();
            }
        } catch(SQLException e) {
            e.printStackTrace();
        }
    }

    /**
     * Sets up the user interface for the user to interact with the database.
     * @param connection Connection to the database
     * @throws SQLException
     */
    public static void userInterface(Connection connection) throws SQLException {
        Scanner scanner = new Scanner(System.in);
        while (true) {
            System.out.println("Select an option: ");
            System.out.println("1. List products");
            System.out.println("2. Create new product");
            System.out.println("3. Modify product quantity");
            System.out.println("4. Delete product");
            System.out.println("5. List most popular products");
            System.out.println("6. List least popular products");
            System.out.println("7. List inactive users and their products");
            System.out.println("8. Exit");
            System.out.print("Enter your choice: ");
            int choice = scanner.nextInt();
            switch (choice) {
                case 1 -> listProducts(connection);
                case 2 -> {
                    System.out.println("Enter product ID, name, buying price, and selling price:");
                    System.out.print("Product ID: ");
                    int productID = scanner.nextInt();
                    scanner.nextLine();
                    System.out.print("Product Name: ");
                    String productName = scanner.next();
                    System.out.print("Buying Price: ");
                    double buyingPrice = scanner.nextDouble();
                    System.out.print("Selling Price: ");
                    double sellingPrice = scanner.nextDouble();
                    createProduct(connection, productID, productName, buyingPrice, sellingPrice);
                }
                case 3 -> {
                    System.out.println("Enter product ID, warehouse ID, and new quantity:");
                    System.out.print("Product ID: ");
                    int prodID = scanner.nextInt();
                    System.out.print("Warehouse ID: ");
                    int warehouseID = scanner.nextInt();
                    System.out.print("New Quantity: ");
                    int newQuantity = scanner.nextInt();
                    updateQuantity(connection, prodID, warehouseID, newQuantity);
                }
                case 4 -> {
                    System.out.println("Enter product ID and warehouse ID to delete:");
                    System.out.print("Product ID: ");
                    int delProdID = scanner.nextInt();
                    System.out.print("Warehouse ID: ");
                    int delWarehouseID = scanner.nextInt();
                    deleteProduct(connection, delProdID, delWarehouseID);
                }
                case 5 -> {
                    System.out.println("Enter start date and end date (yyyy-mm-dd):");
                    String startDate = scanner.next();
                    String endDate = scanner.next();
                    listPopularProducts(connection, startDate, endDate, true);
                }
                case 6 -> {
                    System.out.println("Enter start date and end date (yyyy-mm-dd):");
                    String start = scanner.next();
                    String end = scanner.next();
                    listPopularProducts(connection, start, end, false);
                }
                case 7 -> {
                    System.out.println("Enter the number of months of inactivity:");
                    int months = scanner.nextInt();
                    listInactiveUsers(connection, months);
                }
                case 8 -> {
                    scanner.close();
                    System.out.println("Thank you for exploring the database!");
                    return;
                }
                default -> System.out.println("Invalid option. Try again.");
            }
        }
    }

    /**
     * Lists all products in the database.
     * @param connection Connection to the database
     * @throws SQLException
     */
    public static void listProducts(Connection connection) throws SQLException {
        String sql = "{CALL ListExistingInventory()}";
        try (CallableStatement callableStatement = connection.prepareCall(sql);
             ResultSet resultSet = callableStatement.executeQuery()) {

            while (resultSet.next()) {
                int productID = resultSet.getInt("ProductID");
                String productName = resultSet.getString("ProductName");
                double buyingPrice = resultSet.getDouble("BuyingPrice");
                double sellingPrice = resultSet.getDouble("SellingPrice");
                System.out.println("ProductID: " + productID + ", Product Name: " + productName +
                        ", \n\t\t\t\t\t\t\t\tBuying Price = $" + buyingPrice + ", Selling Price = $" + sellingPrice);
            }
            System.out.println();
        }
    }

    /**
     * Creates a new product in the database.
     * @param connection Connection to the database
     * @param productID Product ID
     * @param productName Product name
     * @param buyingPrice Buying price
     * @param sellingPrice Selling price
     * @throws SQLException
     */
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

    /**
     * Updates the quantity of a product in a warehouse.
     * @param connection Connection to the database
     * @param productID Product ID
     * @param warehouseID Warehouse ID
     * @param newQuantity New quantity
     * @throws SQLException
     */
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

    /**
     * Deletes a product from a warehouse.
     * @param connection Connection to the database
     * @param productID Product ID
     * @param warehouseID Warehouse ID
     * @throws SQLException
     */
    public static void deleteProduct(Connection connection, int productID, int warehouseID) throws SQLException{
        Statement statement = connection.createStatement();
        String query = "DELETE FROM INVENTORY WHERE ProductID = ? AND WarehouseID = ?";
        PreparedStatement preparedStatement = connection.prepareStatement(query);
        preparedStatement.setInt(1, productID);
        preparedStatement.setInt(2, warehouseID);

        int rowsAffected = preparedStatement.executeUpdate();
        System.out.println("Successfully deleted product!");
    }

    /**
     * Lists the most popular or least popular products based on the quantity sold and average rating.
     * @param connection Connection to the database
     * @param startDate Start date
     * @param endDate End date
     * @param mostPopular True if most popular, false if least popular
     * @throws SQLException
     */
    public static void listPopularProducts(Connection connection, String startDate, String endDate, boolean mostPopular) throws SQLException {
        String query = mostPopular ?
                "SELECT ProductID, COUNT(*) AS Total FROM Transaction WHERE Date BETWEEN ? AND ? GROUP BY ProductID ORDER BY Total DESC LIMIT 10" :
                "SELECT ProductID, COUNT(*) AS Total FROM Transaction WHERE Date BETWEEN ? AND ? GROUP BY ProductID ORDER BY Total ASC LIMIT 10";

        PreparedStatement preparedStatement = connection.prepareStatement(query);
        preparedStatement.setString(1, startDate);
        preparedStatement.setString(2, endDate);

        ResultSet resultSet = preparedStatement.executeQuery();

        while (resultSet.next()) {
            int productID = resultSet.getInt("ProductID");
            int total = resultSet.getInt("Total");
            System.out.println("Product ID: " + productID + ", Total Sold: " + total);
        }
    }

    /**
     * Lists inactive users and their products based on the number of months of inactivity.
     * @param connection Connection to the database
     * @param months Number of months of inactivity
     * @throws SQLException
     */
    public static void listInactiveUsers(Connection connection, int months) throws SQLException {
        String query = "SELECT UserID, Email FROM USER WHERE LastPurchased < DATE_SUB(CURDATE(), INTERVAL ? MONTH)";
        try (PreparedStatement preparedStatement = connection.prepareStatement(query)) {
            preparedStatement.setInt(1, months);

            try (ResultSet resultSet = preparedStatement.executeQuery()) {
                while (resultSet.next()) {
                    int userID = resultSet.getInt("UserID");
                    String email = resultSet.getString("Email");
                    System.out.println("User ID: " + userID + ", Email: " + email);
                }
            }
        }
    }
}