package za.ac.tut.entities;

import jakarta.persistence.CascadeType;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;
import jakarta.persistence.Temporal;
import jakarta.persistence.TemporalType;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

@Entity
@Table(name = "ADMISSION_TBL")
public class Admission implements Serializable {
    private static final long serialVersionUID = 1L;
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @ManyToOne
    @JoinColumn(name = "PATIENT_ID", nullable = false)
    private Patient patient;
    
    @Temporal(TemporalType.TIMESTAMP)
    @Column(name = "ADMISSION_DATE")
    private Date admissionDate;
    
    @Temporal(TemporalType.TIMESTAMP)
    @Column(name = "DISCHARGE_DATE")
    private Date dischargeDate;
    
    @Column(name = "WARD_NUMBER", length = 10)
    private String wardNumber;
    
    @Column(name = "BED_NUMBER", length = 10)
    private String bedNumber;
    
    @Column(length = 20)
    private String status;
    
    private String diagnosis;
    
    @OneToMany(mappedBy = "admission", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<Billing> billings = new ArrayList<>();

    public Admission() {
        this.admissionDate = new Date();
        this.status = "ACTIVE";
    }

    public Admission(Patient patient, String wardNumber, String bedNumber) {
        this();
        this.patient = patient;
        this.wardNumber = wardNumber;
        this.bedNumber = bedNumber;
    }

    // Getters and Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    
    public Patient getPatient() { return patient; }
    public void setPatient(Patient patient) { this.patient = patient; }
    
    public Date getAdmissionDate() { return admissionDate; }
    public void setAdmissionDate(Date admissionDate) { this.admissionDate = admissionDate; }
    
    public Date getDischargeDate() { return dischargeDate; }
    public void setDischargeDate(Date dischargeDate) { this.dischargeDate = dischargeDate; }
    
    public String getWardNumber() { return wardNumber; }
    public void setWardNumber(String wardNumber) { this.wardNumber = wardNumber; }
    
    public String getBedNumber() { return bedNumber; }
    public void setBedNumber(String bedNumber) { this.bedNumber = bedNumber; }
    
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    
    public String getDiagnosis() { return diagnosis; }
    public void setDiagnosis(String diagnosis) { this.diagnosis = diagnosis; }
    
    public List<Billing> getBillings() { return billings; }
    public void setBillings(List<Billing> billings) { this.billings = billings; }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (id != null ? id.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        if (!(object instanceof Admission)) {
            return false;
        }
        Admission other = (Admission) object;
        return (this.id != null || other.id == null) && 
               (this.id == null || this.id.equals(other.id));
    }

    @Override
    public String toString() {
        return "Admission[id=" + id + "]";
    }
}