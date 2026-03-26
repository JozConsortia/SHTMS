<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>SHTMS - Vitals Recorded</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 2rem;
        }
        .container {
            max-width: 500px;
            background: white;
            border-radius: 20px;
            padding: 2rem;
            text-align: center;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
        }
        .success-icon { font-size: 4rem; margin-bottom: 1rem; }
        h2 { color: #e84393; margin-bottom: 1rem; }
        .alert {
            background: #fff3cd;
            border-left: 4px solid #e74c3c;
            padding: 1rem;
            margin: 1rem 0;
            text-align: left;
        }
        .btn {
            display: inline-block;
            background: #e84393;
            color: white;
            padding: 0.8rem 1.5rem;
            border-radius: 25px;
            text-decoration: none;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="success-icon">❤️</div>
        <h2>Vitals Recorded for ${patientName}</h2>
        <% if(request.getAttribute("emergencyAlert") != null && (Boolean)request.getAttribute("emergencyAlert")) { %>
        <div class="alert">
            <strong>🚨 EMERGENCY ALERT!</strong><br>
            ${alertMessage}<br>
            Medical team has been notified.
        </div>
        <% } else { %>
        <div class="alert" style="background:#d4edda; border-left-color:#27ae60;">
            <strong>✓ Vitals are within normal range.</strong>
        </div>
        <% } %>
        <a href="menu.jsp" class="btn">Back to Menu</a>
    </div>
</body>
</html>