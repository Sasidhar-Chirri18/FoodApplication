<%@ page import="java.sql.*, com.foodapps.DataBase.ConnectionFactory" %>
<%
    String cartIdStr = request.getParameter("cart_id");
    String quantityStr = request.getParameter("quantity");

    if (cartIdStr != null && quantityStr != null && !cartIdStr.isEmpty() && !quantityStr.isEmpty()) {
        try {
            int cartId = Integer.parseInt(cartIdStr);
            int quantity = Integer.parseInt(quantityStr);

            Connection con = ConnectionFactory.requestConnection();
            String sql = "UPDATE cart SET quantity = ? WHERE cart_id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, quantity);
            ps.setInt(2, cartId);
            ps.executeUpdate();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
%>
