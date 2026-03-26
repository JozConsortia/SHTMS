<%@page import="java.util.List"%>
<%@page import="za.ac.tut.entities.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    Patient patient = (Patient) request.getAttribute("patient");
    List<Appointment> appointments = (List<Appointment>) request.getAttribute("appointments");
    List<Prescription> prescriptions = (List<Prescription>) request.getAttribute("prescriptions");
    List<Admission> admissions = (List<Admission>) request.getAttribute("admissions");
    List<Vital> vitals = (List<Vital>) request.getAttribute("vitals");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>SHTMS - Health Report</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 2rem;
        }
        .container {
            max-width: 1000px;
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
        .report-section { padding: 2rem; border-bottom: 1px solid #e0e0e0; }
        .section-title {
            color: #3498db;
            margin-bottom: 1rem;
            padding-bottom: 0.5rem;
            border-bottom: 2px solid #3498db;
        }
        .info-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 1rem;
            background: #f8f9fa;
            padding: 1rem;
            border-radius: 10px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        th, td {
            padding: 0.8rem;
            text-align: left;
            border-bottom: 1px solid #e0e0e0;
        }
        th {
            background: #f8f9fa;
            color: #2c3e50;
        }
        .btn {
            display: inline-block;
            background: #3498db;
            color: white;
            padding: 0.5rem 1rem;
            border-radius: 20px;
            text-decoration: none;
            margin: 1rem;
        }
        .print-btn {
            background: #27ae60;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>📊 Patient Health Report</h1>
            <p>Generated on <%= new java.util.Date() %></p>
        </div>
        
        <div class="report-section">
            <h2 class="section-title">Patient Information</h2>
            <div class="info-grid">
                <p><strong>Name:</strong> <%= patient.getName() %> <%= patient.getSurname() %></p>
                <p><strong>Patient Number:</strong> <%= patient.getPatientNumber() %></p>
                <p><strong>Gender:</strong> <%= patient.getGender() %></p>
                <p><strong>Age:</strong> <%= patient.getAge() %> years</p>
                <p><strong>Phone:</strong> <%= patient.getPhone() %></p>
                <p><strong>Email:</strong> <%= patient.getEmail() %></p>
            </div>
        </div>
        
        <div class="report-section">
            <h2 class="section-title">📅 Appointment History</h2>
            <% if(appointments != null && !appointments.isEmpty()) { %>
            <table>
                <tr><th>Date</th><th>Doctor</th><th>Status</th><th>Reason</th></tr>
                <% for(Appointment a : appointments) { %>
                <tr>
                    <td><%= a.getAppointmentDate() %></td>
                    <td>Dr. <%= a.getDoctor().getName() %> <%= a.getDoctor().getSurname() %></td>
                    <td><%= a.getStatus() %></td>
                    <td><%= a.getReason() != null ? a.getReason() : "-" %></td>
                </tr>
                <% } %>
            </table>
            <% } else { %>
            <p>No appointments found.</p>
            <% } %>
        </div>
        
        <div class="report-section">
            <h2 class="section-title">💊 Prescriptions</h2>
            <% if(prescriptions != null && !prescriptions.isEmpty()) { %>
            <table>
                <tr><th>Date</th><th>Doctor</th><th>Medications</th><th>Notes</th></tr>
                <% for(Prescription p : prescriptions) { %>
                <tr>
                    <td><%= p.getPrescriptionDate() %></td>
                    <td>Dr. <%= p.getDoctor().getName() %> <%= p.getDoctor().getSurname() %></td>
                    <td>
                        <% for(Medication m : p.getMedications()) { %>
                            <%= m.getMedicationName() %> (<%= m.getDosage() %>)<br>
                        <% } %>
                    </td>
                    <td><%= p.getNotes() != null ? p.getNotes() : "-" %></td>
                </tr>
                <% } %>
            </table>
            <% } else { %>
            <p>No prescriptions found.</p>
            <% } %>
        </div>
        
        <div class="report-section">
            <h2 class="section-title">🏥 Admission History</h2>
            <% if(admissions != null && !admissions.isEmpty()) { %>
            <table>
                <tr><th>Admission Date</th><th>Discharge Date</th><th>Ward</th><th>Diagnosis</th></tr>
                <% for(Admission a : admissions) { %>
                <tr>
                    <td><%= a.getAdmissionDate() %></td>
                    <td><%= a.getDischargeDate() != null ? a.getDischargeDate() : "Currently Admitted" %></td>
                    <td><%= a.getWardNumber() %></td>
                    <td><%= a.getDiagnosis() != null ? a.getDiagnosis() : "-" %></td>
                </tr>
                <% } %>
            </table>
            <% } else { %>
            <p>No admission records found.</p>
            <% } %>
        </div>
        
        <div class="report-section">
            <h2 class="section-title">❤️ Vitals History</h2>
            <% if(vitals != null && !vitals.isEmpty()) { %>
            <table>
                <tr><th>Date</th><th>Temp</th><th>Heart Rate</th><th>BP</th><th>O2 Sat</th></tr>
                <% for(Vital v : vitals) { %>
                <tr>
                    <td><%= v.getRecordedDate() %></td>
                    <td><%= v.getTemperature() != null ? v.getTemperature() : "-" %>°C</td>
                    <td><%= v.getHeartRate() != null ? v.getHeartRate() : "-" %></td>
                    <td><%= v.getBloodPressureSystolic() != null ? v.getBloodPressureSystolic() : "-" %>/<%= v.getBloodPressureDiastolic() != null ? v.getBloodPressureDiastolic() : "-" %></td>
                    <td><%= v.getOxygenSaturation() != null ? v.getOxygenSaturation() : "-" %>%</td>
                </tr>
                <% } %>
            </table>
            <% } else { %>
            <p>No vitals records found.</p>
            <% } %>
        </div>
        
        <div style="text-align: center; padding: 2rem;">
            <a href="menu.jsp" class="btn">← Back to Menu</a>
            <a href="#" onclick="window.print();" class="btn print-btn">🖨️ Print Report</a>
        </div>
    </div>
</body>
</html>