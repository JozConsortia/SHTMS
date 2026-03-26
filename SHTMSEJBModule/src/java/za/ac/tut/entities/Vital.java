package za.ac.tut.entities;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import jakarta.persistence.Temporal;
import jakarta.persistence.TemporalType;
import jakarta.persistence.Transient;
import java.io.Serializable;
import java.util.Date;


@Entity
@Table(name = "VITALS_TBL")
public class Vital implements Serializable {
    private static final long serialVersionUID = 1L;
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @ManyToOne
    @JoinColumn(name = "PATIENT_ID", nullable = false)
    private Patient patient;
    
    private Double temperature;
    
    @Column(name = "BLOOD_PRESSURE_SYSTOLIC")
    private Integer bloodPressureSystolic;
    
    @Column(name = "BLOOD_PRESSURE_DIASTOLIC")
    private Integer bloodPressureDiastolic;
    
    @Column(name = "HEART_RATE")
    private Integer heartRate;
    
    @Column(name = "RESPIRATORY_RATE")
    private Integer respiratoryRate;
    
    @Column(name = "OXYGEN_SATURATION")
    private Integer oxygenSaturation;
    
    @Temporal(TemporalType.TIMESTAMP)
    @Column(name = "RECORDED_DATE")
    private Date recordedDate;
    
    @Transient
    private boolean emergencyAlert;

    public Vital() {
        this.recordedDate = new Date();
    }

    public Vital(Patient patient) {
        this();
        this.patient = patient;
    }

    // Getters and Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    
    public Patient getPatient() { return patient; }
    public void setPatient(Patient patient) { this.patient = patient; }
    
    public Double getTemperature() { return temperature; }
    public void setTemperature(Double temperature) { this.temperature = temperature; }
    
    public Integer getBloodPressureSystolic() { return bloodPressureSystolic; }
    public void setBloodPressureSystolic(Integer bloodPressureSystolic) { this.bloodPressureSystolic = bloodPressureSystolic; }
    
    public Integer getBloodPressureDiastolic() { return bloodPressureDiastolic; }
    public void setBloodPressureDiastolic(Integer bloodPressureDiastolic) { this.bloodPressureDiastolic = bloodPressureDiastolic; }
    
    public Integer getHeartRate() { return heartRate; }
    public void setHeartRate(Integer heartRate) { this.heartRate = heartRate; }
    
    public Integer getRespiratoryRate() { return respiratoryRate; }
    public void setRespiratoryRate(Integer respiratoryRate) { this.respiratoryRate = respiratoryRate; }
    
    public Integer getOxygenSaturation() { return oxygenSaturation; }
    public void setOxygenSaturation(Integer oxygenSaturation) { this.oxygenSaturation = oxygenSaturation; }
    
    public Date getRecordedDate() { return recordedDate; }
    public void setRecordedDate(Date recordedDate) { this.recordedDate = recordedDate; }
    
    public boolean isEmergencyAlert() {
        if (temperature != null && temperature > 39.0) return true;
        if (heartRate != null && heartRate > 120) return true;
        if (oxygenSaturation != null && oxygenSaturation < 90) return true;
        if (bloodPressureSystolic != null && bloodPressureSystolic > 180) return true;
        return false;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (id != null ? id.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        if (!(object instanceof Vital)) {
            return false;
        }
        Vital other = (Vital) object;
        return (this.id != null || other.id == null) && 
               (this.id == null || this.id.equals(other.id));
    }

    @Override
    public String toString() {
        return "Vital[id=" + id + "]";
    }
}