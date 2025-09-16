<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Verificar si hay sesión activa
    String userEmail = (String) session.getAttribute("userEmail");
    if (userEmail == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Mensaje de confirmación (si viene del POST)
    String message = null;
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String ferry = request.getParameter("ferry");
        String recorrido = request.getParameter("recorrido");
        String fecha = request.getParameter("fecha");
        String hora = request.getParameter("hora");

        if (ferry != null && recorrido != null && fecha != null && hora != null) {
            message = "✔ Asignación registrada: " + ferry + " - " + recorrido +
                    " el " + fecha + " a las " + hora;
        } else {
            message = "⚠ Debes completar todos los campos.";
        }
    }
%>
<!doctype html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Asignación de Ferry</title>
    <meta name="viewport" content="width=device-width,initial-scale=1">
    <style>
        * { margin:0; padding:0; box-sizing:border-box; font-family: Arial, Helvetica, sans-serif; }
        html, body {
            height:100%;
            background: url("assets/698336.jpg") no-repeat center center fixed;
            background-size: cover;
            color:#fff; }
        .wrap { display:flex; align-items:center; justify-content:center; height:100%; padding:16px; }
        .card {
            width:100%; max-width:700px;
            background: rgba(255,255,255,0.2);
            padding:32px; border-radius:16px;
            box-shadow:0 8px 32px rgba(0,0,0,0.5);
            backdrop-filter: blur(10px);
            -webkit-backdrop-filter: blur(10px);
        }
        h1 { font-size:28px; margin-bottom:20px; color:#078FCA; text-align:center;}
        form { display:grid; gap:16px; }
        label { display:block; font-size:14px; margin-bottom:6px; }
        select, input {
            width:100%; padding:10px 12px; border-radius:8px;
            border:1px solid rgba(255,255,255,0.2);
            background: rgba(255,255,255,0.1); color:#fff; font-size:14px;
        }
        select{
            color: black;
        }
        .actions { display:flex; justify-content:space-between; align-items:center; margin-top:20px; }
        button {
            padding:10px 16px; border:none; border-radius:8px; cursor:pointer;
            font-weight:bold; background: linear-gradient(90deg,#06b6d4,#0ea5a6);
            color:#042029;
        }
        .msg {
            margin-bottom:16px; padding:10px; border-radius:8px;
            background: rgba(255,255,255,0.1);
            font-size:14px; text-align:center;
        }
        .footer { margin-top:20px; text-align:right; }
        .logout { background: linear-gradient(90deg,#ef4444,#dc2626); color:#fff; }
    </style>
</head>
<body>
<div class="wrap">
    <div class="card">
        <h1>Asignación de Ferry</h1>

        <% if (message != null) { %>
        <div class="msg"><%= message %></div>
        <% } %>

        <form method="post" action="ferryCard.jsp">
            <div>
                <label for="ferry">Selecciona el Ferry</label>
                <select id="ferry" name="ferry" required>
                    <option value="">-- Elige un ferry --</option>
                    <option value="Ferry SENA Express">Ferry Express</option>
                    <option value="Ferry Caribe Azul">Ferry Caribe Azul</option>
                    <option value="Ferry Mar de Plata">Ferry Mar de Plata</option>
                </select>
            </div>

            <div>
                <label for="recorrido">Recorrido</label>
                <select id="recorrido" name="recorrido" required>
                    <option value="">-- Elige un recorrido --</option>
                    <option value="Cartagena → Isla Barú">Cartagena → Isla Barú</option>
                    <option value="Santa Marta → San Andrés">Santa Marta → San Andrés</option>
                    <option value="Barranquilla → Isla Fuerte">Barranquilla → Isla Fuerte</option>
                </select>
            </div>

            <div>
                <label for="fecha">Fecha</label>
                <input type="date" id="fecha" name="fecha" required>
            </div>

            <div>
                <label for="hora">Hora</label>
                <input type="time" id="hora" name="hora" required>
            </div>

            <div class="actions" style="display: flex; justify-content: center; align-items: center">
                <button style="flex: 1" type="submit">Guardar asignación</button>
            </div>
        </form>

        <div class="footer">
            <form method="post" action="logout.jsp">
                <button type="submit" class="logout">Cerrar sesión</button>
            </form>
        </div>
    </div>
</div>
</body>
</html>
