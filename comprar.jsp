<%@page import="java.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Verificar que haya una sesión iniciada
    if (session.getAttribute("idCliente") == null) {
        response.sendRedirect("login.html");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Detalle - ChromeTech</title>
	<link rel="stylesheet" type="text/css" href="styles.css">
	<link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@700;900&display=swap" rel="stylesheet">
</head>
<body>

	<%
    	// Contar items del carrito (solo si hay sesión)
    	int totalCarrito = 0;
    	if (session.getAttribute("idCliente") != null) {
        	String idCli = (String) session.getAttribute("idCliente");

        	Class.forName("com.mysql.cj.jdbc.Driver");
        	Connection conCarrito = DriverManager.getConnection(
            	"jdbc:mysql://localhost:3306/tienda_online", "root", "");
        	Statement stCarrito = conCarrito.createStatement();

        	ResultSet rsCarrito = stCarrito.executeQuery(
            	"SELECT COUNT(*) AS total FROM carrito WHERE id_cliente=" + idCli);
        	rsCarrito.next();
        	totalCarrito = rsCarrito.getInt("total");

        	rsCarrito.close();
        	stCarrito.close();
        	conCarrito.close();
    	}
	%>

    <!-- NAVBAR -->
    <div class="navbar">
        <span class="titulo-tienda">🎮ChromeTech</span>

        <div class="nav-links">
            <%
                if (session.getAttribute("idCliente") != null) {
            %>
                    <span style="color:red;">Hola, <%= session.getAttribute("nombreCliente") %></span>
                    <a href="index.jsp">Inicio</a>
                    <a href="productos.jsp">Productos</a>
                    <a href="carrito.jsp">Mi Carrito (<%= totalCarrito %>)</a>
                    <a href="historial.jsp">Mi Historial</a>
                    <a href="logout.jsp">Cerrar Sesión</a>
            <%
                } else {
            %>
                    <a href="index.jsp">Inicio</a>
                    <a href="productos.jsp">Productos</a>
                    <a href="login.html">Iniciar Sesión</a>
                    <a href="registro.html">Registrarse</a>
            <%
                }
            %>
        </div>
    </div>

    <!-- CONTENIDO -->
    <div class="contenedor">

        <%
            // Recibir el id del producto desde la URL
            String idProducto = request.getParameter("id");

            // Cargar el driver de MySQL
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Conexión a la base de datos
            Connection dbconect = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/tienda_online", "root", "");

            Statement dbstatement = dbconect.createStatement();

            // Consultar el producto específico
            ResultSet rs = dbstatement.executeQuery(
                "SELECT * FROM productos WHERE id=" + idProducto);

            if (rs.next()) {
                String nombre          = rs.getString("nombre");
                String descripcion     = rs.getString("descripcion");
                double precio          = rs.getDouble("precio");
                String stock           = rs.getString("stock");
                String imagen          = rs.getString("imagen");
                String especificaciones = rs.getString("especificaciones");
                String categoria       = rs.getString("categoria");
        %>

        <!-- SECCIÓN SUPERIOR: dos columnas -->
        <div class="detalle-producto">

            <!-- Columna izquierda: imagen -->
            <div class="detalle-imagen">
                <img src="<%= imagen %>" alt="<%= nombre %>">
            </div>

            <!-- Columna derecha: info y compra -->
            <div class="detalle-info">
                <p class="detalle-sku">SKU: <%= idProducto %></p>
                <span class="etiqueta-categoria"><%= categoria %></span>
                <h1 style="border:none;"><%= nombre %></h1>
                
                <%
                // Mostrar aviso según el tipo de error
                if ("stock".equals(request.getParameter("error"))) {
            %>
                <div class="mensaje-error">
                    ❌ No hay suficiente stock disponible para esa cantidad.
                </div>
            <%
                } else if ("cantidad".equals(request.getParameter("error"))) {
            %>
                <div class="mensaje-error">
                    ❌ La cantidad ingresada no es válida. Escribe solo números.
                </div>
            <%
                }
            %>
                <p style="color:#cccccc; margin-bottom:15px;"><%= descripcion %></p>
                <p class="precio" style="font-size:32px;">$<%= String.format("%.2f", precio) %></p>
                <p style="color:#cccccc; margin-bottom:20px;">Disponibles: <strong style="color:#ffffff;"><%= stock %></strong></p>

                <!-- Formulario para agregar al carrito -->
                <form action="agregar_carrito.jsp" method="post">
                    <input type="hidden" name="id_producto" value="<%= idProducto %>">

                    <label for="cantidad" style="font-weight:bold; color:#ffffff;">Cantidad:</label>
                    <input type="text" id="cantidad" name="cantidad" value="1"
                           style="padding:8px; width:80px; margin:8px 0 20px 0; border:1px solid #555; background:#111; color:#fff;">
                    <br>
                    <input type="submit" value="🛒 Agregar al Carrito" class="btn"
                           style="padding:12px 25px; font-size:16px;">
                </form>
            </div>
        </div>

        <!-- SECCIÓN INFERIOR: descripción detallada -->
        <div class="descripcion-detallada">
            <h2>Descripción Detallada</h2>
            <pre class="specs"><%= especificaciones %></pre>
        </div>

        <%
            }
            rs.close();
            dbstatement.close();
            dbconect.close();
        %>

        <br>
        <a href="productos.jsp" class="btn">Volver a Productos</a>

    </div>

    <!-- FOOTER -->
    <div class="footer">
        <p>© 2026 ChromeTech - Programación de Software II</p>
    </div>

</body>
</html>