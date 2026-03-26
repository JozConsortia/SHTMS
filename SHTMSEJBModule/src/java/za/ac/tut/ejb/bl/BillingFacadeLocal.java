package za.ac.tut.ejb.bl;

import jakarta.ejb.Local;
import java.util.List;

import za.ac.tut.entities.Billing;

@Local
public interface BillingFacadeLocal {
    void create(Billing billing);
    void edit(Billing billing);
    void remove(Billing billing);
    Billing find(Object id);
    List<Billing> findAll();
    List<Billing> findRange(int[] range);
    int count();
    List<Billing> findByPatient(Long patientId);
    List<Billing> findByStatus(String status);
    Double getTotalBillingByPatient(Long patientId);
    void markAsPaid(Long billingId);
}