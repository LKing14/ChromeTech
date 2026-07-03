<%@page import="java.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Verificar sesión
    if (session.getAttribute("idCliente") == null) {
        response.sendRedirect("login.html");
        return;
    }

    // Capturar datos
    String idCliente  = (String) session.getAttribute("idCliente");
    String idProducto = request.getParameter("id_producto");
    String cantidad   = request.getParameter("cantidad");

    // Cargar el driver de MySQL
    Class.forName("com.mysql.cj.jdbc.Driver");

    // Conexión
    Connection dbconect = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/tienda_online", "root", "");

    Statement dbstatement = dbconect.createStatement();

    // 1. Consultar el stock disponible del producto
    ResultSet rsStock = dbstatement.executeQuery(
        "SELECT stock FROM productos WHERE id=" + idProducto);
    rsStock.next();
    int stockDisponible = rsStock.getInt("stock");
    rsStock.close();

 	// 2. Validar que la cantidad sea un número válido
    int cantidadPedida = 0;
    if (cantidad != null && cantidad.matches("[0-9]+")) {
        cantidadPedida = Integer.parseInt(cantidad);
    } else {
        // Cantidad inválida: volver al producto con aviso
        dbstatement.close();
        dbconect.close();
        response.sendRedirect("comprar.jsp?id=" + idProducto + "&error=cantidad");
        return;
    }

    // 3. Validar: solo agregar si hay stock suficiente
    if (cantidadPedida <= stockDisponible && cantidadPedida > 0) {
        // Hay stock: insertar en el carrito
        String sql = "INSERT INTO carrito (id_cliente, id_producto, cantidad) " +
                     "VALUES ('" + idCliente + "','" + idProducto + "','" + cantidad + "')";
        dbstatement.executeUpdate(sql);

        dbstatement.close();
        dbconect.close();

        // Redirigir al carrito
        response.sendRedirect("carrito.jsp");
    } else {
        // No hay stock: redirigir de vuelta al producto con un aviso
        dbstatement.close();
        dbconect.close();

        response.sendRedirect("comprar.jsp?id=" + idProducto + "&error=stock");
    }
%>