<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Cerrando sesión - ChromeTech</title>
</head>
<body>
	<%
    	// Cerrar la sesión del usuario
    	session.invalidate();

    	// Redirigir al inicio
   		response.sendRedirect("index.jsp");
	%>
</body>
</html>