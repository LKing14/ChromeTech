<%@page import="java.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Verificar sesión
    if (session.getAttribute("idCliente") == null) {
        response.sendRedirect("login.html");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Detalle del Pedido - ChromeTech</title>
    <link rel="stylesheet" type="text/css" href="styles.css">
    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@700;900&display=swap" rel="stylesheet">
</head>
<body>

    <!-- NAVBAR -->
    <div class="navbar">
        <span class="titulo-tienda">🎮ChromeTech</span>

        <div class="nav-links">
            <span style="color:red;">Hola, <%= session.getAttribute("nombreCliente") %></span>
            <a href="index.jsp">Inicio</a>
            <a href="productos.jsp">Productos</a>
            <a href="carrito.jsp">Mi Carrito</a>
            <a href="historial.jsp">Mi Historial</a>
            <a href="logout.jsp">Cerrar Sesión</a>
        </div>
    </div>

    <!-- CONTENIDO -->
    <div class="contenedor">

        <%
            // Recibir el id del pedido desde la URL
            String idPedido = request.getParameter("id");
            String idCliente = (String) session.getAttribute("idCliente");

            // Cargar el driver de MySQL
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Conexión
            Connection dbconect = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/tienda_online", "root", "");

            Statement dbstatement = dbconect.createStatement();

            // Verificar que el pedido pertenezca a este cliente (seguridad)
            ResultSet rsCheck = dbstatement.executeQuery(
                "SELECT * FROM pedidos WHERE id=" + idPedido + " AND id_cliente=" + idCliente);

            if (rsCheck.next()) {
                String fecha = rsCheck.getString("fecha");
                String total = rsCheck.getString("total");
                rsCheck.close();
        %>

        <h1>Pedido #<%= idPedido %></h1>
        <p style="color:#cccccc; margin-bottom:20px;">
            Fecha: <%= fecha %> &nbsp;|&nbsp; Total: <strong style="color:red;">$<%= String.format("%.2f", Double.parseDouble(total)) %></strong>
        </p>

        <table>
            <tr>
                <th>Producto</th>
                <th>Cantidad</th>
                <th>Precio Unit.</th>
                <th>Subtotal</th>
            </tr>

            <%
                // Traer los productos de este pedido
                String sqlDetalle =
                    "SELECT pr.nombre, dp.cantidad, dp.precio_unit " +
                    "FROM detalle_pedidos dp " +
                    "JOIN productos pr ON dp.id_producto = pr.id " +
                    "WHERE dp.id_pedido=" + idPedido;

                ResultSet rsDetalle = dbstatement.executeQuery(sqlDetalle);

                while (rsDetalle.next()) {
                    double precio = rsDetalle.getDouble("precio_unit");
                    int cantidad = rsDetalle.getInt("cantidad");
                    double subtotal = precio * cantidad;
            %>
            <tr>
                <td><%= rsDetalle.getString("nombre") %></td>
                <td><%= cantidad %></td>
                <td>$<%= String.format("%.2f", precio) %></td>
                <td>$<%= String.format("%.2f", subtotal) %></td>
            </tr>
            <%
                } // fin while
                rsDetalle.close();
            %>

        </table>

        <%
            } else {
                // El pedido no es de este cliente o no existe
                rsCheck.close();
        %>
            <h1>Pedido no encontrado</h1>
            <p style="color:#cccccc;">Este pedido no existe o no te pertenece.</p>
        <%
            }

            dbstatement.close();
            dbconect.close();
        %>

        <br>
        <a href="historial.jsp" class="btn">Volver al Historial</a>

    </div>

    <!-- FOOTER -->
    <div class="footer">
        <p>© 2026 ChromeTech - Programación de Software II</p>
    </div>

</body>
</html>