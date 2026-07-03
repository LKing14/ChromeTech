<%@page import="java.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>ChromeTech</title>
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

    <!-- CONTENIDO PRINCIPAL -->
    <div class="contenedor">

        <h1>Bienvenido a ChromeTech</h1>

        <h3>Noticias de Hardware</h3>

        <!-- SECCIÓN DE NOTICIAS -->
        <div class="grid-noticias">

            <!-- NOTICIA 1 - con imagen -->
            <div class="tarjeta-noticia">
                <img src="https://images.unsplash.com/photo-1591488320449-011701bb6704?w=500"
                     alt="Tarjeta gráfica" class="img-noticia">
                <br>
                <h4>NVIDIA lanza DLSS 4.5 en el CES 2026</h4>
                <p>
                    NVIDIA presentó DLSS 4.5 con generación de cuadros múltiple 6X,
                    mejorando la estabilidad de imagen y reduciendo los artefactos visuales
                    en las tarjetas GeForce RTX Serie 50.
                </p>
                <a href="https://www.tomshardware.com/pc-components/cpus/ces-2026-day-zero-nvidia-debuts-dlss-4-5-ryzen-7-9850x3d-aims-for-desktop-gaming-glory-intel-panther-lake-arrives"
                   class="btn" target="_blank">more...</a>
            </div>

            <!-- NOTICIA 2 - con imagen -->
            <div class="tarjeta-noticia">
                <img src="https://images.unsplash.com/photo-1555617981-dac3880eac6e?w=500"
                     alt="Procesador" class="img-noticia">
                <br>
                <h4>AMD anuncia el Ryzen 7 9850X3D</h4>
                <p>
                    AMD reveló en el CES 2026 su nuevo procesador gamer Ryzen 7 9850X3D,
                    con frecuencia de 5.6 GHz y tecnología 3D V-Cache, prometiendo hasta un
                    27% más de rendimiento en juegos frente a su rival de Intel.
                </p>
                <a href="https://www.techradar.com/computing/cpu/the-amd-ryzen-7-9850x3d-is-only-one-of-the-chips-team-red-announced-at-ces-2026-and-the-others-might-have-intel-sweating"
                   class="btn" target="_blank">more...</a>
            </div>

            <!-- NOTICIA 3 - con video -->
            <div class="tarjeta-noticia">
                <iframe src="https://www.youtube.com/embed/1b_PmTC9_Z8"
                        title="Intel Core Ultra Series 3"
                        frameborder="0" allowfullscreen class="img-noticia"></iframe>
                <br>
                <h4>Intel presenta Core Ultra Serie 3 (Panther Lake)</h4>
                <p>
                    Intel debutó su nueva generación de procesadores Core Ultra Serie 3,
                    los primeros construidos en el proceso 18A, con hasta 60% más rendimiento
                    multinúcleo y una NPU dedicada a tareas de inteligencia artificial.
                </p>
                <a href="https://www.youtube.com/watch?v=1b_PmTC9_Z8"
                   class="btn" target="_blank">more...</a>
            </div>

        </div>

    </div>

    <!-- FOOTER -->
    <div class="footer">
        <p>© 2026 ChromeTech - Programación de Software II</p>
    </div>

</body>
</html>