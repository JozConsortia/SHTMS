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
    <title>SHTMS - Admit Patient</title>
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
            background: linear-gradient(135deg, #e74c3c, #c0392b);
            color: white;
            padding: 2rem;
            text-align: center;
        }
        .form-container { padding: 2rem; }
        .form-group { margin-bottom: 1.5rem; }
        label {
            display: block;
            font-weight: 600;
            color: #2c3e50;
            margin-bottom: 0.5rem;
        }
        select, input, textarea {
            width: 100%;
            padding: 0.8rem;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
        }
        button {
            width: 100%;
            padding: 1rem;
            background: linear-gradient(135deg, #e74c3c, #c0392b);
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
        }
        .links { text-align: center; margin-top: 1.5rem; }
        .links a { color: #e74c3c; text-decoration: none; }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>? Admit Patient</h1>
            <p>Process hospital admission</p>
        </div>
        <div class="form-container">
            <form action="AdmitPatientServlet.do" method="POST">
                <div class="form-group">
                    <label>Select Patient *</label>
                    <select name="patientId" required>
                        <option value="">Choose Patient</option>
                        <% for(Patient p : patients) { %>
                        <option value="<%= p.getId() %>"><%= p.getName() %> <%= p.getSurname() %> (ID: <%= p.getPatientNumber() %>)</option>
                        <% } %>
                    </select>
                </div>
                <div class="form-group">
                    <label>Ward Number</label>
                    <input type="text" name="wardNumber" placeholder="e.g., Ward A, Ward B">
                </div>
                <div class="form-group">
                    <label>Bed Number</label>
                    <input type="text" name="bedNumber" placeholder="Bed number">
                </div>
                <div class="form-group">
                    <label>Diagnosis</label>
                    <textarea name="diagnosis" rows="3" placeholder="Initial diagnosis"></textarea>
                </div>
                <button type="submit">Admit Patient</button>
            </form>
            <div class="links">
                <a href="menu.jsp">? Back to Menu</a>
            </div>
        </div>
    </div>
</body>
</html>