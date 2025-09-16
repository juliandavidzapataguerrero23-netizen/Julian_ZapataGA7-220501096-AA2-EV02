<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // En producción NUNCA almacenes contraseñas en claro ni verifiques así.
    String message = null;
    boolean loggedIn = false;

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // Credenciales de ejemplo (ajusta para la evidencia)
        String demoEmail = "abc@abc.com";
        String demoPassword = "123456";

        if (email == null || email.trim().isEmpty() || password == null || password.trim().isEmpty()) {
            message = "Por favor ingresa email y contraseña.";
        } else if (email.equalsIgnoreCase(demoEmail) && password.equals(demoPassword)) {
            // éxito: crear sesión y redirigir
            session.setAttribute("userEmail", email);
            loggedIn = true;
            response.sendRedirect("ferryhome.jsp"); // página del siguiente módulo
            return; // importante para evitar que se siga renderizando el JSP
        } else {
            message = "Email o contraseña incorrectos.";
        }
    }
%>
<!doctype html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <title>Login - Sistema Ferrys</title>
    <meta name="viewport" content="width=device-width,initial-scale=1">
    <style>
        /* Reset muy ligero */
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: Arial, Helvetica, sans-serif; }

        /* centramos con flexbox */
        html, body {
            height: 100%;
            background: url("assets/1279405-3840x2160-desktop-4k-ferry-background-image.jpg") no-repeat center center fixed;
            background-size: cover;
            color: #eef2ff;
        }
        .wrap {
            min-height: 100%;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .card {
            width: 420px;
            max-width: calc(100% - 32px);
            background: rgba(255,255,255,0.06);
            padding: 28px;
            border-radius: 12px;
            box-shadow: 0 8px 30px rgba(2,6,23,0.6);
            backdrop-filter: blur(6px);
            border: 1px solid rgba(255,255,255,0.04);
        }

        h1 { font-size: 20px; margin-bottom: 12px; color: #fff; }
        p.lead { margin-bottom: 18px; color: #cbd5e1; font-size: 14px; }

        label { display:block; font-size: 13px; margin-bottom:6px; color:#e6eef8; }
        input[type="email"], input[type="password"] {
            width:100%;
            padding:10px 12px;
            border-radius:8px;
            border:1px solid rgba(255,255,255,0.08);
            background: rgba(255,255,255,0.02);
            color:#fff;
            margin-bottom: 14px;
            font-size: 14px;
        }

        .actions {
            display:flex;
            justify-content:space-between;
            align-items:center;
            gap:8px;
        }
        button {
            padding:10px 16px;
            border-radius:8px;
            border: none;
            cursor:pointer;
            background: linear-gradient(90deg,#0ea5a6,#06b6d4);
            color:#042029;
            font-weight:700;
            font-size:14px;
        }

        .msg {
            margin-bottom:12px;
            padding:8px 10px;
            border-radius:8px;
            background: rgba(255,255,255,0.04);
            color:#ffdcdc;
            font-size:13px;
        }

        .small {
            font-size:12px;
            color:#9fb0c8;
        }

        /* Responsive */
        @media (max-width:480px){
            .card { padding:20px; width: 92%; }
            h1 { font-size:18px; }
        }
    </style>
</head>
<body>
<div class="wrap">
    <div class="card" role="main" aria-labelledby="login-title">
        <h1 id="login-title">Iniciar sesión - Sistema Ferrys</h1>
        <p class="lead">Introduce tu correo y contraseña para continuar.</p>

        <% if (message != null) { %>
        <div class="msg"><%= message %></div>
        <% } %>

        <form method="post" action="login.jsp" autocomplete="off" novalidate>
            <div>
                <label for="email">Correo electrónico</label>
                <input id="email" name="email" type="email" required placeholder="tucorreo@dominio.com"
                       value="<%= request.getParameter("email") != null ? request.getParameter("email") : "" %>">
            </div>

            <div>
                <label for="password">Contraseña</label>
                <input id="password" name="password" type="password" required placeholder="Contraseña">
            </div>

            <div style="margin-top:8px; display: flex; align-items: center; justify-content: center" class="actions">
                <button style="flex: 1" type="submit">Entrar</button>
            </div>
        </form>

    </div>
</div>
</body>
</html>