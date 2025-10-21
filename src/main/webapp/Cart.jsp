<%@ page import="java.sql.*, java.util.*, com.foodapps.DataBase.ConnectionFactory" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Shopping Cart</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f4f4;
        }
        header {
            background-color: #333;
            color: white;
            padding: 15px;
            text-align: center;
        }
        .container {
            width: 80%;
            margin: auto;
            padding: 20px;
        }
        .cart-item {
            background: white;
            padding: 15px;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            border-radius: 5px;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
        }
        .cart-item img {
            width: 80px;
            height: 80px;
            border-radius: 5px;
        }
        .cart-item-details {
            flex-grow: 1;
            margin-left: 20px;
        }
        .cart-item-name {
            font-size: 1.2em;
            font-weight: bold;
        }
        .cart-item-price {
            color: #ff6347;
            font-size: 1.1em;
        }
        .quantity-controls {
            display: flex;
            align-items: center;
        }
        .quantity-btn {
            background-color: #007bff;
            color: white;
            border: none;
            padding: 5px 10px;
            cursor: pointer;
            border-radius: 5px;
            font-size: 1em;
        }
        .quantity-btn:hover {
            background-color: #0056b3;
        }
        .quantity {
            margin: 0 10px;
            font-size: 1.1em;
        }
        .remove-btn {
            background-color: #dc3545;
            color: white;
            padding: 5px 10px;
            border: none;
            cursor: pointer;
            border-radius: 5px;
            font-size: 1em;
        }
        .checkout-btn {
            background-color: #28a745;
            color: white;
            padding: 10px 20px;
            border: none;
            cursor: pointer;
            border-radius: 5px;
            font-size: 1em;
            display: block;
            margin: 20px auto;
        }
        #checkout-details {
            display: none;
            margin-top: 20px;
            background-color: white;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
        }
        footer {
            background-color: #333;
            color: white;
            text-align: center;
            padding: 10px;
            position: fixed;
            width: 100%;
            bottom: 0;
        }
    </style>
</head>
<body>

<header>
    <h1>Your Shopping Cart</h1>
</header>

<div class="container">
    <%
        double totalPrice = 0.0;
        int totalItems = 0;

        try {
            Connection con = ConnectionFactory.requestConnection();
            String sql = "SELECT * FROM cart";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                int cartId = rs.getInt("cart_id");
                int quantity = rs.getInt("quantity");
                double price = rs.getDouble("price");
                double itemTotal = price * quantity;
                totalPrice += itemTotal;
                totalItems++;
    %>

    <div class="cart-item">
        <img src="<%= rs.getString("img") %>" alt="<%= rs.getString("item_name") %>">
        <div class="cart-item-details">
            <div class="cart-item-name"><%= rs.getString("item_name") %></div>
            <div class="cart-item-price">Rs. <%= itemTotal %></div>
            <div class="quantity-controls">
                <button class="quantity-btn" onclick="updateQuantity(<%= cartId %>, -1)">−</button>
                <span class="quantity" id="qty-<%= cartId %>"><%= quantity %></span>
                <button class="quantity-btn" onclick="updateQuantity(<%= cartId %>, 1)">+</button>
            </div>
        </div>
        <form action="RemoveFromCart.jsp" method="post">
            <input type="hidden" name="cart_id" value="<%= cartId %>">
            <button type="submit" class="remove-btn">Remove</button>
        </form>
    </div>

    <%
            }
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    %>

    <button class="checkout-btn" onclick="proceedToCheckout()">Proceed to Checkout</button>

    <div id="checkout-details">
        <p><strong>Total Items:</strong> <%= totalItems %></p>
        <p><strong>Total Price:</strong> Rs. <%= String.format("%.2f", totalPrice) %></p>
        <form action="ConfirmOrder.jsp" method="post">
            <button type="submit" class="checkout-btn">Confirm Order</button>
        </form>
    </div>
</div>

<footer>
    <p>&copy; 2024 Our Restaurant</p>
</footer>

<script>
function updateQuantity(cartId, change) {
    const qtyElem = document.getElementById('qty-' + cartId);
    let newQty = parseInt(qtyElem.innerText) + change;
    if (newQty < 1) newQty = 1;
    qtyElem.innerText = newQty;

    // Send update to database
    fetch('UpdateQuantity.jsp?cart_id=' + cartId + '&quantity=' + newQty)
        .then(response => response.text())
        .then(() => location.reload()); 
}

function proceedToCheckout() {
    document.getElementById('checkout-details').style.display = 'block';
}
</script>

</body>
</html>
