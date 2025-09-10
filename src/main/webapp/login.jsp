<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Login - My Construcción</title>
  <style>
    body{font-family: Arial, Helvetica, sans-serif; margin:40px;}
    .card{max-width:480px; padding:24px; border:1px solid #ddd; border-radius:12px;}
    input{padding:8px; width:100%; margin:6px 0;}
    button{padding:10px 16px;}
    .error{color:#b00020;}
  </style>
</head>
<body>
  <div class="card">
    <h2>Iniciar sesión</h2>
    <c:if test="${not empty param.error}">
      <p class="error">${param.error}</p>
    </c:if>
    <form method="post" action="login">
      <label for="email">Email</label>
      <input type="email" id="email" name="email" required placeholder="admin@myc.cl">
      <label for="password">Contraseña</label>
      <input type="password" id="password" name="password" required placeholder="123456">
      <button type="submit">Entrar</button>
    </form>
    <p><a href="index.jsp">Volver</a></p>
  </div>
</body>
</html>
