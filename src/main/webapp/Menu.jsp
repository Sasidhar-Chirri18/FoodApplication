<%@ page import="java.util.*, java.sql.*, com.foodapps.DataBase.ConnectionFactory" %>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Restaurant Menu</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f4f4;
        }
        header {
            background-image: url("https://t4.ftcdn.net/jpg/02/92/20/37/240_F_292203735_CSsyqyS6A4Z9Czd4Msf7qZEhoxjpzZl1.jpg");
            background-size: cover;
            background-repeat: no-repeat;
            background-position: center;
            color: #fff;
            padding: 10px;
            text-align: center;
        }
        .restaurant-info {
            color: #fff;
            padding: 10px 0;
            text-align: center;
        }
        .menu-container {
            display: flex;
            flex-wrap: wrap;
            justify-content: space-between;
            margin: 20px;
        }
        .menu-item {
            background-color: #fff;
            margin: 10px;
            padding: 20px;
            width: 250px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            text-align: center;
            border-radius: 8px;
            transition: transform 0.3s;
        }
        .menu-item:hover {
            transform: scale(1.05);
        }
        .menu-item img {
            width: 100%;
            height: 170px;
            border-radius: 8px;
            object-fit: cover;
        }
        .item-name {
            font-size: 1.3em;
            font-weight: bold;
            margin: 10px 0;
        }
        .item-price {
            color: #ff6347;
            font-size: 1.1em;
            margin: 10px 0;
        }
        .item-rating {
            color: #ffcc00;
            font-size: 1em;
            margin: 5px 0;
        }
        .item-description {
            font-size: 0.9em;
            color: #555;
            margin-bottom: 10px;
        }
        .add-to-cart-btn {
            background-color: #28a745;
            color: white;
            border: none;
            padding: 10px 20px;
            cursor: pointer;
            border-radius: 5px;
            font-size: 1em;
        }
        .add-to-cart-btn:hover {
            background-color: #218838;
        }
        footer {
            background-color: #333;
            color: #fff;
            text-align: center;
            padding: 10px;
            margin-top: 40px;
        }
    </style>
</head>
<body>

<header>
    <h1>Taste the Difference at Our Restaurant</h1>
    <div class="restaurant-info">
        <p>Status: Open | Restaurant ID: 12345</p>
    </div>
</header>

<%
	// import java.com.foodapps.DataBase.ConnectionFactory;
	List<Map<String, String>> menuItems = new ArrayList<>();

	try{
		ResultSet rs = ConnectionFactory.menuDataFetching();
		
		while(rs.next()){
			System.out.println(rs.getString("description"));
			Map<String, String> hm = new HashMap<>();
			hm.put("menu_id", ""+rs.getInt("menu_id"));
			hm.put("res_id", "" + rs.getInt("rest_id"));
			hm.put("name", rs.getString("item_name"));
			hm.put("desc", rs.getString("description"));
			hm.put("price", rs.getString("price"));
			hm.put("rating", rs.getString("rating"));
		    hm.put("img", rs.getString("img"));
			//hm.put("availability", "" + rs.getInt("available"));
			
			menuItems.add(hm);
		}
	}
	catch(Exception e){
		System.out.println("Hai");
	}
   

%>

<div class="menu-container">
    <% for (Map<String, String> item : menuItems) { %>
        <div class="menu-item">
            <img src="<%= item.get("img") %>" alt="<%= item.get("name") %>">
            <div class="item-name"><%= item.get("name") %></div>
            <div class="item-price"><%= item.get("price") %></div>
            <div class="item-rating"><%= item.get("rating") %></div>
            <div class="item-description"><%= item.get("desc") %></div>
            
    <form action="AddToCart.jsp" method="post">
    <input type="hidden" name="menu_id" value="<%= item.get("menu_id") %>">
    <input type="hidden" name="res_id" value="<%= item.get("res_id") %>">
    <input type="hidden" name="item_name" value="<%= item.get("name") %>">
    <input type="hidden" name="price" value="<%= item.get("price") %>">
    <input type="hidden" name="img" value="<%= item.get("img") %>">
    <button type="submit" class="add-to-cart-btn">Add to Cart</button>
</form>
     
        </div>
    <% } %>
</div>

<footer>
    <p>&copy; 2024 Our Restaurant</p>
</footer>

</body>
</html>
