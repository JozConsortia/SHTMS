<%@page import="java.util.List"%>
<%@page import="za.ac.tut.ejb.bl.AdmissionFacadeLocal"%>
<%@page import="javax.naming.InitialContext"%>
<%@page import="za.ac.tut.entities.Admission"%>
<%
    InitialContext ctx = new InitialContext();
    AdmissionFacadeLocal afl = (AdmissionFacadeLocal) ctx.lookup("java:global/SHTMSEJBModule/AdmissionFacade");
    List<Admission> admissions = afl.findByStatus("ACTIVE");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>SHTMS - Discharge Patient</title>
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
            background: linear-gradient(135deg, #95a5a6, #7f8c8d);
            color: white;
            padding: 2rem;
            text-align: center;
        }
        .admission-list { padding: 2rem; }
        .admission-card {
            background: #f8f9fa;
            border-radius: 15px;
            padding: 1.5rem;
            margin-bottom: 1rem;
            border-left: 5px solid #95a5a6;
        }
        .btn-discharge {
            display: inline-block;
            background: #e74c3c;
            color: white;
            padding: 0.5rem 1.5rem;
            border-radius: 25px;
            text-decoration: none;
            margin-top: 1rem;
        }
        .links { text-align: center; padding: 2rem; }
        .links a { color: #95a5a6; text-decoration: none; }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>? Discharge Patient</h1>
            <p>Process patient discharge</p>
        </div>
        <div class="admission-list">
            <h3>Currently Admitted Patients</h3>
            <% if(admissions != null && !admissions.isEmpty()) { %>
                <% for(Admission a : admissions) { %>
                <div class="admission-card">
                    <h3>Patient: <%= a.getPatient().getName() %> <%= a.getPatient().getSurname() %></h3>
                    <p>? Admission Date: <%= a.getAdmissionDate() %></p>
                    <p>? Ward: <%= a.getWardNumber() %> | Bed: <%= a.getBedNumber() %></p>
                    <p>? Diagnosis: <%= a.getDiagnosis() != null ? a.getDiagnosis() : "Not specified" %></p>
                    <a href="DischargePatientServlet.do?admissionId=<%= a.getId() %>" class="btn-discharge">Process Discharge</a>
                </div>
                <% } %>
            <% } else { %>
                <p>No patients currently admitted.</p>
            <% } %>
            <div class="links">
                <a href="menu.jsp">? Back to Menu</a>
            </div>
        </div>
    </div>
</body>
</html>