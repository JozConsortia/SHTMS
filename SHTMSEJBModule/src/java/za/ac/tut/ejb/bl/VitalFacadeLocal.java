package za.ac.tut.ejb.bl;

import jakarta.ejb.Local;
import java.util.List;
import za.ac.tut.entities.Vital;

@Local
public interface VitalFacadeLocal {
    void create(Vital vital);
    void edit(Vital vital);
    void remove(Vital vital);
    Vital find(Object id);
    List<Vital> findAll();
    List<Vital> findRange(int[] range);
    int count();
    List<Vital> findByPatient(Long patientId);
    List<Vital> findAbnormalVitals();
    Vital getLatestVitals(Long patientId);
}