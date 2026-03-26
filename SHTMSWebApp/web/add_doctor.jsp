<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>SHTMS - Add New Doctor</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 2rem;
        }
        .container {
            max-width: 600px;
            margin: 0 auto;
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            overflow: hidden;
        }
        .header {
            background: linear-gradient(135deg, #27ae60, #229954);
            color: white;
            padding: 2rem;
            text-align: center;
        }
        .header h1 { font-size: 1.8rem; margin-bottom: 0.5rem; }
        .form-container { padding: 2rem; }
        .form-group { margin-bottom: 1.5rem; }
        label {
            display: block;
            font-weight: 600;
            color: #2c3e50;
            margin-bottom: 0.5rem;
        }
        input, select, textarea {
            width: 100%;
            padding: 0.8rem;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            font-size: 1rem;
            transition: border-color 0.3s;
        }
        input:focus, select:focus {
            outline: none;
            border-color: #27ae60;
        }
        button {
            width: 100%;
            padding: 1rem;
            background: linear-gradient(135deg, #27ae60, #229954);
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: transform 0.3s;
        }
        button:hover { transform: translateY(-2px); }
        .links { text-align: center; margin-top: 1.5rem; }
        .links a { color: #27ae60; text-decoration: none; }
        .links a:hover { text-decoration: underline; }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>👨‍⚕️ Add New Doctor</h1>
            <p>Register a new healthcare professional</p>
        </div>
        <div class="form-container">
            <form action="AddDoctorServlet.do" method="POST">
                <div class="form-group">
                    <label>Name *</label>
                    <input type="text" name="name" required placeholder="Doctor's first name">
                </div>
                <div class="form-group">
                    <label>Surname *</label>
                    <input type="text" name="surname" required placeholder="Doctor's surname">
                </div>
                <div class="form-group">
                    <label>Specialization *</label>
                    <select name="specialization" required>
                        <option value="">Select Specialization</option>
                        <option value="Cardiology">Cardiology</option>
                        <option value="Pediatrics">Pediatrics</option>
                        <option value="Neurology">Neurology</option>
                        <option value="Orthopedics">Orthopedics</option>
                        <option value="Dermatology">Dermatology</option>
                        <option value="Gynecology">Gynecology</option>
                        <option value="General Practice">General Practice</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Email</label>
                    <input type="email" name="email" placeholder="doctor@hospital.com">
                </div>
                <div class="form-group">
                    <label>Phone Number</label>
                    <input type="tel" name="phone" placeholder="+27 12 345 6789">
                </div>
                <div class="form-group">
                    <label>Consultation Fee (R)</label>
                    <input type="number" name="consultationFee" step="0.01" placeholder="0.00">
                </div>
                <button type="submit">Add Doctor</button>
            </form>
            <div class="links">
                <a href="menu.jsp">← Back to Menu</a>
            </div>
        </div>
    </div>
</body>
</html>