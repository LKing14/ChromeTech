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
    <title>Mi Carrito - ChromeTech</title>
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

        <h1>Mi Carrito</h1>

        <%
            // Tomar el id del cliente desde la sesión
            String idCliente = (String) session.getAttribute("idCliente");

            // Cargar el driver de MySQL
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Conexión
            Connection dbconect = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/tienda_online", "root", "");

            Statement dbstatement = dbconect.createStatement();

            // Consulta que une carrito + productos
            String sql =
                "SELECT c.id, pr.nombre, pr.precio, c.cantidad " +
                "FROM carrito c " +
                "JOIN productos pr ON c.id_producto = pr.id " +
                "WHERE c.id_cliente=" + idCliente;

            ResultSet rs = dbstatement.executeQuery(sql);

            // Variable para el total general
            double totalGeneral = 0;
        %>

        <table>
            <tr>
                <th>Producto</th>
                <th>Precio Unit.</th>
                <th>Cantidad</th>
                <th>Subtotal</th>
                <th>Acción</th>
            </tr>

            <%
                while (rs.next()) {
                    String nombre   = rs.getString("nombre");
                    double precio   = rs.getDouble("precio");
                    int    cantidad = rs.getInt("cantidad");
                    String idCarrito = rs.getString("id");

                    double subtotal = precio * cantidad;
                    totalGeneral = totalGeneral + subtotal;
            %>
            <tr>
                <td><%= nombre %></td>
                <td>$<%= String.format("%.2f", precio) %></td>
                <td>
                    <form action="actualizar_carrito.jsp" method="post" style="display:flex; gap:5px; align-items:center;">
                        <input type="hidden" name="id" value="<%= idCarrito %>">
                        <input type="text" name="cantidad" value="<%= cantidad %>"
                               style="width:50px; padding:5px; background:#111; color:#fff; border:1px solid #555; border-radius:5px;">
                        <input type="submit" value="Actualizar" class="btn" style="padding:5px 10px; font-size:12px;">
                    </form>
                </td>
                <td>$<%= String.format("%.2f", subtotal) %></td>
                <td><a href="eliminar_carrito.jsp?id=<%= idCarrito %>" class="enlace"
       			onclick="return confirm('¿Seguro que deseas eliminar este producto del carrito?');">Eliminar</a></td>
            </tr>
            <%
                } // fin while

                rs.close();
                dbstatement.close();
                dbconect.close();
            %>

        </table>

        <!-- Total y botón de confirmar -->
        <div style="margin-top:25px; text-align:right;">
            <p style="font-size:24px; color:#ffffff; margin-bottom:15px;">
                Total: <strong style="color:red;">$<%= String.format("%.2f", totalGeneral) %></strong>
            </p>
            <a href="productos.jsp" class="btn-secundario">Seguir Comprando</a>
            &nbsp;
            <a href="vaciar_carrito.jsp" class="btn-secundario"
               onclick="return confirm('¿Vaciar todo el carrito?');">Vaciar Carrito</a>
            &nbsp;
            <a href="confirmar_compra.jsp" class="btn">Confirmar Compra</a>
        </div>

    </div>

    <!-- FOOTER -->
    <div class="footer">
        <p>© 2026 ChromeTech - Programación de Software II</p>
    </div>

</body>
</html>