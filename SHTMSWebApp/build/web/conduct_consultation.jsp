<%@page import="java.util.List"%>
<%@page import="za.ac.tut.ejb.bl.AppointmentFacadeLocal"%>
<%@page import="javax.naming.InitialContext"%>
<%@page import="za.ac.tut.entities.Appointment"%>
<%
    InitialContext ctx = new InitialContext();
    AppointmentFacadeLocal afl = (AppointmentFacadeLocal) ctx.lookup("java:global/SHTMSEJBModule/AppointmentFacade");
    List<Appointment> appointments = afl.findByStatus("SCHEDULED");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>SHTMS - Conduct Consultation</title>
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
            background: linear-gradient(135deg, #1abc9c, #16a085);
            color: white;
            padding: 2rem;
            text-align: center;
        }
        .consultation-list { padding: 2rem; }
        .appointment-card {
            background: #f8f9fa;
            border-radius: 15px;
            padding: 1.5rem;
            margin-bottom: 1rem;
            border-left: 5px solid #1abc9c;
        }
        .appointment-card h3 { color: #2c3e50; margin-bottom: 0.5rem; }
        .appointment-card p { color: #7f8c8d; margin: 0.3rem 0; }
        .btn-start {
            display: inline-block;
            background: #1abc9c;
            color: white;
            padding: 0.5rem 1.5rem;
            border-radius: 25px;
            text-decoration: none;
            margin-top: 1rem;
        }
        .links { text-align: center; padding: 2rem; }
        .links a { color: #1abc9c; text-decoration: none; }
        .no-appointments { text-align: center; padding: 2rem; color: #7f8c8d; }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>? Conduct Telemedicine Consultation</h1>
            <p>Start a virtual consultation with a patient</p>
        </div>
        <div class="consultation-list">
            <h3>Scheduled Appointments</h3>
            <% if(appointments != null && !appointments.isEmpty()) { %>
                <% for(Appointment a : appointments) { %>
                <div class="appointment-card">
                    <h3>Patient: <%= a.getPatient().getName() %> <%= a.getPatient().getSurname() %></h3>
                    <p>???? Doctor: Dr. <%= a.getDoctor().getName() %> <%= a.getDoctor().getSurname() %></p>
                    <p>? Date: <%= a.getAppointmentDate() %></p>
                    <p>? Reason: <%= a.getReason() != null ? a.getReason() : "Not specified" %></p>
                    <a href="#" class="btn-start">? Start Video Consultation</a>
                </div>
                <% } %>
            <% } else { %>
                <div class="no-appointments">
                    <p>No scheduled appointments found.</p>
                </div>
            <% } %>
            <div class="links">
                <a href="menu.jsp">? Back to Menu</a>
            </div>
        </div>
    </div>
</body>
</html>