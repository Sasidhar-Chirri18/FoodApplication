<%@ page import="java.util.ArrayList" %>
<%@ page import="com.foodapps.model.Restaurant" %>
<?xml version="1.0" encoding="UTF-8" ?>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
    <link rel="stylesheet" href="https://fonts.cdnfonts.com/css/proxima-nova-condensed">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <title>Restaurant</title>
    <style>
        /* General Reset and Box Sizing */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        html, body {
            font-family: 'Arial', sans-serif;
            background-color: #f9f9f9;
            scroll-behavior: smooth;
            
        }

        /* Navbar Section */
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background-color: #2c3e50; 
            padding: 10px 30px;
            position: fixed;
            width: 100%;
            top: 0;
            z-index: 1000;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }

        .navbar .left {
            display: flex;
            align-items: center;
            gap:12px;
        }
        .navbar .logo {
            display: flex;
            align-items: center;
            gap: 8px;
            color: #fff;
            font-size: 20px;
            font-weight: bold;
            text-decoration: none;
        }

        .navbar .logo img {
             height: 40px;
            width: 40px;
            object-fit: contain;
            border-radius: 50%;
            transition: transform 0.3s ease;
        }
            
        .navbar .logo img:hover {
            transform: scale(1.1);
        }

        .navbar .location-div {
            margin-left: 20px;
            color: #fff;
            font-size: 14px;
            cursor: pointer;
            display: flex;
            align-items: center;
            transition: color 0.3s ease;
        }

        .navbar .location-div:hover {
            color: #f39c12; 
        }

        .navbar .location-div .arrow-down {
            margin-left: 5px;
            font-size: 12px;
        }

        /* Navbar Links */
        .navbar .right ul {
            display: flex;
            gap: 30px;
            align-items: center;
        }

        .navbar .right ul li {
            list-style-type: none;
        }

        .navbar .right ul li a {
            display: flex;
            align-items: center;       /* Centers icon + text */
            gap: 8px;  
            color: #fff; 
            text-decoration: none;
            font-size: 16px;
            font-weight: 500;
            transition: color 0.3s ease;
        }

        .navbar .right ul li a:hover {
            color: #f39c12;
        }

        .navbar .right ul li a:active {
            color: #e67e22;
            font-size:16px;
            vertical-align: middle;
        }
        
        /* Dropdown menu styling */
        .navbar .location-div:hover .dropdown-menu {
            display: block;
        }
        /* Hero Section */
    .hero-section {
        display: flex;
        align-items: center;
        justify-content: space-between;
        padding: 120px 80px 60px;
        background-color: #fdfdfd;
    }

    .hero-text {
        max-width: 50%;
    }

    .hero-text h1 {
        font-size: 48px;
        font-weight: 700;
        color: #2c3e50;
        line-height: 1.3;
    }

    .hero-text h1 span {
        color: #007bff;
    }

    .hero-text p {
        margin-top: 20px;
        color: #555;
        font-size: 16px;
        line-height: 1.6;
    }

    .hero-button {
        display: inline-block;
        margin-top: 30px;
        padding: 12px 30px;
        background-color: #2ecc71;
        color: white;
        font-size: 16px;
        border-radius: 30px;
        text-decoration: none;
        transition: all 0.3s ease;
    }

    .hero-button:hover {
        background-color: #27ae60;
        transform: translateY(-3px);
    }

    .hero-image {
        max-width: 45%;
        background-color: #eaf6ff;
        border-radius: 10px;
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 30px;
    }

    .hero-image img {
        width: 100%;
        max-width: 450px;
        object-fit: contain;
    }

        .dropdown-menu {
            display: none;
            position: absolute;
            background-color: #34495e; 
            top: 40px;
            padding: 10px 0;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.15);
            border-radius: 5px;
        }

        .dropdown-menu a {
            color: #fff;
            padding: 10px 20px;
            display: block;
            text-decoration: none;
            transition: background-color 0.3s ease;
        }

        .dropdown-menu a:hover {
            background-color: #f39c12;
        }

        /* Main Content */
        .container {
            margin-top: 80px; 
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
            gap: 20px;
            padding: 20px;
        }

        .restaurant {
            background-color: #ffffff;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s ease-in-out, box-shadow 0.3s ease;
        }

        .restaurant:hover {
            transform: translateY(-8px);  
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.2);
        }

        .restaurant .image-container {
            position: relative;
            height: 200px;
            overflow: hidden;
        }

        .restaurant .image-container img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .restaurant h3 {
            font-size: 18px;
            font-weight: 600;
            color: #333;
            padding: 10px 20px;
            text-align: center;
        }

        .info-container {
            padding: 10px 20px;
            text-align: center;
            background-color: #fafafa;
        }

        .info-row {
            display: flex;
            justify-content: center;
            align-items: center;
            margin-top: 8px;
            margin-bottom: 5px;
        }

        .info-row .rating {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 4px;
            font-size: 15px;
            color: #333;
        }

        .info-row .rating i {
            color: #f1c40f; /* golden yellow star */
            font-size: 16px;
        }

        .info-row .delivery-info {
            font-size: 14px;
            color: #666;
        }

        .view-menu-btn {
          background-color: #28a745;   /* Green background */
          color: white;                
          border: none;
          border-radius: 8px;
          padding: 10px 20px;
          font-size: 15px;
          font-weight: 600;
          cursor: pointer;
          margin-top: 12px;            
          transition: background-color 0.3s ease, transform 0.2s ease;
         }

         .view-menu-btn:hover {
         background-color: #218838;   
         transform: translateY(-2px);
         }
        
        /* Footer Section */
        .footer {
            background-color: #2c3e50;
            color: #ffffff;
            padding: 40px 0;
        }

        .footer-content {
            display: flex;
            justify-content: space-between;
            max-width: 1200px;
            margin: 0 auto;
            flex-wrap: wrap;
        }

        .footer .points {
            width: 200px;
        }

        .footer .points ul {
            list-style-type: none;
        }

        .footer .points ul li {
            margin-bottom: 10px;
        }

        .footer .points ul li a {
            color: #ffffff;
            font-size: 14px;
            text-decoration: none;
            transition: color 0.3s ease;
        }

        .footer .points ul li a:hover {
            color: #f39c12;
        }

        .footer .socials img {
            width: 50px;
            margin-right: 20px;
        }

        .footer p {
            text-align: center;
            margin-top: 20px;
            font-size: 14px;
        }
    </style>
</head>
<body>
    <header>
        <div class="navbar">
        <div class="left">
                <a href="RestaurantMain.jsp" class="logo">
                    <img src="Images/food-icon.png" alt="FreshFoods Logo">
                    FreshFoods
                </a>
            </div>
            <div class="right">
                <ul>
                    <li><a href="#"><i class="bi bi-search" style="margin-right:6px;"></i>Search</a></li>
                    <li><a href="offers.jsp"><i class="bi bi-gift" style="margin-right:6px;"></i> Offers</a></li>
                    <li><a href="help.jsp"><i class="bi bi-question-circle" style="margin-right:6px;"></i>Help</a></li>
                    <li><a href="profile.jsp"><i class="bi bi-person-circle" style="margin-right:6px;"></i>Profile</a></li>
                    <li><a href="Cart.jsp"><i class="bi bi-cart3" style="margin-right:6px;"></i>Cart</a></li>
                </ul>
            </div>
        </div>
    </header>
    <!-- Hero Section -->
    <section class="hero-section">
        <div class="hero-text">
            <h1>We Provide You <span>Delicious & Fresh</span> Meals</h1>
            <p>Discover a variety of restaurants near you, serving quality food made with passion. Order from your favorite cuisines and enjoy delightful flavors anytime.</p>
            <p>Fast delivery, hygienic preparation, and authentic taste — all in one place.</p>
            <a href="#restaurants" class="hero-button">Explore Restaurants</a>
        </div>
        <div class="hero-image">
            <img src="Images/hero-food.png" alt="Delicious Food">
        </div>
    </section>

		<div class="container" id="restaurants">
			<%
			ArrayList<Restaurant> restaurants = (ArrayList<Restaurant>) session.getAttribute("rlist");

			if (restaurants != null && !restaurants.isEmpty()) {
				for (Restaurant restro : restaurants) {
			%>
			<div class="restaurant">
				<div class="restItem">
					<form action="ShowMenu" method="post">
						<input type="hidden" name="restaurantId"
							value="<%=restro.getRestaurantId()%>"></input>

						<div class="image-container">
							<img src="<%=restro.getImagePath()%>" alt="<%=restro.getName()%>" />
						</div>
						<h3 class="restaurant-name">
							<b><%=restro.getName()%></b>
						</h3>
						<div class="info-container">
							<div class="info-row">
								<div class="rating">
									<span class="rating-star"><i
										class="bi bi-star-fill star"></i></span> <span class="review-count">(<%=restro.getRating()%>)
									</span>
								</div>
							</div>
							<p>
								🍽️<%=restro.getCuisineType()%></p>
							<p>
								📍<%=restro.getAddress()%></p>

							<div class="info-container" style="text-align: center;">
                            <a href="ShowMenu?rId=<%= restro.getRestaurantId() %>">
                            <button type="button" class="view-menu-btn">View Menu</button>
                             </a>
                             </div>
						</div>
					</form>
				</div>
			</div>
			<%
			}
			} else {
			%>
			<p style="text-align:center;">No restaurant Available</p>
			<%
			}
			%>
		</div>
		<!-- Add this after your hero section -->
<section id="features" style="padding: 60px 0; background-color: #f9fafb;">
   <div style="display: flex; justify-content: center; gap: 40px; flex-wrap: wrap; max-width: 1000px; margin: auto; padding: 60px 0;">

    <!-- Card 1 -->
    <div style="background: #fff; padding: 30px; border-radius: 20px; box-shadow: 0 4px 12px rgba(0,0,0,0.1); width: 300px; text-align: left;">
        <div style="background-color:orange; width: 60px; height: 60px; border-radius: 50%; display: flex; align-items: center; justify-content: center; margin-bottom: 20px;">
            <span style="font-size: 30px;">🛵</span>
        </div>
        <h3 style="color: blue; font-weight: 700;"><strong>Fast Delivery</strong></h3>
        <p style="color: #555;">Get your favorite meals delivered hot and fresh, right to your doorstep in minutes.</p>
    </div>

    <!-- Card 2 -->
    <div style="background: #fff; padding: 30px; border-radius: 20px; box-shadow: 0 4px 12px rgba(0,0,0,0.1); width: 300px; text-align: left;">
        <div style="background-color:orange; width: 60px; height: 60px; border-radius: 50%; display: flex; align-items: center; justify-content: center; margin-bottom: 20px;">
            <span style="font-size: 30px;">🍲</span>
        </div>
        <h3 style="color: blue; font-weight: 700;"><strong>Delicious Variety</strong></h3>
        <p style="color: #555;">Choose from hundreds of top restaurants offering cuisines from around the world.</p>
    </div>

    <!-- Card 3 -->
    <div style="background: #fff; padding: 30px; border-radius: 20px; box-shadow: 0 4px 12px rgba(0,0,0,0.1); width: 300px; text-align: left;">
        <div style="background-color:orange; width: 60px; height: 60px; border-radius: 50%; display: flex; align-items: center; justify-content: center; margin-bottom: 20px;">
            <span style="font-size: 30px;">☎️</span>
        </div>
        <h3 style="color: blue; font-weight: 700;"><strong>24/7 Support</strong></h3>
        <p style="color: #555;">Our support team is always ready to help you with your orders or restaurant queries.</p>
    </div>

</div>
</section>

<!-- Include this ONCE in your <head> or just before </body> -->
<script src="https://kit.fontawesome.com/0c16f67b59.js" crossorigin="anonymous"></script>
		
 <footer class="footer">
    <div class="footer-content">

        <!-- Company Section -->
        <div class="points">
            <div style="display: flex; align-items: center; gap: 10px; margin-bottom: 15px;">
                <img src="Images/food-icon.png" alt="FreshFoods Logo" style="width: 40px; height: 40px; border-radius: 50%;">
                <h3 style="color: white; font-size: 20px; margin: 0;">FreshFoods</h3>
            </div>
            
            <ul style="margin-top: 10px; line-height: 2;">  
                <li><a href="#">About</a></li>
                <li><a href="#">Terms of Use</a></li>
                <li><a href="#">Privacy Policy</a></li>
            </ul>
        </div>

        <!-- Learn More Section -->
        <div class="points">
            <h3 style="margin-bottom: 15px;">Learn More</h3>
            <ul style="margin-top: 10px; line-height: 2;">
                <li><a href="#">FAQs</a></li>
                <li><a href="#">Help</a></li>
            </ul>
        </div>

        <!-- Social Media Section -->
        <div class="socials">
            <h3 style="margin-bottom: 15px;">Follow Us</h3>
            <a href="#"><img src="Images/facebook.png" alt="Facebook" style="width: 40px; margin-right: 15px;" /></a>
            <a href="#"><img src="Images/instagram.png" alt="Instagram" style="width: 40px; margin-right: 15px;" /></a>
            <a href="#"><img src="Images/twitter.png" alt="Twitter" style="width: 40px;" /></a>
        </div>

    </div>

    <p style="text-align: center; margin-top: 20px; color: #ccc;">&copy; 2024 FreshFoods. All Rights Reserved.</p>
</footer>   
</body>
</html>         