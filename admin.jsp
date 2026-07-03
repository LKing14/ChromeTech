<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Verificar que haya sesión Y que sea admin
    if (session.getAttribute("idCliente") == null || !"admin".equals(session.getAttribute("rol"))) {
        response.sendRedirect("login.html");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Panel de Administrador - ChromeTech</title>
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

        <h1>Panel de Administrador</h1>
        <p style="color:#cccccc; margin-bottom:30px;">
            Bienvenido al panel de control de ChromeTech. Desde aquí puedes gestionar clientes y productos.
        </p>

        <!-- TARJETAS DE ACCESO -->
        <div style="display:flex; gap:20px; flex-wrap:wrap;">

            <div style="background:#393e41; padding:30px; border-radius:12px; width:280px;">
                <h2>👥 Clientes</h2>
                <p style="color:#cccccc; margin-bottom:20px;">
                    Consulta la lista de todos los usuarios registrados en la tienda.
                </p>
                <a href="admin_clientes.jsp" class="btn">Ver Clientes</a>
            </div>

            <div style="background:#393e41; padding:30px; border-radius:12px; width:280px;">
                <h2>📦 Productos</h2>
                <p style="color:#cccccc; margin-bottom:20px;">
                    Agrega, edita o elimina los productos del catálogo.
                </p>
                <a href="admin_productos.jsp" class="btn">Gestionar Productos</a>
            </div>

        </div>

    </div>

    <!-- FOOTER -->
    <div class="footer">
        <p>© 2026 ChromeTech - Programación de Software II</p>
    </div>

</body>
</html>