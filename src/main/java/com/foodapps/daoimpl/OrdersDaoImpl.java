package com.foodapps.daoimpl;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.foodapps.dao.OrdersDao;
import com.foodapps.model.Orders;

public class OrdersDaoImpl implements OrdersDao {

   
    private static final String INSERT =
        "INSERT INTO orders (rest_id, user_name, payment_method, total_amount, order_date) VALUES (?, ?, ?, ?, ?)";
    
    private static final String FETCH_BY_ID =
        "SELECT * FROM orders WHERE order_id = ?";
    
    private static final String UPDATE_BY_ID =
        "UPDATE orders SET total_amount = ? WHERE order_id = ?";

    //  Database Connection 
    private static final String jdbcURL = "jdbc:mysql://localhost:3306/foodappdelivery";
    private static final String dbUser = "root";
    private static final String dbPassword = "root";

    private static Connection con;
    private static PreparedStatement pstmt;
    private static ResultSet rs;
    int x = -1;

   
    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(jdbcURL, dbUser, dbPassword);
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
    }

    @Override
    public int insert(Orders o) {
        try {
            pstmt = con.prepareStatement(INSERT);
            pstmt.setInt(1, o.getRest_id());
            pstmt.setString(2, o.getUser_name());
            pstmt.setString(3, o.getPayment_method());
            pstmt.setDouble(4, o.getTotal_amount());
            pstmt.setString(5, o.getOrder_date());  // Storing as String
            
            x = pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return x;
    }

   
    @Override
    public Orders fecthById(int order_id) {
        Orders order = null;
        try {
            pstmt = con.prepareStatement(FETCH_BY_ID);
            pstmt.setInt(1, order_id);
            rs = pstmt.executeQuery();

            if (rs.next()) {
                order = new Orders(
                    rs.getInt("order_id"),
                    rs.getInt("rest_id"),
                    rs.getString("user_name"),
                    rs.getString("payment_method"),
                    rs.getDouble("total_amount"),
                    rs.getString("order_date")
                );
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return order;
    }

    @Override
    public int updatePaymentMethod(int order_id, String total_amount_str) {
        try {
            double total_amount = Double.parseDouble(total_amount_str);
            pstmt = con.prepareStatement(UPDATE_BY_ID);
            pstmt.setDouble(1, total_amount);
            pstmt.setInt(2, order_id);

            x = pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return x;
    }

    private List<Orders> extract(ResultSet rs) {
        List<Orders> list = new ArrayList<>();
        try {
            while (rs.next()) {
                list.add(new Orders(
                    rs.getInt("order_id"),
                    rs.getInt("rest_id"),
                    rs.getString("user_name"),
                    rs.getString("payment_method"),
                    rs.getDouble("total_amount"),
                    rs.getString("order_date")
                ));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}
