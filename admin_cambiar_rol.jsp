<%@page import="java.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Verificar que sea admin
    if (session.getAttribute("idCliente") == null || !"admin".equals(session.getAttribute("rol"))) {
        response.sendRedirect("login.html");
        return;
    }

    // Recibir el id del cliente y el nuevo rol
    String idCliente = request.getParameter("id");
    String nuevoRol  = request.getParameter("rol");

    // Validar que el rol sea uno de los permitidos (seguridad)
    if (!nuevoRol.equals("admin") && !nuevoRol.equals("cliente")) {
        response.sendRedirect("admin_clientes.jsp");
        return;
    }

    // Cargar el driver de MySQL
    Class.forName("com.mysql.cj.jdbc.Driver");

    // Conexión
    Connection dbconect = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/tienda_online", "root", "");

    Statement dbstatement = dbconect.createStatement();

    // Cambiar el rol del cliente
    dbstatement.executeUpdate(
        "UPDATE clientes SET rol='" + nuevoRol + "' WHERE id=" + idCliente);

    dbstatement.close();
    dbconect.close();

    // Volver a la lista de clientes
    response.sendRedirect("admin_clientes.jsp");
%>