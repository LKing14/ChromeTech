<%@page import="java.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
	//Capturar datos del formulario
	String email = request.getParameter("email");
	String pass  = request.getParameter("pass");

	// Validar que no estén vacíos
	boolean camposValidos = email != null && !email.trim().equals("")
                     && pass != null && !pass.trim().equals("");

	// Si algún campo está vacío, redirigir de vuelta al login con aviso
	if (!camposValidos) {
    	response.sendRedirect("login.html?error=vacio");
    	return;
	}

	// Cargar el driver de MySQL
	Class.forName("com.mysql.cj.jdbc.Driver");

    // Conexión a la base de datos
    Connection dbconect = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/tienda_online", "root", "");

    // Crear el statement
    Statement dbstatement = dbconect.createStatement();

    // Buscar el cliente con ese email y contraseña
    String sql = "SELECT * FROM clientes WHERE email='" + email + "' AND contrasena='" + pass + "'";
    ResultSet rs = dbstatement.executeQuery(sql);

    boolean loginExitoso = false;

    if (rs.next()) {
        // Login exitoso: guardar datos en la sesión
        loginExitoso = true;
        String nombreCliente = rs.getString("nombre");
        String idCliente     = rs.getString("id");
        String rol           = rs.getString("rol");

        session.setAttribute("idCliente", idCliente);
        session.setAttribute("nombreCliente", nombreCliente);
        session.setAttribute("rol", rol);

        // Cerrar conexión antes de redirigir
        rs.close();
        dbstatement.close();
        dbconect.close();

        // Redirigir según el rol
        if (rol.equals("admin")) {
            response.sendRedirect("admin.jsp");
        } else {
            response.sendRedirect("index.jsp");
        }
        return;
    }

    // Si llega aquí, el login falló: cerrar conexión
    rs.close();
    dbstatement.close();
    dbconect.close();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Sesión - ChromeTech</title>
    <link rel="stylesheet" type="text/css" href="styles.css">
    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@700;900&display=swap" rel="stylesheet">
</head>
<body>

    <!-- NAVBAR -->
    <div class="navbar">
        <span class="titulo-tienda">🎮ChromeTech</span>

        <div class="nav-links">
            <a href="index.jsp">Inicio</a>
            <a href="productos.jsp">Productos</a>
            <a href="login.html">Iniciar Sesión</a>
            <a href="registro.html">Registrarse</a>
        </div>
    </div>

    <!-- CONTENIDO -->
    <div class="contenedor">

        <h1>Iniciar Sesión</h1>

        <div class="mensaje-error">
            ❌ Correo o contraseña incorrectos. Por favor intenta de nuevo.
        </div>

        <a href="login.html" class="btn">Volver al Login</a>

    </div>

    <!-- FOOTER -->
    <div class="footer">
        <p>© 2026 ChromeTech - Programación de Software II</p>
    </div>

</body>
</html>
