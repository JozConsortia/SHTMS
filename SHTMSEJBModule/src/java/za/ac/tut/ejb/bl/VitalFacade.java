package za.ac.tut.ejb.bl;

import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import java.util.List;
import za.ac.tut.entities.Vital;

@Stateless
public class VitalFacade extends AbstractFacade<Vital> implements VitalFacadeLocal {
    
    @PersistenceContext(unitName = "SHTMSEJBModulePU")
    private EntityManager em;
    
    @Override
    protected EntityManager getEntityManager() {
        return em;
    }
    
    public VitalFacade() {
        super(Vital.class);
    }
    
    @Override
    public List<Vital> findByPatient(Long patientId) {
        return em.createQuery("SELECT v FROM Vital v WHERE v.patient.id = :patientId ORDER BY v.recordedDate DESC", Vital.class)
                .setParameter("patientId", patientId)
                .getResultList();
    }
    
    @Override
    public List<Vital> findAbnormalVitals() {
        return em.createQuery("SELECT v FROM Vital v WHERE v.temperature > 39.0 OR v.heartRate > 120 OR v.oxygenSaturation < 90 OR v.bloodPressureSystolic > 180 ORDER BY v.recordedDate DESC", Vital.class)
                .getResultList();
    }
    
    @Override
    public Vital getLatestVitals(Long patientId) {
        try {
            return em.createQuery("SELECT v FROM Vital v WHERE v.patient.id = :patientId ORDER BY v.recordedDate DESC", Vital.class)
                    .setParameter("patientId", patientId)
                    .setMaxResults(1)
                    .getSingleResult();
        } catch (Exception e) {
            return null;
        }
    }
}