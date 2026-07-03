<%@page import="java.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Verificar que sea admin
    if (session.getAttribute("idCliente") == null || !"admin".equals(session.getAttribute("rol"))) {
        response.sendRedirect("login.html");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Productos - ChromeTech Admin</title>
    <link rel="stylesheet" type="text/css" href="styles.css">
    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@700;900&display=swap" rel="stylesheet">
</head>
<body>

    <!-- NAVBAR ADMIN -->
    <div class="navbar">
        <span class="titulo-tienda">🎮ChromeTech <span style="color:red; font-size:14px;">ADMIN</span></span>

        <div class="nav-links">
            <span style="color:red;">Hola, <%= session.getAttribute("nombreCliente") %></span>
            <a href="admin.jsp">Panel</a>
            <a href="admin_clientes.jsp">Clientes</a>
            <a href="admin_productos.jsp">Productos</a>
            <a href="logout.jsp">Cerrar Sesión</a>
        </div>
    </div>

    <!-- CONTENIDO -->
    <div class="contenedor">

        <h1>Gestión de Productos</h1>

        <div style="margin-bottom:20px;">
            <a href="admin_agregar_producto.jsp" class="btn">➕ Agregar Producto</a>
        </div>

        <%
            // Cargar el driver de MySQL
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Conexión
            Connection dbconect = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/tienda_online", "root", "");

            Statement dbstatement = dbconect.createStatement();

            // Traer todos los productos
            ResultSet rs = dbstatement.executeQuery("SELECT * FROM productos");
        %>

        <table>
            <tr>
                <th>ID</th>
                <th>Nombre</th>
                <th>Categoría</th>
                <th>Precio</th>
                <th>Stock</th>
                <th>Acciones</th>
            </tr>

            <%
                while (rs.next()) {
                    String id = rs.getString("id");
            %>
            <tr>
                <td><%= id %></td>
                <td><%= rs.getString("nombre") %></td>
                <td><%= rs.getString("categoria") %></td>
                <td>$<%= rs.getString("precio") %></td>
                <td><%= rs.getString("stock") %></td>
                <td>
                    <a href="admin_editar_producto.jsp?id=<%= id %>" class="enlace">Editar</a>
                    &nbsp;|&nbsp;
                    <a href="admin_eliminar_producto.jsp?id=<%= id %>" class="enlace"
                       onclick="return confirm('¿Seguro que deseas eliminar este producto?');">Eliminar</a>
                </td>
            </tr>
            <%
                } // fin while

                rs.close();
                dbstatement.close();
                dbconect.close();
            %>

        </table>

    </div>

    <!-- FOOTER -->
    <div class="footer">
        <p>© 2026 ChromeTech - Programación de Software II</p>
    </div>

</body>
</html>