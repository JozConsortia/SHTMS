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
    <title>SHTMS - Patient List</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 2rem;
        }
        .container {
            max-width: 1200px;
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
        .table-container { padding: 2rem; overflow-x: auto; }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        th, td {
            padding: 1rem;
            text-align: left;
            border-bottom: 1px solid #e0e0e0;
        }
        th {
            background: #f8f9fa;
            color: #2c3e50;
            font-weight: 600;
        }
        tr:hover { background: #f8f9fa; }
        .btn {
            display: inline-block;
            background: #3498db;
            color: white;
            padding: 0.5rem 1rem;
            border-radius: 20px;
            text-decoration: none;
            margin-top: 1rem;
        }
        .links { text-align: center; padding: 2rem; }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>👥 Registered Patients</h1>
            <p>Total Patients: <%= patients != null ? patients.size() : 0 %></p>
        </div>
        <div class="table-container">
            <% if(patients != null && !patients.isEmpty()) { %>
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Patient Number</th>
                        <th>Name</th>
                        <th>Surname</th>
                        <th>Gender</th>
                        <th>Age</th>
                        <th>Phone</th>
                        <th>Registration Date</th>
                    </tr>
                </thead>
                <tbody>
                    <% for(Patient p : patients) { %>
                    <tr>
                        <td><%= p.getId() %></td>
                        <td><%= p.getPatientNumber() %></td>
                        <td><%= p.getName() %></td>
                        <td><%= p.getSurname() %></td>
                        <td><%= p.getGender().equals("M") ? "Male" : "Female" %></td>
                        <td><%= p.getAge() %></td>
                        <td><%= p.getPhone() != null ? p.getPhone() : "-" %></td>
                        <td><%= p.getRegistrationDate() %></td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
            <% } else { %>
            <p style="text-align: center;">No patients registered yet.</p>
            <% } %>
            <div class="links">
                <a href="menu.jsp" class="btn">← Back to Menu</a>
                <a href="add_patient.jsp" class="btn" style="background: #27ae60;">➕ Add New Patient</a>
            </div>
        </div>
    </div>
</body>
</html>