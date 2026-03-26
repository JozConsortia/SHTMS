package za.ac.tut.ejb.bl;

import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import java.util.List;
import za.ac.tut.entities.Patient;

@Stateless
public class PatientFacade extends AbstractFacade<Patient> implements PatientFacadeLocal {
    
    @PersistenceContext(unitName = "SHTMSEJBModulePU")
    private EntityManager em;
    
    @Override
    protected EntityManager getEntityManager() {
        return em;
    }
    
    public PatientFacade() {
        super(Patient.class);
    }
    
    @Override
    public Patient findByPatientNumber(String patientNumber) {
        try {
            return em.createQuery("SELECT p FROM Patient p WHERE p.patientNumber = :patientNumber", Patient.class)
                    .setParameter("patientNumber", patientNumber)
                    .getSingleResult();
        } catch (Exception e) {
            return null;
        }
    }
    
    @Override
    public List<Patient> findByName(String name) {
        return em.createQuery("SELECT p FROM Patient p WHERE p.name LIKE :name", Patient.class)
                .setParameter("name", "%" + name + "%")
                .getResultList();
    }
    
    @Override
    public List<Patient> findBySurname(String surname) {
        return em.createQuery("SELECT p FROM Patient p WHERE p.surname LIKE :surname", Patient.class)
                .setParameter("surname", "%" + surname + "%")
                .getResultList();
    }
}