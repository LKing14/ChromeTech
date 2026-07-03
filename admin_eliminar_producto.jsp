<%@page import="java.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Verificar que sea admin
    if (session.getAttribute("idCliente") == null || !"admin".equals(session.getAttribute("rol"))) {
        response.sendRedirect("login.html");
        return;
    }

    // Recibir el id del producto a eliminar
    String idProducto = request.getParameter("id");

    // Cargar el driver de MySQL
    Class.forName("com.mysql.cj.jdbc.Driver");

    // Conexión
    Connection dbconect = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/tienda_online", "root", "");

    Statement dbstatement = dbconect.createStatement();

    // Borrar primero las referencias (para no romper las llaves foráneas)
    dbstatement.executeUpdate("DELETE FROM carrito WHERE id_producto=" + idProducto);
    dbstatement.executeUpdate("DELETE FROM detalle_pedidos WHERE id_producto=" + idProducto);

    // Ahora borrar el producto
    dbstatement.executeUpdate("DELETE FROM productos WHERE id=" + idProducto);

    dbstatement.close();
    dbconect.close();

    // Volver a la lista de productos
    response.sendRedirect("admin_productos.jsp");
%>