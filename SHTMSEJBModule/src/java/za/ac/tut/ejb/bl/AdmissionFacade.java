package za.ac.tut.ejb.bl;

import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import java.util.List;
import za.ac.tut.entities.Admission;

@Stateless
public class AdmissionFacade extends AbstractFacade<Admission> implements AdmissionFacadeLocal {
    
    @PersistenceContext(unitName = "SHTMSEJBModulePU")
    private EntityManager em;
    
    @Override
    protected EntityManager getEntityManager() {
        return em;
    }
    
    public AdmissionFacade() {
        super(Admission.class);
    }
    
    @Override
    public List<Admission> findByPatient(Long patientId) {
        return em.createQuery("SELECT a FROM Admission a WHERE a.patient.id = :patientId ORDER BY a.admissionDate DESC", Admission.class)
                .setParameter("patientId", patientId)
                .getResultList();
    }
    
    @Override
    public List<Admission> findByStatus(String status) {
        return em.createQuery("SELECT a FROM Admission a WHERE a.status = :status ORDER BY a.admissionDate DESC", Admission.class)
                .setParameter("status", status)
                .getResultList();
    }
    
    @Override
    public Admission findActiveAdmissionByPatient(Long patientId) {
        try {
            return em.createQuery("SELECT a FROM Admission a WHERE a.patient.id = :patientId AND a.status = 'ACTIVE'", Admission.class)
                    .setParameter("patientId", patientId)
                    .getSingleResult();
        } catch (Exception e) {
            return null;
        }
    }
    
    @Override
    public void dischargePatient(Long admissionId, String diagnosis) {
        Admission admission = find(admissionId);
        if (admission != null) {
            admission.setDischargeDate(new java.util.Date());
            admission.setStatus("DISCHARGED");
            if (diagnosis != null && !diagnosis.isEmpty()) {
                admission.setDiagnosis(diagnosis);
            }
            edit(admission);
        }
    }
}