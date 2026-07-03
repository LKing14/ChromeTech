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
    <title>Agregar Producto - ChromeTech Admin</title>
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

        <h1>Agregar Producto</h1>

        <div class="formulario" style="width:500px;">
            <form action="admin_guardar_producto.jsp" method="post">

                <label for="nombre">Nombre:</label>
                <input type="text" id="nombre" name="nombre">

                <label for="descripcion">Descripción:</label>
                <input type="text" id="descripcion" name="descripcion">

                <label for="categoria">Categoría:</label>
                <input type="text" id="categoria" name="categoria">

                <label for="precio">Precio:</label>
                <input type="text" id="precio" name="precio">

                <label for="stock">Stock:</label>
                <input type="text" id="stock" name="stock">

                <label for="imagen">URL de la imagen:</label>
                <input type="text" id="imagen" name="imagen">

                <label for="especificaciones">Especificaciones (una por línea):</label>
				<textarea id="especificaciones" name="especificaciones" rows="6"
          			style="width:100%; padding:8px; margin-bottom:15px; border:1px solid #555; background:#111; color:#fff; box-sizing:border-box;"></textarea>

                <input type="submit" value="Guardar Producto">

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