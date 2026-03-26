<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>SHTMS - Patient Registration Successful</title>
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
        .success-icon {
            font-size: 4rem;
            background: #27ae60;
            color: white;
            width: 80px;
            height: 80px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 1rem;
        }
        h2 { color: #27ae60; margin-bottom: 1rem; }
        .patient-details {
            background: #f8f9fa;
            padding: 1rem;
            border-radius: 10px;
            margin: 1rem 0;
            text-align: left;
        }
        .patient-details p { margin: 0.5rem 0; }
        .btn {
            display: inline-block;
            background: #3498db;
            color: white;
            padding: 0.8rem 1.5rem;
            border-radius: 25px;
            text-decoration: none;
            margin: 0.5rem;
        }
        .btn-secondary {
            background: #95a5a6;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="success-icon">✓</div>
        <h2>Patient Registered Successfully!</h2>
        <div class="patient-details">
            <p><strong>Patient Number:</strong> ${patientNumber}</p>
            <p><strong>Name:</strong> ${name} ${surname}</p>
            <p><strong>Registration Date:</strong> <%= new java.util.Date() %></p>
        </div>
        <a href="menu.jsp" class="btn">Back to Menu</a>
        <a href="add_patient.jsp" class="btn btn-secondary">Register Another Patient</a>
    </div>
</body>
</html>