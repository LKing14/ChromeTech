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
    <title>Compra Confirmada - ChromeTech</title>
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
            <span style="color:red;">Hola, <%= session.getAttribute("nombreCliente") %></span>
            <a href="index.jsp">Inicio</a>
            <a href="productos.jsp">Productos</a>
            <a href="carrito.jsp">Mi Carrito (<%= totalCarrito %>)</a>
            <a href="historial.jsp">Mi Historial</a>
            <a href="logout.jsp">Cerrar Sesión</a>
        </div>
    </div>

    <!-- CONTENIDO -->
    <div class="contenedor">

        <h1>Confirmación de Compra</h1>

        <%
            // Tomar el id del cliente desde la sesión
            String idCliente = (String) session.getAttribute("idCliente");

            // Cargar el driver de MySQL
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Conexión
            Connection dbconect = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/tienda_online", "root", "");

            Statement dbstatement = dbconect.createStatement();

            // 1. Calcular el total del carrito
            String sqlTotal =
                "SELECT pr.precio, c.cantidad " +
                "FROM carrito c " +
                "JOIN productos pr ON c.id_producto = pr.id " +
                "WHERE c.id_cliente=" + idCliente;

            ResultSet rsTotal = dbstatement.executeQuery(sqlTotal);

            double total = 0;
            while (rsTotal.next()) {
                total = total + (rsTotal.getDouble("precio") * rsTotal.getInt("cantidad"));
            }
            rsTotal.close();

            // 2. Crear el pedido
            Statement st2 = dbconect.createStatement();
            st2.executeUpdate(
                "INSERT INTO pedidos (id_cliente, fecha, total) " +
                "VALUES ('" + idCliente + "', CURDATE(), '" + total + "')");

            // Obtener el id del pedido recién creado
            ResultSet rsId = st2.executeQuery("SELECT LAST_INSERT_ID() AS ultimo");
            rsId.next();
            String idPedido = rsId.getString("ultimo");
            rsId.close();

            // 3. Pasar cada producto del carrito a detalle_pedidos
            String sqlCarrito =
                "SELECT c.id_producto, c.cantidad, pr.precio " +
                "FROM carrito c " +
                "JOIN productos pr ON c.id_producto = pr.id " +
                "WHERE c.id_cliente=" + idCliente;

            ResultSet rsCarrito = dbstatement.executeQuery(sqlCarrito);

            while (rsCarrito.next()) {
                String idProd   = rsCarrito.getString("id_producto");
                String cantidad = rsCarrito.getString("cantidad");
                String precio   = rsCarrito.getString("precio");

                st2.executeUpdate(
                    "INSERT INTO detalle_pedidos (id_pedido, id_producto, cantidad, precio_unit) " +
                    "VALUES ('" + idPedido + "','" + idProd + "','" + cantidad + "','" + precio + "')");

                // Descontar la cantidad comprada del stock del producto
                st2.executeUpdate(
                    "UPDATE productos SET stock = stock - " + cantidad + " WHERE id=" + idProd);
            }
            rsCarrito.close();

            // 4. Vaciar el carrito del cliente
            st2.executeUpdate("DELETE FROM carrito WHERE id_cliente=" + idCliente);

            // Cerrar
            st2.close();
            dbstatement.close();
            dbconect.close();
        %>

        <div class="mensaje-ok">
            ✅ ¡Compra realizada con éxito! <br>
            Pedido #<strong><%= idPedido %></strong> —
            Total: <strong>$<%= String.format("%.2f", total) %></strong>
        </div>

        <div>
            <a href="productos.jsp" class="btn">Seguir Comprando</a>
            &nbsp;
            <a href="historial.jsp" class="btn-secundario">Ver Mi Historial</a>
        </div>

    </div>

    <!-- FOOTER -->
    <div class="footer">
        <p>© 2026 ChromeTech - Programación de Software II</p>
    </div>

</body>
</html>
