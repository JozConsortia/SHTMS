package za.ac.tut.ejb.bl;

import jakarta.ejb.Local;
import java.util.List;
import za.ac.tut.entities.Patient;

@Local
public interface PatientFacadeLocal {
    void create(Patient patient);
    void edit(Patient patient);
    void remove(Patient patient);
    Patient find(Object id);
    List<Patient> findAll();
    List<Patient> findRange(int[] range);
    int count();
    Patient findByPatientNumber(String patientNumber);
    List<Patient> findByName(String name);
    List<Patient> findBySurname(String surname);
}