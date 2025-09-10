<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.myconstruccion.model.User" %>
<%
  User u = (User) session.getAttribute("user");
  if (u == null) {
    response.sendRedirect("login.jsp?error=Debe iniciar sesión");
    return;
  }
%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Home - My Construcción</title>
  <style>
    body{font-family: Arial, Helvetica, sans-serif; margin:40px;}
    .card{max-width:600px; padding:24px; border:1px solid #ddd; border-radius:12px;}
  </style>
</head>
<body>
  <div class="card">
    <h2>Hola, <%= u.getName() %> 👋</h2>
    <p>Has iniciado sesión correctamente.</p>
    <p><a href="logout">Cerrar sesión</a></p>
  </div>
</body>
</html>
