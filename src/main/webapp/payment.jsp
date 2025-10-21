<%@ page import="java.sql.*, com.foodapps.DataBase.ConnectionFactory" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Payment Page</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
        }
        header {
            background-color: #333;
            color: white;
            padding: 15px;
            text-align: center;
        }
        .container {
            width: 50%;
            background-color: white;
            margin: 50px auto;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.2);
        }
        h2 {
            text-align: center;
            color: #333;
        }
        .total {
            font-size: 1.2em;
            text-align: center;
            margin: 20px 0;
            color: #28a745;
            font-weight: bold;
        }
        .payment-method {
            margin: 20px 0;
        }
        label {
            display: block;
            margin: 10px 0;
        }
        input[type="text"], input[type="number"], input[type="month"] {
            width: 100%;
            padding: 8px;
            margin-top: 5px;
            border-radius: 5px;
            border: 1px solid #ccc;
        }
        .btn {
            display: block;
            width: 100%;
            background-color: #28a745;
            color: white;
            border: none;
            padding: 10px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 1.1em;
            margin-top: 20px;
        }
        .btn:hover {
            background-color: #218838;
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
        .success-message {
            display: none;
            text-align: center;
            color: green;
            font-size: 1.3em;
            margin-top: 20px;
        }
    </style>
</head>
<body>

<header>
    <h1>Payment Gateway</h1>
</header>

<div class="container">
    <%
        double totalAmount = 0.0;
        try {
            Connection con = ConnectionFactory.requestConnection();
            PreparedStatement ps = con.prepareStatement("SELECT SUM(price * quantity) AS total FROM cart");
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                totalAmount = rs.getDouble("total");
            }
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    %>

    <h2>Complete Your Payment</h2>
    <div class="total">Total Amount: Rs. <%= String.format("%.2f", totalAmount) %></div>

    <form id="paymentForm" action="OrderSuccess.jsp" method="post">
        <div class="payment-method">
            <label><input type="radio" name="method" value="UPI" required> UPI</label>
            <label><input type="radio" name="method" value="Card" required> Credit/Debit Card</label>
            <label><input type="radio" name="method" value="COD" required> Cash On Delivery</label>
        </div>

        <div id="upi-section" style="display:none;">
            <label>Enter UPI ID:</label>
            <input type="text" name="upi_id" placeholder="example@upi">
        </div>

        <div id="card-section" style="display:none;">
            <label>Card Number:</label>
            <input type="text" name="card_number" maxlength="16" placeholder="XXXX XXXX XXXX XXXX">

            <label>Expiry Date:</label>
            <input type="month" name="expiry">

            <label>CVV:</label>
            <input type="number" name="cvv" maxlength="3" placeholder="123">
        </div>

        <input type="hidden" name="total_amount" value="<%= totalAmount %>">
        <button type="submit" class="btn">Pay Now</button>
    </form>

    <div class="success-message" id="successMsg">
        ✅ Payment Successful! Thank you for your order.
    </div>
</div>

<footer>
    <p>&copy; 2024 Our Restaurant</p>
</footer>

<script>
    const upiSection = document.getElementById('upi-section');
    const cardSection = document.getElementById('card-section');

    document.querySelectorAll('input[name="method"]').forEach(radio => {
        radio.addEventListener('change', () => {
            if (radio.value === 'UPI') {
                upiSection.style.display = 'block';
                cardSection.style.display = 'none';
            } else if (radio.value === 'Card') {
                upiSection.style.display = 'none';
                cardSection.style.display = 'block';
            } else {
                upiSection.style.display = 'none';
                cardSection.style.display = 'none';
            }
        });
    });
</script>

</body>
</html>
