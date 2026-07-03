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
    <title>Historial de Compras - ChromeTech</title>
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

        <h1>Mi Historial de Compras</h1>

        <%
            // Tomar el id del cliente desde la sesión
            String idCliente     = (String) session.getAttribute("idCliente");
            String nombreCliente = (String) session.getAttribute("nombreCliente");
            
            // Cargar el driver de MySQL
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Conexión a la base de datos
            Connection dbconect = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/tienda_online", "root", "");

            Statement dbstatement = dbconect.createStatement();
        %>

        <p style="margin-bottom:20px;">Historial de compras de: <strong><%= nombreCliente %></strong></p>

        <table>
            <tr>
                <th># Pedido</th>
                <th>Fecha</th>
                <th>Total</th>
                <th>Detalle</th>
            </tr>

            <%
                // Consulta solo de los pedidos (sin repetir por producto)
                String sqlHistorial =
                    "SELECT id, fecha, total FROM pedidos WHERE id_cliente=" + idCliente + " ORDER BY id DESC";

                ResultSet rsPedidos = dbstatement.executeQuery(sqlHistorial);

                boolean hayPedidos = false;
                while (rsPedidos.next()) {
                    hayPedidos = true;
                    String idPedido = rsPedidos.getString("id");
            %>
            <tr>
                <td><%= idPedido %></td>
                <td><%= rsPedidos.getString("fecha") %></td>
                <td>$<%= String.format("%.2f", rsPedidos.getDouble("total")) %></td>
                <td><a href="detalle_pedido.jsp?id=<%= idPedido %>" class="enlace">Ver detalle</a></td>
            </tr>
            <%
                } // fin while

                rsPedidos.close();
                dbstatement.close();
                dbconect.close();
            %>

        </table>

        <%
            if (!hayPedidos) {
        %>
            <p style="text-align:center; color:#cccccc; font-size:18px; margin-top:20px;">
                Aún no has realizado ninguna compra.
            </p>
        <%
            }
        %>

        <br>
        <a href="index.jsp" class="btn">Volver al Inicio</a>

    </div>

    <!-- FOOTER -->
    <div class="footer">
        <p>© 2026 ChromeTech - Programación de Software II</p>
    </div>

</body>
</html>
