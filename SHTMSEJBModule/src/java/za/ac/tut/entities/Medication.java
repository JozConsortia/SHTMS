package za.ac.tut.entities;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import java.io.Serializable;

@Entity
@Table(name = "MEDICATION_TBL")
public class Medication implements Serializable {
    private static final long serialVersionUID = 1L;
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @ManyToOne
    @JoinColumn(name = "PRESCRIPTION_ID", nullable = false)
    private Prescription prescription;
    
    @Column(name = "MEDICATION_NAME", nullable = false, length = 100)
    private String medicationName;
    
    @Column(length = 50)
    private String dosage;
    
    @Column(length = 50)
    private String duration;
    
    @Column(length = 200)
    private String instructions;

    public Medication() {}

    public Medication(String medicationName, String dosage, String duration, String instructions) {
        this.medicationName = medicationName;
        this.dosage = dosage;
        this.duration = duration;
        this.instructions = instructions;
    }

    // Getters and Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    
    public Prescription getPrescription() { return prescription; }
    public void setPrescription(Prescription prescription) { this.prescription = prescription; }
    
    public String getMedicationName() { return medicationName; }
    public void setMedicationName(String medicationName) { this.medicationName = medicationName; }
    
    public String getDosage() { return dosage; }
    public void setDosage(String dosage) { this.dosage = dosage; }
    
    public String getDuration() { return duration; }
    public void setDuration(String duration) { this.duration = duration; }
    
    public String getInstructions() { return instructions; }
    public void setInstructions(String instructions) { this.instructions = instructions; }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (id != null ? id.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        if (!(object instanceof Medication)) {
            return false;
        }
        Medication other = (Medication) object;
        return (this.id != null || other.id == null) && 
               (this.id == null || this.id.equals(other.id));
    }

    @Override
    public String toString() {
        return "Medication[id=" + id + "]";
    }
}