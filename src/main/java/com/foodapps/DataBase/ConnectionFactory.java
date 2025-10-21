package com.foodapps.DataBase;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.ResultSet;
import java.sql.PreparedStatement;


public class ConnectionFactory {

	private static Connection con=null;
	
	static String jdbcURL = "jdbc:mysql://localhost:3306/foodappdelivery";  // your DB name
    static String dbUser = "root";
    static String dbPassword = "root";

	public static Connection requestConnection() throws SQLException,ClassNotFoundException {
		
		Class.forName("com.mysql.cj.jdbc.Driver");
		con=DriverManager.getConnection(jdbcURL,dbUser,dbPassword);
		
		return con;
	}
//	public static void addCartItem() throws Exception {
//		try {
//			// Db Conection
//			// cartItems=1,2
//			// update table users where user_id = login_user_id set cartItems = cartItems+id
//			// 1,2 => 1,2,3
//			
//			// seect cartItems from users;
//			// "1,2,3"
//			// [1, 2, 3]
//			// select * from menuItems where menu_id = 1 or 2 or 3;
//			// RS print
//			
//		}
//		catch(Exception e) {
//			
//		}
//	}
	
	public static ResultSet menuDataFetching() throws Exception {
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			con=DriverManager.getConnection(jdbcURL,dbUser,dbPassword);
			
			String q = "select * from foodappdelivery.menu";
			PreparedStatement ps = con.prepareStatement(q);
			
			ResultSet rs = ps.executeQuery();
			return rs;

		}
		catch(Exception e) {
			System.out.println("ERROR IN FETCHING CARDS DATA : "+e);
			throw e;
		}
	}
	
}




