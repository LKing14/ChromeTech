<%@page import="java.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Verificar que sea admin
    if (session.getAttribute("idCliente") == null || !"admin".equals(session.getAttribute("rol"))) {
        response.sendRedirect("login.html");
        return;
    }

    // Capturar los datos del formulario
    String nombre          = request.getParameter("nombre");
    String descripcion     = request.getParameter("descripcion");
    String categoria       = request.getParameter("categoria");
    String precio          = request.getParameter("precio");
    String stock           = request.getParameter("stock");
    String imagen          = request.getParameter("imagen");
    String especificaciones = request.getParameter("especificaciones");

    // Cargar el driver de MySQL
    Class.forName("com.mysql.cj.jdbc.Driver");

    // Conexión
    Connection dbconect = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/tienda_online", "root", "");

    Statement dbstatement = dbconect.createStatement();

    // Insertar el nuevo producto
    String sql = "INSERT INTO productos (nombre, descripcion, categoria, precio, stock, imagen, especificaciones) " +
                 "VALUES ('" + nombre + "','" + descripcion + "','" + categoria + "','" +
                 precio + "','" + stock + "','" + imagen + "','" + especificaciones + "')";
    dbstatement.executeUpdate(sql);

    dbstatement.close();
    dbconect.close();

    // Volver a la lista de productos
    response.sendRedirect("admin_productos.jsp");
%>