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
    <title>Clientes - ChromeTech Admin</title>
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

        <h1>Lista de Clientes</h1>

        <%
            // Cargar el driver de MySQL
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Conexión
            Connection dbconect = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/tienda_online", "root", "");

            Statement dbstatement = dbconect.createStatement();

            // Traer todos los clientes
            ResultSet rs = dbstatement.executeQuery("SELECT * FROM clientes");
        %>

        <table>
            <tr>
                <th>ID</th>
                <th>Nombre</th>
                <th>Email</th>
                <th>Teléfono</th>
                <th>Rol</th>
				<th>Acción</th>
            </tr>

            <%
                while (rs.next()) {
            %>
            <tr>
                <%
                    String idCli  = rs.getString("id");
                    String rolCli = rs.getString("rol");
                %>
                <td><%= idCli %></td>
                <td><%= rs.getString("nombre") %></td>
                <td><%= rs.getString("email") %></td>
                <td><%= rs.getString("telefono") %></td>
                <td><%= rolCli %></td>
                <td>
                    <%
                        if ("admin".equals(rolCli)) {
                    %>
                        <a href="admin_cambiar_rol.jsp?id=<%= idCli %>&rol=cliente" class="enlace">Quitar admin</a>
                    <%
                        } else {
                    %>
                        <a href="admin_cambiar_rol.jsp?id=<%= idCli %>&rol=admin" class="enlace">Hacer admin</a>
                    <%
                        }
                    %>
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