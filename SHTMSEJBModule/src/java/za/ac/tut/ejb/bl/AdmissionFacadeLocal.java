package za.ac.tut.ejb.bl;

import jakarta.ejb.Local;
import java.util.List;
import za.ac.tut.entities.Admission;

@Local
public interface AdmissionFacadeLocal {
    void create(Admission admission);
    void edit(Admission admission);
    void remove(Admission admission);
    Admission find(Object id);
    List<Admission> findAll();
    List<Admission> findRange(int[] range);
    int count();
    List<Admission> findByPatient(Long patientId);
    List<Admission> findByStatus(String status);
    Admission findActiveAdmissionByPatient(Long patientId);
    void dischargePatient(Long admissionId, String diagnosis);
}