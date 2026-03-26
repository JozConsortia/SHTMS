package za.ac.tut.web;

import jakarta.ejb.EJB;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import za.ac.tut.ejb.bl.AdmissionFacadeLocal;
import za.ac.tut.ejb.bl.AppointmentFacadeLocal;
import za.ac.tut.ejb.bl.PatientFacadeLocal;
import za.ac.tut.ejb.bl.PrescriptionFacadeLocal;
import za.ac.tut.ejb.bl.VitalFacadeLocal;
import za.ac.tut.entities.Admission;
import za.ac.tut.entities.Appointment;
import za.ac.tut.entities.Patient;
import za.ac.tut.entities.Prescription;
import za.ac.tut.entities.Vital;

public class GenerateReportServlet extends HttpServlet {
    
    @EJB
    private PatientFacadeLocal pfl;
    
    @EJB
    private AppointmentFacadeLocal afl;
    
    @EJB
    private PrescriptionFacadeLocal prfl;
    
    @EJB
    private AdmissionFacadeLocal adfl;
    
    @EJB
    private VitalFacadeLocal vfl;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String patientIdParam = request.getParameter("patientId");
        
        if (patientIdParam != null && !patientIdParam.isEmpty()) {
            try {
                Long patientId = Long.parseLong(patientIdParam);
                Patient patient = pfl.find(patientId);
                
                if (patient != null) {
                    List<Appointment> appointments = afl.findByPatient(patientId);
                    List<Prescription> prescriptions = prfl.findByPatient(patientId);
                    List<Admission> admissions = adfl.findByPatient(patientId);
                    List<Vital> vitals = vfl.findByPatient(patientId);
                    
                    request.setAttribute("patient", patient);
                    request.setAttribute("appointments", appointments);
                    request.setAttribute("prescriptions", prescriptions);
                    request.setAttribute("admissions", admissions);
                    request.setAttribute("vitals", vitals);
                    
                    RequestDispatcher disp = request.getRequestDispatcher("health_report.jsp");
                    disp.forward(request, response);
                    return;
                }
            } catch (NumberFormatException e) {
                // Invalid ID, show all patients
            }
        }
        
        List<Patient> patients = pfl.findAll();
        request.setAttribute("patients", patients);
        RequestDispatcher disp = request.getRequestDispatcher("select_patient_report.jsp");
        disp.forward(request, response);
    }
}