package za.ac.tut.web;

import jakarta.ejb.EJB;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import za.ac.tut.ejb.bl.PatientFacadeLocal;
import za.ac.tut.ejb.bl.VitalFacadeLocal;
import za.ac.tut.entities.Patient;
import za.ac.tut.entities.Vital;

public class RecordVitalsServlet extends HttpServlet {
    
    @EJB
    private VitalFacadeLocal vfl;
    
    @EJB
    private PatientFacadeLocal pfl;
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            Long patientId = Long.parseLong(request.getParameter("patientId"));
            Double temperature = request.getParameter("temperature") != null && !request.getParameter("temperature").isEmpty() 
                ? Double.parseDouble(request.getParameter("temperature")) : null;
            Integer bpSystolic = request.getParameter("bpSystolic") != null && !request.getParameter("bpSystolic").isEmpty() 
                ? Integer.parseInt(request.getParameter("bpSystolic")) : null;
            Integer bpDiastolic = request.getParameter("bpDiastolic") != null && !request.getParameter("bpDiastolic").isEmpty() 
                ? Integer.parseInt(request.getParameter("bpDiastolic")) : null;
            Integer heartRate = request.getParameter("heartRate") != null && !request.getParameter("heartRate").isEmpty() 
                ? Integer.parseInt(request.getParameter("heartRate")) : null;
            Integer respiratoryRate = request.getParameter("respiratoryRate") != null && !request.getParameter("respiratoryRate").isEmpty() 
                ? Integer.parseInt(request.getParameter("respiratoryRate")) : null;
            Integer oxygenSaturation = request.getParameter("oxygenSaturation") != null && !request.getParameter("oxygenSaturation").isEmpty() 
                ? Integer.parseInt(request.getParameter("oxygenSaturation")) : null;
            
            Patient patient = pfl.find(patientId);
            
            Vital vital = new Vital(patient);
            vital.setTemperature(temperature);
            vital.setBloodPressureSystolic(bpSystolic);
            vital.setBloodPressureDiastolic(bpDiastolic);
            vital.setHeartRate(heartRate);
            vital.setRespiratoryRate(respiratoryRate);
            vital.setOxygenSaturation(oxygenSaturation);
            
            vfl.create(vital);
            
            boolean emergencyAlert = vital.isEmergencyAlert();
            String alertMessage = "";
            if (emergencyAlert) {
                if (temperature != null && temperature > 39.0) alertMessage = "High fever detected! Temperature: " + temperature + "°C";
                if (heartRate != null && heartRate > 120) alertMessage = "Tachycardia detected! Heart rate: " + heartRate + " bpm";
                if (oxygenSaturation != null && oxygenSaturation < 90) alertMessage = "Low oxygen saturation! O2: " + oxygenSaturation + "%";
                if (bpSystolic != null && bpSystolic > 180) alertMessage = "Severe hypertension! BP: " + bpSystolic + "/" + bpDiastolic;
            }
            
            request.setAttribute("patientName", patient.getName() + " " + patient.getSurname());
            request.setAttribute("emergencyAlert", emergencyAlert);
            request.setAttribute("alertMessage", alertMessage);
            
            RequestDispatcher disp = request.getRequestDispatcher("record_vitals_outcome.jsp");
            disp.forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error recording vitals: " + e.getMessage());
            RequestDispatcher disp = request.getRequestDispatcher("error.jsp");
            disp.forward(request, response);
        }
    }
}