<%@page import="java.util.List"%>
<%@page import="za.ac.tut.entities.Patient"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    List<Patient> patients = (List<Patient>) request.getAttribute("patients");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>SHTMS - Select Patient for Report</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 2rem;
        }
        .container {
            max-width: 800px;
            margin: 0 auto;
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            overflow: hidden;
        }
        .header {
            background: linear-gradient(135deg, #3498db, #2980b9);
            color: white;
            padding: 2rem;
            text-align: center;
        }
        .patient-list { padding: 2rem; }
        .patient-card {
            background: #f8f9fa;
            border-radius: 15px;
            padding: 1rem;
            margin-bottom: 1rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .patient-info h3 { color: #2c3e50; }
        .patient-info p { color: #7f8c8d; }
        .btn-select {
            background: #3498db;
            color: white;
            padding: 0.5rem 1.5rem;
            border-radius: 25px;
            text-decoration: none;
        }
        .links { text-align: center; padding: 2rem; }
        .links a { color: #3498db; text-decoration: none; }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>📊 Generate Health Report</h1>
            <p>Select a patient to generate report</p>
        </div>
        <div class="patient-list">
            <% if(patients != null && !patients.isEmpty()) { %>
                <% for(Patient p : patients) { %>
                <div class="patient-card">
                    <div class="patient-info">
                        <h3><%= p.getName() %> <%= p.getSurname() %></h3>
                        <p>Patient ID: <%= p.getPatientNumber() %> | Age: <%= p.getAge() %> | Gender: <%= p.getGender() %></p>
                    </div>
                    <a href="GenerateReportServlet?patientId=<%= p.getId() %>" class="btn-select">Generate Report →</a>
                </div>
                <% } %>
            <% } else { %>
                <p>No patients found in the system.</p>
            <% } %>
            <div class="links">
                <a href="menu.jsp">← Back to Menu</a>
            </div>
        </div>
    </div>
</body>
</html>