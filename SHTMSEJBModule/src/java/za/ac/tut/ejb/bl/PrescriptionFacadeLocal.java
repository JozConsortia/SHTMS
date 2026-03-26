package za.ac.tut.ejb.bl;

import jakarta.ejb.Local;
import java.util.List;
import za.ac.tut.entities.Prescription;

@Local
public interface PrescriptionFacadeLocal {
    void create(Prescription prescription);
    void edit(Prescription prescription);
    void remove(Prescription prescription);
    Prescription find(Object id);
    List<Prescription> findAll();
    List<Prescription> findRange(int[] range);
    int count();
    List<Prescription> findByPatient(Long patientId);
    List<Prescription> findByDoctor(Long doctorId);
    List<Prescription> findByAppointment(Long appointmentId);
}