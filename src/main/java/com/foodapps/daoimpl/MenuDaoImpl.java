package com.foodapps.daoimpl;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.foodapps.dao.MenuDao;
import com.foodapps.model.Menu;
import com.foodapps.DataBase.ConnectionFactory;

public class MenuDaoImpl implements MenuDao {

    private static final String INSERT_ALL = "INSERT INTO menu(menu_id, rest_id, item_name, description, price, rating, img) VALUES (?, ?, ?, ?, ?, ?, ?)";
    private static final String FETCH_SPECIFIC = "SELECT * FROM menu WHERE menu_id=?";
    private static final String UPDATE = "UPDATE menu SET item_name=?, description=?, price=?, rating=?, img=? WHERE menu_id=?";
    private static final String DELETE = "DELETE FROM menu WHERE menu_id=?";
    private static final String FETCH_BY_REST_ID = "SELECT * FROM menu WHERE rest_id=?";

   private static final String jdbcURL = "jdbc:mysql://localhost:3306/foodappdelivery";
    private static final String dbUser = "root";
    private static final String dbPassword = "root";

    private static Connection con;
    private static PreparedStatement pstmt;
    private static ResultSet result;

   static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(jdbcURL,dbUser,dbPassword);
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
   }
        

    @Override
    public int insert(Menu m) {
        int x = -1;
        try {
            pstmt = con.prepareStatement(INSERT_ALL);
            pstmt.setInt(1, m.getMenu_id());
            pstmt.setInt(2, m.getRest_id());
            pstmt.setString(3, m.getItem_name());
            pstmt.setString(4, m.getDescription());
            pstmt.setFloat(5, m.getPrice());
            pstmt.setFloat(6, m.getRating());
            pstmt.setString(7, m.getImg());
            x = pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return x;
    }

    @Override
    public List<Menu> getAllRestId(int rest_id) {
        List<Menu> menuList = new ArrayList<>();
        try {
            pstmt = con.prepareStatement(FETCH_BY_REST_ID);
            pstmt.setInt(1, rest_id);
            result = pstmt.executeQuery();
            menuList = extract(result);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return menuList;
    }

    @Override
    public Menu getMenuById(int menu_id) {
        Menu menu = null;
        try {
            pstmt = con.prepareStatement(FETCH_SPECIFIC);
            pstmt.setInt(1, menu_id);
            result = pstmt.executeQuery();
            List<Menu> menuList = extract(result);
            if (!menuList.isEmpty()) {
                menu = menuList.get(0);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return menu;
    }

    // Update menu without boolean
    @Override
    public int updateMenuById(int menu_id) {
        int x = -1;
        try {
            // Example: just updating name, description, price, rating, and img
            pstmt = con.prepareStatement(UPDATE);
            // You need to set actual values for these fields
            pstmt.setString(1, "Updated Name");
            pstmt.setString(2, "Updated Description");
            pstmt.setFloat(3, 100.0f);
            pstmt.setFloat(4, 4.5f);
            pstmt.setString(5, "https://example.com/image.jpg");
            pstmt.setInt(6, menu_id);
            x = pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return x;
    }

    @Override
    public int deleteMenuById(int menu_id) {
        int x = -1;
        try {
            pstmt = con.prepareStatement(DELETE);
            pstmt.setInt(1, menu_id);
            x = pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return x;
    }

    private List<Menu> extract(ResultSet result) {
        List<Menu> menuList = new ArrayList<>();
        try {
            while (result.next()) {
                menuList.add(new Menu(
                        result.getInt("menu_id"),
                        result.getInt("rest_id"),
                        result.getString("item_name"),
                        result.getString("description"),
                        result.getFloat("price"),
                        result.getFloat("rating"),
                        result.getString("img")
                ));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return menuList;
    }
}
