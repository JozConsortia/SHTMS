<%@page import="java.util.List"%>
<%@page import="za.ac.tut.ejb.bl.PatientFacadeLocal"%>
<%@page import="za.ac.tut.ejb.bl.DoctorFacadeLocal"%>
<%@page import="javax.naming.InitialContext"%>
<%@page import="za.ac.tut.entities.Patient"%>
<%@page import="za.ac.tut.entities.Doctor"%>
<%
    InitialContext ctx = new InitialContext();
    PatientFacadeLocal pfl = (PatientFacadeLocal) ctx.lookup("java:global/SHTMSEJBModule/PatientFacade");
    DoctorFacadeLocal dfl = (DoctorFacadeLocal) ctx.lookup("java:global/SHTMSEJBModule/DoctorFacade");
    List<Patient> patients = pfl.findAll();
    List<Doctor> doctors = dfl.findAll();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>SHTMS - Book Appointment</title>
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
            background: linear-gradient(135deg, #f39c12, #e67e22);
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
            font-size: 1rem;
        }
        button {
            width: 100%;
            padding: 1rem;
            background: linear-gradient(135deg, #f39c12, #e67e22);
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
        }
        .links { text-align: center; margin-top: 1.5rem; }
        .links a { color: #f39c12; text-decoration: none; }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>? Book Appointment</h1>
            <p>Schedule a consultation with a doctor</p>
        </div>
        <div class="form-container">
            <form action="BookAppointmentServlet.do" method="POST">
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
                    <label>Select Doctor *</label>
                    <select name="doctorId" required>
                        <option value="">Choose Doctor</option>
                        <% for(Doctor d : doctors) { %>
                        <option value="<%= d.getId() %>">Dr. <%= d.getName() %> <%= d.getSurname() %> - <%= d.getSpecialization() %></option>
                        <% } %>
                    </select>
                </div>
                <div class="form-group">
                    <label>Appointment Date & Time *</label>
                    <input type="datetime-local" name="appointmentDate" required>
                </div>
                <div class="form-group">
                    <label>Reason for Visit</label>
                    <textarea name="reason" rows="3" placeholder="Briefly describe symptoms or reason"></textarea>
                </div>
                <button type="submit">Book Appointment</button>
            </form>
            <div class="links">
                <a href="menu.jsp">? Back to Menu</a>
            </div>
        </div>
    </div>
</body>
</html>