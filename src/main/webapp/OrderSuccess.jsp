<%@ page import="java.sql.*, java.time.LocalDateTime, java.time.format.DateTimeFormatter, com.foodapps.DataBase.ConnectionFactory, com.foodapps.model.User" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Order Successful</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            text-align: center;
            margin-top: 100px;
        }
        .success {
            font-size: 1.6em;
            color: green;
            margin-bottom: 20px;
        }
        a {
            background-color: #007bff;
            color: white;
            padding: 10px 20px;
            border-radius: 5px;
            text-decoration: none;
        }
        a:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>

<%
    //Retrieve logged-in user
    User user = (User) session.getAttribute("user");
    if (user == null) {
        // Redirect
        response.sendRedirect("Login.jsp");
        return;
    }

    String userName = user.getUserName(); // Get username from User model

    // payment details
    String paymentMethod = request.getParameter("method");
    String totalAmountStr = request.getParameter("total_amount");

    if (paymentMethod == null) paymentMethod = "Cash On Delivery";
    if (totalAmountStr == null) totalAmountStr = "0";

    double totalAmount = 0.0;
    try {
        totalAmount = Double.parseDouble(totalAmountStr);
    } catch (NumberFormatException e) {
        totalAmount = 0.0;
    }

    // Restaurant ID 
    int restId = 101;
    LocalDateTime now = LocalDateTime.now();
    String orderDate = now.format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss"));

    try (Connection con = ConnectionFactory.requestConnection()) {

        // Insert order details into orders table
        String insertOrder = "INSERT INTO orders (rest_id, user_name, payment_method, total_amount, order_date) VALUES (?, ?, ?, ?, ?)";
        PreparedStatement ps = con.prepareStatement(insertOrder);
        ps.setInt(1, restId);
        ps.setString(2, userName);
        ps.setString(3, paymentMethod);
        ps.setDouble(4, totalAmount);
        ps.setString(5, orderDate);
        ps.executeUpdate();

        // Clear only this user's cart
        String clearCartSQL = "DELETE FROM cart WHERE user_name = ?";
        PreparedStatement clearCart = con.prepareStatement(clearCartSQL);
        clearCart.setString(1, userName);
        clearCart.executeUpdate();

        ps.close();
        clearCart.close();

    } catch (Exception e) {
        out.println("<p style='color:red;'>❌ Error placing order: " + e.getMessage() + "</p>");
        e.printStackTrace();
    }
%>

<div class="success">✅ Payment Successful! Your order has been placed successfully, <%= userName %>!</div>
<a href="RestaurantMain.jsp">Back to Home</a>

</body>
</html>
