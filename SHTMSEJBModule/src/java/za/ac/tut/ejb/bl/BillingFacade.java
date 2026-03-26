package za.ac.tut.ejb.bl;

import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import java.util.List;
import za.ac.tut.entities.Billing;

@Stateless
public class BillingFacade extends AbstractFacade<Billing> implements BillingFacadeLocal {
    
    @PersistenceContext(unitName = "SHTMSEJBModulePU")
    private EntityManager em;
    
    @Override
    protected EntityManager getEntityManager() {
        return em;
    }
    
    public BillingFacade() {
        super(Billing.class);
    }
    
    @Override
    public List<Billing> findByPatient(Long patientId) {
        return em.createQuery("SELECT b FROM Billing b WHERE b.patient.id = :patientId ORDER BY b.billingDate DESC", Billing.class)
                .setParameter("patientId", patientId)
                .getResultList();
    }
    
    @Override
    public List<Billing> findByStatus(String status) {
        return em.createQuery("SELECT b FROM Billing b WHERE b.status = :status ORDER BY b.billingDate DESC", Billing.class)
                .setParameter("status", status)
                .getResultList();
    }
    
    @Override
    public Double getTotalBillingByPatient(Long patientId) {
        try {
            return em.createQuery("SELECT SUM(b.amount) FROM Billing b WHERE b.patient.id = :patientId AND b.status = 'PAID'", Double.class)
                    .setParameter("patientId", patientId)
                    .getSingleResult();
        } catch (Exception e) {
            return 0.0;
        }
    }
    
    @Override
    public void markAsPaid(Long billingId) {
        Billing billing = find(billingId);
        if (billing != null) {
            billing.setStatus("PAID");
            edit(billing);
        }
    }
}