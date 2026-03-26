<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SHTMS - Main Menu</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
        }
        .container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 2rem;
        }
        .header {
            background: white;
            border-radius: 20px;
            padding: 2rem;
            margin-bottom: 2rem;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }
        .header h1 {
            font-size: 2.5rem;
            background: linear-gradient(135deg, #667eea, #764ba2);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 0.5rem;
        }
        .header p {
            color: #7f8c8d;
        }
        .menu-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }
        .menu-card {
            background: white;
            border-radius: 15px;
            padding: 1.5rem;
            text-decoration: none;
            color: #2c3e50;
            transition: transform 0.3s, box-shadow 0.3s;
            display: block;
            box-shadow: 0 5px 15px rgba(0,0,0,0.08);
        }
        .menu-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 30px rgba(0,0,0,0.15);
        }
        .menu-icon {
            font-size: 2.5rem;
            margin-bottom: 1rem;
        }
        .menu-card h3 {
            font-size: 1.2rem;
            margin-bottom: 0.5rem;
            color: #3498db;
        }
        .menu-card p {
            color: #7f8c8d;
            font-size: 0.9rem;
        }
        .section-title {
            background: rgba(255,255,255,0.9);
            border-radius: 10px;
            padding: 0.8rem 1.5rem;
            margin: 1.5rem 0 1rem;
            display: inline-block;
            font-weight: bold;
            color: #2c3e50;
        }
        .back-link {
            text-align: center;
            margin-top: 2rem;
        }
        .back-link a {
            color: white;
            text-decoration: none;
            background: rgba(255,255,255,0.2);
            padding: 0.8rem 2rem;
            border-radius: 30px;
            transition: background 0.3s;
        }
        .back-link a:hover {
            background: rgba(255,255,255,0.3);
        }
        @media (max-width: 768px) {
            .container { padding: 1rem; }
            .menu-grid { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🏥 Smart Hospital & Telemedicine Management System</h1>
            <p>Select a service to get started</p>
        </div>

        <h2 class="section-title">👥 Patient Management</h2>
        <div class="menu-grid">
            <a href="add_patient.jsp" class="menu-card">
                <div class="menu-icon">📝</div>
                <h3>Register New Patient</h3>
                <p>Add a new patient to the system with complete medical records</p>
            </a>
            <a href="GetPatientsServlet" class="menu-card">
                <div class="menu-icon">👥</div>
                <h3>View All Patients</h3>
                <p>Display list of all registered patients</p>
            </a>
        </div>

        <h2 class="section-title">👨‍⚕️ Doctor Management</h2>
        <div class="menu-grid">
            <a href="add_doctor.jsp" class="menu-card">
                <div class="menu-icon">👨‍⚕️</div>
                <h3>Add New Doctor</h3>
                <p>Register a new doctor with specialization details</p>
            </a>
            <a href="GetDoctorsServlet" class="menu-card">
                <div class="menu-icon">👨‍⚕️👩‍⚕️</div>
                <h3>View All Doctors</h3>
                <p>Display list of all doctors in the system</p>
            </a>
        </div>

        <h2 class="section-title">📅 Appointments</h2>
        <div class="menu-grid">
            <a href="book_appointment.jsp" class="menu-card">
                <div class="menu-icon">📅</div>
                <h3>Book Appointment</h3>
                <p>Schedule a new appointment with a doctor</p>
            </a>
            <a href="GetAppointmentsServlet" class="menu-card">
                <div class="menu-icon">📋</div>
                <h3>View Appointments</h3>
                <p>Display all scheduled appointments</p>
            </a>
            <a href="conduct_consultation.jsp" class="menu-card">
                <div class="menu-icon">💬</div>
                <h3>Conduct Consultation</h3>
                <p>Start a telemedicine consultation session</p>
            </a>
        </div>

        <h2 class="section-title">🏥 Hospital Management</h2>
        <div class="menu-grid">
            <a href="admit_patient.jsp" class="menu-card">
                <div class="menu-icon">🏥</div>
                <h3>Admit Patient</h3>
                <p>Admit a patient to the hospital</p>
            </a>
            <a href="discharge_patient.jsp" class="menu-card">
                <div class="menu-icon">🚪</div>
                <h3>Discharge Patient</h3>
                <p>Process patient discharge</p>
            </a>
        </div>

        <h2 class="section-title">❤️ Patient Monitoring</h2>
        <div class="menu-grid">
            <a href="record_vitals.jsp" class="menu-card">
                <div class="menu-icon">❤️</div>
                <h3>Record Patient Vitals</h3>
                <p>Record and monitor patient vital signs</p>
            </a>
        </div>

        <h2 class="section-title">📊 Reports & Billing</h2>
        <div class="menu-grid">
            <a href="GenerateReportServlet" class="menu-card">
                <div class="menu-icon">📊</div>
                <h3>Generate Health Report</h3>
                <p>Create comprehensive health reports</p>
            </a>
            <a href="ProcessBillingServlet" class="menu-card">
                <div class="menu-icon">💰</div>
                <h3>Process Billing</h3>
                <p>Generate invoices and process payments</p>
            </a>
        </div>

        <div class="back-link">
            <a href="index.html">← Back to Welcome Page</a>
        </div>
    </div>
</body>
</html>