<%@ page import="java.sql.*, com.foodapps.DataBase.ConnectionFactory"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
    int cart_id = Integer.parseInt(request.getParameter("cart_id"));
    try {
        Connection con = ConnectionFactory.requestConnection();
        String sql = "DELETE FROM cart WHERE cart_id = ?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, cart_id);
        ps.executeUpdate();
        response.sendRedirect("Cart.jsp");
    } catch(Exception e) { e.printStackTrace(); }
%>
