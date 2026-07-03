<%@page import="java.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
	
	//Leer los datos del formulario como UTF-8 (para tildes y eñes)
	request.setCharacterEncoding("UTF-8");

    // Verificar que sea admin
    if (session.getAttribute("idCliente") == null || !"admin".equals(session.getAttribute("rol"))) {
        response.sendRedirect("login.html");
        return;
    }

    // Capturar los datos del formulario
    String id              = request.getParameter("id");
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

    // Actualizar el producto
    String sql = "UPDATE productos SET " +
                 "nombre='" + nombre + "', " +
                 "descripcion='" + descripcion + "', " +
                 "categoria='" + categoria + "', " +
                 "precio='" + precio + "', " +
                 "stock='" + stock + "', " +
                 "imagen='" + imagen + "', " +
                 "especificaciones='" + especificaciones + "' " +
                 "WHERE id=" + id;
    dbstatement.executeUpdate(sql);

    dbstatement.close();
    dbconect.close();

    // Volver a la lista de productos
    response.sendRedirect("admin_productos.jsp");
%>