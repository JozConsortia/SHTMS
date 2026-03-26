package za.ac.tut.ejb.bl;

import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import java.util.List;
import za.ac.tut.entities.Doctor;

@Stateless
public class DoctorFacade extends AbstractFacade<Doctor> implements DoctorFacadeLocal {
    
    @PersistenceContext(unitName = "SHTMSEJBModulePU")
    private EntityManager em;
    
    @Override
    protected EntityManager getEntityManager() {
        return em;
    }
    
    public DoctorFacade() {
        super(Doctor.class);
    }
    
    @Override
    public Doctor findByDoctorNumber(String doctorNumber) {
        try {
            return em.createQuery("SELECT d FROM Doctor d WHERE d.doctorNumber = :doctorNumber", Doctor.class)
                    .setParameter("doctorNumber", doctorNumber)
                    .getSingleResult();
        } catch (Exception e) {
            return null;
        }
    }
    
    @Override
    public List<Doctor> findBySpecialization(String specialization) {
        return em.createQuery("SELECT d FROM Doctor d WHERE d.specialization = :specialization", Doctor.class)
                .setParameter("specialization", specialization)
                .getResultList();
    }
}