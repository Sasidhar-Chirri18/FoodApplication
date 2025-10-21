<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Order Confirmation</title>
<style>
body {
    font-family: Arial, sans-serif;
    text-align: center;
    margin-top: 100px;
    background-color: #f8f9fa;
}
.success {
    font-size: 1.5em;
    color: green;
    margin-bottom: 20px;
}
button {
    background-color: #007bff;
    color: white;
    padding: 10px 20px;
    border: none;
    border-radius: 5px;
    cursor: pointer;
}
button:hover {
    background-color: #0056b3;
}
</style>
</head>
<body>

<div class="success">✅ Your order has been placed successfully!</div>
<form action="payment.jsp" method="post">
    <button type="submit">Proceed to Payment</button>
</form>

</body>
</html>
