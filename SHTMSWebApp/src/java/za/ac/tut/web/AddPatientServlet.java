package za.ac.tut.web;

import jakarta.ejb.EJB;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;
import za.ac.tut.ejb.bl.PatientFacadeLocal;
import za.ac.tut.entities.Patient;

public class AddPatientServlet extends HttpServlet {
    
    @EJB
    private PatientFacadeLocal pfl;
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            String patientNumber = "SHTMS" + System.currentTimeMillis();
            String name = request.getParameter("name");
            String surname = request.getParameter("surname");
            String gender = request.getParameter("gender");
            String dobStr = request.getParameter("dateOfBirth");
            String email = request.getParameter("email");
            String phone = request.getParameter("phone");
            String address = request.getParameter("address");
            String emergencyContact = request.getParameter("emergencyContact");
            
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            Date dateOfBirth = sdf.parse(dobStr);
            
            Patient patient = new Patient(patientNumber, name, surname, gender, dateOfBirth);
            patient.setEmail(email);
            patient.setPhone(phone);
            patient.setAddress(address);
            patient.setEmergencyContact(emergencyContact);
            
            pfl.create(patient);
            
            request.setAttribute("patientNumber", patientNumber);
            request.setAttribute("name", name);
            request.setAttribute("surname", surname);
            
            RequestDispatcher disp = request.getRequestDispatcher("add_patient_outcome.jsp");
            disp.forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error registering patient: " + e.getMessage());
            RequestDispatcher disp = request.getRequestDispatcher("error.jsp");
            disp.forward(request, response);
        }
    }
}