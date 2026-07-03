<%@page import="java.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Verificar sesión
    if (session.getAttribute("idCliente") == null) {
        response.sendRedirect("login.html");
        return;
    }

    String idCliente = (String) session.getAttribute("idCliente");

    // Cargar el driver de MySQL
    Class.forName("com.mysql.cj.jdbc.Driver");

    // Conexión
    Connection dbconect = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/tienda_online", "root", "");

    Statement dbstatement = dbconect.createStatement();

    // Vaciar todo el carrito del cliente
    dbstatement.executeUpdate("DELETE FROM carrito WHERE id_cliente=" + idCliente);

    dbstatement.close();
    dbconect.close();

    // Volver al carrito
    response.sendRedirect("carrito.jsp");
%>