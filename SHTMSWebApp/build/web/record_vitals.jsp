<%@page import="java.util.List"%>
<%@page import="za.ac.tut.ejb.bl.PatientFacadeLocal"%>
<%@page import="javax.naming.InitialContext"%>
<%@page import="za.ac.tut.entities.Patient"%>
<%
    InitialContext ctx = new InitialContext();
    PatientFacadeLocal pfl = (PatientFacadeLocal) ctx.lookup("java:global/SHTMSEJBModule/PatientFacade");
    List<Patient> patients = pfl.findAll();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>SHTMS - Record Patient Vitals</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 2rem;
        }
        .container {
            max-width: 700px;
            margin: 0 auto;
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            overflow: hidden;
        }
        .header {
            background: linear-gradient(135deg, #e84393, #c2185b);
            color: white;
            padding: 2rem;
            text-align: center;
        }
        .form-container { padding: 2rem; }
        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1rem;
        }
        .form-group { margin-bottom: 1rem; }
        label {
            display: block;
            font-weight: 600;
            color: #2c3e50;
            margin-bottom: 0.3rem;
            font-size: 0.9rem;
        }
        select, input {
            width: 100%;
            padding: 0.8rem;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
        }
        button {
            width: 100%;
            padding: 1rem;
            background: linear-gradient(135deg, #e84393, #c2185b);
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            margin-top: 1rem;
        }
        .vitals-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 1rem;
            margin-bottom: 1rem;
        }
        .links { text-align: center; margin-top: 1.5rem; }
        .links a { color: #e84393; text-decoration: none; }
        .warning { background: #fff3cd; padding: 1rem; border-radius: 10px; margin-top: 1rem; color: #856404; }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>?? Record Patient Vitals</h1>
            <p>Monitor and record vital signs</p>
        </div>
        <div class="form-container">
            <form action="RecordVitalsServlet.do" method="POST">
                <div class="form-group">
                    <label>Select Patient *</label>
                    <select name="patientId" required>
                        <option value="">Choose Patient</option>
                        <% for(Patient p : patients) { %>
                        <option value="<%= p.getId() %>"><%= p.getName() %> <%= p.getSurname() %></option>
                        <% } %>
                    </select>
                </div>
                <div class="vitals-grid">
                    <div class="form-group">
                        <label>Temperature (°C)</label>
                        <input type="number" name="temperature" step="0.1" placeholder="36.5">
                    </div>
                    <div class="form-group">
                        <label>Heart Rate (bpm)</label>
                        <input type="number" name="heartRate" placeholder="60-100">
                    </div>
                    <div class="form-group">
                        <label>BP Systolic</label>
                        <input type="number" name="bpSystolic" placeholder="120">
                    </div>
                    <div class="form-group">
                        <label>BP Diastolic</label>
                        <input type="number" name="bpDiastolic" placeholder="80">
                    </div>
                    <div class="form-group">
                        <label>Respiratory Rate</label>
                        <input type="number" name="respiratoryRate" placeholder="12-20">
                    </div>
                    <div class="form-group">
                        <label>Oxygen Saturation (%)</label>
                        <input type="number" name="oxygenSaturation" placeholder="95-100">
                    </div>
                </div>
                <button type="submit">Record Vitals</button>
            </form>
            <div class="warning">
                <strong>?? AI Emergency Alert System</strong><br>
                The system will automatically detect abnormal vitals and trigger emergency alerts.
            </div>
            <div class="links">
                <a href="menu.jsp">? Back to Menu</a>
            </div>
        </div>
    </div>
</body>
</html>