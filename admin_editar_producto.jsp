<%@page import="java.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Verificar que sea admin
    if (session.getAttribute("idCliente") == null || !"admin".equals(session.getAttribute("rol"))) {
        response.sendRedirect("login.html");
        return;
    }

    // Recibir el id del producto a editar
    String idProducto = request.getParameter("id");

    // Cargar el driver de MySQL
    Class.forName("com.mysql.cj.jdbc.Driver");

    // Conexión
    Connection dbconect = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/tienda_online", "root", "");

    Statement dbstatement = dbconect.createStatement();

    // Consultar los datos actuales del producto
    ResultSet rs = dbstatement.executeQuery("SELECT * FROM productos WHERE id=" + idProducto);
    rs.next();

    String nombre          = rs.getString("nombre");
    String descripcion     = rs.getString("descripcion");
    String categoria       = rs.getString("categoria");
    String precio          = rs.getString("precio");
    String stock           = rs.getString("stock");
    String imagen          = rs.getString("imagen");
    String especificaciones = rs.getString("especificaciones");

    rs.close();
    dbstatement.close();
    dbconect.close();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Editar Producto - ChromeTech Admin</title>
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

        <h1>Editar Producto</h1>

        <div class="formulario" style="width:500px;">
            <form action="admin_actualizar_producto.jsp" method="post">

                <!-- Campo oculto con el id del producto -->
                <input type="hidden" name="id" value="<%= idProducto %>">

                <label for="nombre">Nombre:</label>
                <input type="text" id="nombre" name="nombre" value="<%= nombre %>">

                <label for="descripcion">Descripción:</label>
                <input type="text" id="descripcion" name="descripcion" value="<%= descripcion %>">

                <label for="categoria">Categoría:</label>
                <input type="text" id="categoria" name="categoria" value="<%= categoria %>">

                <label for="precio">Precio:</label>
                <input type="text" id="precio" name="precio" value="<%= precio %>">

                <label for="stock">Stock:</label>
                <input type="text" id="stock" name="stock" value="<%= stock %>">

                <label for="imagen">URL de la imagen:</label>
                <input type="text" id="imagen" name="imagen" value="<%= imagen %>">

                <label for="especificaciones">Especificaciones (una por línea):</label>
                <textarea id="especificaciones" name="especificaciones" rows="6"
                          style="width:100%; padding:8px; margin-bottom:15px; border:1px solid #555; background:#111; color:#fff; box-sizing:border-box;"><%= especificaciones %></textarea>

                <input type="submit" value="Guardar Cambios">

            </form>
            <br>
            <a href="admin_productos.jsp" class="btn">Volver a Productos</a>
        </div>

    </div>

    <!-- FOOTER -->
    <div class="footer">
        <p>© 2026 ChromeTech - Programación de Software II</p>
    </div>

</body>
</html>
</html>