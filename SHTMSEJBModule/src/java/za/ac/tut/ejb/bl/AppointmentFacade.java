package za.ac.tut.ejb.bl;

import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import java.util.List;
import za.ac.tut.entities.Appointment;

@Stateless
public class AppointmentFacade extends AbstractFacade<Appointment> implements AppointmentFacadeLocal {
    
    @PersistenceContext(unitName = "SHTMSEJBModulePU")
    private EntityManager em;
    
    @Override
    protected EntityManager getEntityManager() {
        return em;
    }
    
    public AppointmentFacade() {
        super(Appointment.class);
    }
    
    @Override
    public List<Appointment> findByPatient(Long patientId) {
        return em.createQuery("SELECT a FROM Appointment a WHERE a.patient.id = :patientId ORDER BY a.appointmentDate DESC", Appointment.class)
                .setParameter("patientId", patientId)
                .getResultList();
    }
    
    @Override
    public List<Appointment> findByDoctor(Long doctorId) {
        return em.createQuery("SELECT a FROM Appointment a WHERE a.doctor.id = :doctorId ORDER BY a.appointmentDate DESC", Appointment.class)
                .setParameter("doctorId", doctorId)
                .getResultList();
    }
    
    @Override
    public List<Appointment> findByStatus(String status) {
        return em.createQuery("SELECT a FROM Appointment a WHERE a.status = :status ORDER BY a.appointmentDate", Appointment.class)
                .setParameter("status", status)
                .getResultList();
    }
    
    @Override
    public List<Appointment> findByDateRange(java.util.Date startDate, java.util.Date endDate) {
        return em.createQuery("SELECT a FROM Appointment a WHERE a.appointmentDate BETWEEN :startDate AND :endDate ORDER BY a.appointmentDate", Appointment.class)
                .setParameter("startDate", startDate)
                .setParameter("endDate", endDate)
                .getResultList();
    }
    
    @Override
    public void updateStatus(Long appointmentId, String status) {
        Appointment appointment = find(appointmentId);
        if (appointment != null) {
            appointment.setStatus(status);
            edit(appointment);
        }
    }
}