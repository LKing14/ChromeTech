<%@page import="java.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Verificar sesión
    if (session.getAttribute("idCliente") == null) {
        response.sendRedirect("login.html");
        return;
    }

    // Capturar datos
    String idCarrito = request.getParameter("id");
    String cantidad  = request.getParameter("cantidad");

    // Cargar el driver de MySQL
    Class.forName("com.mysql.cj.jdbc.Driver");

    // Conexión
    Connection dbconect = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/tienda_online", "root", "");

    Statement dbstatement = dbconect.createStatement();

    // 1. Averiguar qué producto es esta fila del carrito (para revisar su stock)
    ResultSet rsProd = dbstatement.executeQuery(
        "SELECT id_producto FROM carrito WHERE id=" + idCarrito);
    rsProd.next();
    String idProducto = rsProd.getString("id_producto");
    rsProd.close();

    // 2. Consultar el stock disponible de ese producto
    ResultSet rsStock = dbstatement.executeQuery(
        "SELECT stock FROM productos WHERE id=" + idProducto);
    rsStock.next();
    int stockDisponible = rsStock.getInt("stock");
    rsStock.close();

 	// 3. Validar que la cantidad sea un número válido
    int cantidadPedida = 0;
    if (cantidad != null && cantidad.matches("[0-9]+")) {
        cantidadPedida = Integer.parseInt(cantidad);
    } else {
        // Cantidad inválida: no cambiar nada, volver al carrito
        dbstatement.close();
        dbconect.close();
        response.sendRedirect("carrito.jsp");
        return;
    }

    // 4. Actualizar solo si la cantidad es válida
    if (cantidadPedida > 0 && cantidadPedida <= stockDisponible) {
        dbstatement.executeUpdate(
            "UPDATE carrito SET cantidad=" + cantidadPedida + " WHERE id=" + idCarrito);
    }

    dbstatement.close();
    dbconect.close();

    // Volver al carrito
    response.sendRedirect("carrito.jsp");
%>