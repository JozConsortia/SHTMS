package za.ac.tut.ejb.bl;

import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import java.util.List;
import za.ac.tut.entities.Prescription;

@Stateless
public class PrescriptionFacade extends AbstractFacade<Prescription> implements PrescriptionFacadeLocal {
    
    @PersistenceContext(unitName = "SHTMSEJBModulePU")
    private EntityManager em;
    
    @Override
    protected EntityManager getEntityManager() {
        return em;
    }
    
    public PrescriptionFacade() {
        super(Prescription.class);
    }
    
    @Override
    public List<Prescription> findByPatient(Long patientId) {
        return em.createQuery("SELECT p FROM Prescription p WHERE p.patient.id = :patientId ORDER BY p.prescriptionDate DESC", Prescription.class)
                .setParameter("patientId", patientId)
                .getResultList();
    }
    
    @Override
    public List<Prescription> findByDoctor(Long doctorId) {
        return em.createQuery("SELECT p FROM Prescription p WHERE p.doctor.id = :doctorId ORDER BY p.prescriptionDate DESC", Prescription.class)
                .setParameter("doctorId", doctorId)
                .getResultList();
    }
    
    @Override
    public List<Prescription> findByAppointment(Long appointmentId) {
        return em.createQuery("SELECT p FROM Prescription p WHERE p.appointment.id = :appointmentId", Prescription.class)
                .setParameter("appointmentId", appointmentId)
                .getResultList();
    }
}