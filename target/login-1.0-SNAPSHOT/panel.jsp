<%-- 
    Document   : panel
    Created on : 1/10/2025, 1:11:56 a. m.
    Author     : NICOLAS TAMAYO
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Panel</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <style>
            body {
                background-color: #f8f9fa;
                font-family: Arial, sans-serif;
                display: flex;
                justify-content: center;
                align-items: center;
                min-height: 100vh;
                margin: 0;
            }

            .panel-box {
                background: #fff;
                padding: 40px;
                border-radius: 15px;
                box-shadow: 0px 6px 20px rgba(0, 0, 0, 0.1);
                max-width: 500px;
                text-align: center;
                width: 100%;
            }

            .panel-box h1 {
                color: #198754;
                font-weight: bold;
                margin-bottom: 20px;
            }

            .btn-custom {
                border-radius: 50px;
                padding: 10px 20px;
            }
        </style>
    </head>
    <body>
        <%
        if (session.getAttribute("correo") == null) {
            response.sendRedirect("index.html");
            return;
        }
        %>
        <div class="panel-box">
            <h1>Has sido autenticado</h1>
            <p class="lead">Bienvenido, tu correo es:</p>
            <p><strong><%= session.getAttribute("correo") %></strong></p>
        </div>
    </body>
</html>
