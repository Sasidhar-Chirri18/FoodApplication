<%@ page import="java.sql.*, com.foodapps.DataBase.ConnectionFactory" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    int menu_id = Integer.parseInt(request.getParameter("menu_id"));
    int rest_id = Integer.parseInt(request.getParameter("res_id"));
    String item_name = request.getParameter("item_name");
    String price = request.getParameter("price");
    String img = request.getParameter("img");

    try {
        Connection con = ConnectionFactory.requestConnection();
        String sql = "INSERT INTO cart (menu_id, rest_id, item_name, price, img) VALUES (?, ?, ?, ?, ?)";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, menu_id);
        ps.setInt(2, rest_id);
        ps.setString(3, item_name);
        ps.setString(4, price);
        ps.setString(5, img);
        ps.executeUpdate();

        con.close();
        response.sendRedirect("Cart.jsp");
    } catch(Exception e) {
        e.printStackTrace();
    }
%>
