package za.ac.tut.ejb.bl;

import jakarta.ejb.Local;
import java.util.List;
import za.ac.tut.entities.Appointment;

@Local
public interface AppointmentFacadeLocal {
    void create(Appointment appointment);
    void edit(Appointment appointment);
    void remove(Appointment appointment);
    Appointment find(Object id);
    List<Appointment> findAll();
    List<Appointment> findRange(int[] range);
    int count();
    List<Appointment> findByPatient(Long patientId);
    List<Appointment> findByDoctor(Long doctorId);
    List<Appointment> findByStatus(String status);
    List<Appointment> findByDateRange(java.util.Date startDate, java.util.Date endDate);
    void updateStatus(Long appointmentId, String status);
}