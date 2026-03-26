package za.ac.tut.ejb.bl;

import jakarta.ejb.Local;
import java.util.List;
import za.ac.tut.entities.Doctor;

@Local
public interface DoctorFacadeLocal {
    void create(Doctor doctor);
    void edit(Doctor doctor);
    void remove(Doctor doctor);
    Doctor find(Object id);
    List<Doctor> findAll();
    List<Doctor> findRange(int[] range);
    int count();
    Doctor findByDoctorNumber(String doctorNumber);
    List<Doctor> findBySpecialization(String specialization);
}