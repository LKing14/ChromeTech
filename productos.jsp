<%@page import="java.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Productos - ChromeTech</title>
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

	<!-- ENCABEZADO: título + buscador en la misma fila -->
	<div class="encabezado-productos">
    	<h1 style="margin-bottom:0; border:none;">Nuestros Productos</h1>

    <!-- BUSCADOR -->
    	<form action="productos.jsp" method="get" class="form-busqueda">
    	<input type="hidden" name="categoria" value="<%= request.getParameter("categoria") == null ? "" : request.getParameter("categoria") %>">
    	<input type="text" name="busqueda" placeholder="Buscar producto..."
           style="padding:10px; width:250px; border:1px solid #555; background:#111; color:#fff; border-radius:8px;">
    	<input type="submit" value="Buscar" class="btn">
		</form>
	</div>
        
        <%
            // Cargar el driver de MySQL
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Conexión a la base de datos
            Connection dbconect = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/tienda_online", "root", "");

         	// Crear el statement
            Statement dbstatement = dbconect.createStatement();

         // Recibir el texto buscado y la categoría (si los hay)
            String busqueda  = request.getParameter("busqueda");
            String categoria = request.getParameter("categoria");

            // Empezar la consulta base
            String sqlProductos = "SELECT * FROM productos WHERE 1=1";

            // Si hay categoría, agregarla al filtro
            if (categoria != null && !categoria.equals("")) {
                sqlProductos = sqlProductos + " AND categoria = '" + categoria + "'";
            }

            // Si hay búsqueda, agregarla al filtro
            if (busqueda != null && !busqueda.equals("")) {
                sqlProductos = sqlProductos + " AND nombre LIKE '%" + busqueda + "%'";
            }

            ResultSet rs = dbstatement.executeQuery(sqlProductos);

            // Contar cuántos productos hay (usando la misma condición)
            // Reemplazamos "SELECT *" por "SELECT COUNT(*)" en la consulta
            String sqlConteo = sqlProductos.replace("SELECT *", "SELECT COUNT(*) AS total");
            Statement stConteo = dbconect.createStatement();
            ResultSet rsConteo = stConteo.executeQuery(sqlConteo);
            rsConteo.next();
            int totalProductos = rsConteo.getInt("total");
            rsConteo.close();
            stConteo.close();
        %>

                <p style="color:#cccccc; margin-bottom:20px;">
                    <strong style="color:#ffffff;"><%= totalProductos %></strong> producto(s) encontrado(s)
                </p>
        
        <!-- FILTROS POR CATEGORÍA -->
        <div style="margin-bottom:25px; text-align:center;">
            <a href="productos.jsp" class="<%= (categoria == null || categoria.equals("")) ? "btn-filtro-activo" : "btn-secundario" %>">Todos</a>
            <a href="productos.jsp?categoria=Tarjetas Graficas" class="<%= "Tarjetas Graficas".equals(categoria) ? "btn-filtro-activo" : "btn-secundario" %>">Tarjetas Gráficas</a>
            <a href="productos.jsp?categoria=Procesadores" class="<%= "Procesadores".equals(categoria) ? "btn-filtro-activo" : "btn-secundario" %>">Procesadores</a>
            <a href="productos.jsp?categoria=Memoria RAM" class="<%= "Memoria RAM".equals(categoria) ? "btn-filtro-activo" : "btn-secundario" %>">Memoria RAM</a>
            <a href="productos.jsp?categoria=Almacenamiento" class="<%= "Almacenamiento".equals(categoria) ? "btn-filtro-activo" : "btn-secundario" %>">Almacenamiento</a>
            <a href="productos.jsp?categoria=Cases" class="<%= "Cases".equals(categoria) ? "btn-filtro-activo" : "btn-secundario" %>">Cases</a>
            <a href="productos.jsp?categoria=Fuentes" class="<%= "Fuentes".equals(categoria) ? "btn-filtro-activo" : "btn-secundario" %>">Fuentes</a>
            <a href="productos.jsp?categoria=Enfriamiento" class="<%= "Enfriamiento".equals(categoria) ? "btn-filtro-activo" : "btn-secundario" %>">Enfriamiento</a>
            <a href="productos.jsp?categoria=Tarjetas Madre" class="<%= "Tarjetas Madre".equals(categoria) ? "btn-filtro-activo" : "btn-secundario" %>">Tarjetas Madre</a>
        </div>

        <div class="grid-productos">
            <div class="fila-productos">

           <%
                // Variable para saber si hubo productos
                boolean hayProductos = false;

                // Recorrer los productos con un while
                while (rs.next()) {
                    hayProductos = true;
                    String nombre      = rs.getString("nombre");
                    String descripcion = rs.getString("descripcion");
                    double precio      = rs.getDouble("precio");
                    String stock       = rs.getString("stock");
                    String id          = rs.getString("id");
                    String imagen      = rs.getString("imagen");
            %>

                <a href="comprar.jsp?id=<%= id %>" class="tarjeta-producto">
                    <img src="<%= imagen %>" alt="<%= nombre %>" class="img-producto">
                    <h3><%= nombre %></h3>
                    <p><%= descripcion %></p>
                    <p class="precio">$<%= String.format("%.2f", precio) %></p>
                    <p style="font-size:12px; color:#999;">Stock: <%= stock %></p>
                </a>

            <%
                } // fin while

                // Cerrar conexión
                rs.close();
                dbstatement.close();
                dbconect.close();
            %>

            </div>
        </div>

        <%
            // Si no hubo ningún producto, mostrar mensaje
            if (!hayProductos) {
        %>
            <p style="text-align:center; color:#cccccc; font-size:18px; margin-top:30px;">
                😕 No se encontraron productos.
            </p>
        <%
            }
        %>

       	</div>

    <!-- FOOTER -->
    <div class="footer">
        <p>© 2026 ChromeTech - Programación de Software II</p>
    </div>

</body>
</html>
