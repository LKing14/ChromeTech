<%@page import="java.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Leer los datos del formulario como UTF-8 (para tildes y eñes)
    request.setCharacterEncoding("UTF-8");

    // Capturar los datos del formulario
    String nombre   = request.getParameter("nombre");
    String email    = request.getParameter("email");
    String telefono = request.getParameter("telefono");
    String pass     = request.getParameter("pass");

    // Validar el teléfono: formato Panamá (empieza con 2,3,5,6 o 7 y 8 dígitos)
    boolean telefonoValido = telefono != null && telefono.matches("[23567][0-9]{3}-?[0-9]{4}");

    // Validar que nombre y email no estén vacíos
    boolean nombreValido = nombre != null && !nombre.trim().equals("");
    boolean emailValido  = email  != null && !email.trim().equals("") && email.contains("@");

    // Validar la contraseña: mínimo 8 caracteres, al menos 1 mayúscula y al menos 2 números
    boolean passValido = false;
    if (pass != null && pass.length() >= 8) {
        int mayusculas = 0;
        int numeros = 0;
        for (int i = 0; i < pass.length(); i++) {
            char c = pass.charAt(i);
            if (Character.isUpperCase(c)) {
                mayusculas++;
            }
            if (Character.isDigit(c)) {
                numeros++;
            }
        }
        if (mayusculas >= 1 && numeros >= 2) {
            passValido = true;
        }
    }

    // Todo debe ser válido para registrar
    boolean datosValidos = telefonoValido && nombreValido && emailValido && passValido;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registro - ChromeTech</title>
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

    <%
        if (!datosValidos) {
            // Algún dato es inválido: no se inserta nada
    %>
        <div class="mensaje-error">
            ❌ No se completó el registro. Verifica que:<br>
            • Todos los campos estén llenos<br>
            • El teléfono tenga 8 dígitos válidos (ej: 6000-0000)<br>
            • La contraseña tenga mínimo 8 caracteres, al menos 1 mayúscula y 2 números
        </div>

        <div>
            <a href="registro.html" class="btn">Volver a Registro</a>
        </div>

    <%
        } else {
            // Datos válidos: revisar si el correo ya está registrado

            // Cargar el driver de MySQL
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Conexión a la base de datos
            Connection dbconect = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/tienda_online", "root", "");

            Statement dbstatement = dbconect.createStatement();

            // Buscar si ya existe un cliente con ese correo
            ResultSet rsCorreo = dbstatement.executeQuery(
                "SELECT * FROM clientes WHERE email='" + email + "'");

            if (rsCorreo.next()) {
                // El correo ya existe: no registrar
                rsCorreo.close();
                dbstatement.close();
                dbconect.close();
    %>
        <div class="mensaje-error">
            ❌ El correo <strong><%= email %></strong> ya está registrado. Intenta con otro.
        </div>

        <div>
            <a href="registro.html" class="btn">Volver a Registro</a>
        </div>
    <%
            } else {
                // El correo está libre: insertar el nuevo cliente
                rsCorreo.close();

                String sql = "INSERT INTO clientes (nombre, email, contrasena, telefono) " +
                             "VALUES ('" + nombre + "','" + email + "','" + pass + "','" + telefono + "')";
                dbstatement.executeUpdate(sql);

                dbstatement.close();
                dbconect.close();
    %>
        <div class="mensaje-ok">
            ✅ ¡Registro exitoso! Bienvenido, <strong><%= nombre %></strong>.
        </div>

        <div>
            <a href="login.html" class="btn">Ir a Iniciar Sesión</a>
            &nbsp;
            <a href="index.jsp" class="btn-secundario">Volver al Inicio</a>
        </div>
    <%
            }
        }
    %>

    </div>

    <!-- FOOTER -->
    <div class="footer">
        <p>© 2026 ChromeTech - Programación de Software II</p>
    </div>

</body>
</html>
