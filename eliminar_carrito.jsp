<%@page import="java.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Verificar sesión
    if (session.getAttribute("idCliente") == null) {
        response.sendRedirect("login.html");
        return;
    }

    // Recibir el id de la fila del carrito a eliminar
    String idCarrito = request.getParameter("id");

    // Cargar el driver de MySQL
    Class.forName("com.mysql.cj.jdbc.Driver");

    // Conexión
    Connection dbconect = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/tienda_online", "root", "");

    Statement dbstatement = dbconect.createStatement();

    // Eliminar el producto del carrito
    dbstatement.executeUpdate("DELETE FROM carrito WHERE id=" + idCarrito);

    dbstatement.close();
    dbconect.close();

    // Volver al carrito
    response.sendRedirect("carrito.jsp");
%>