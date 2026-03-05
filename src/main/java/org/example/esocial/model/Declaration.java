package org.example.esocial.model;
import jakarta.persistence.*;

import java.time.LocalDateTime;

@Entity
@Table(name = "declarations", uniqueConstraints = {
        @UniqueConstraint(columnNames = {"mois", "annee"})
})

public class Declaration {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private long id;

    private int mois;

    private int annee;

    private LocalDateTime date;

    @ManyToOne
    @JoinColumn(name = "employeur_id")
    private Employeur employeur;


    public Declaration() {}

    public long getId() {
        return id;
    }

    public void setId(long id) {
        this.id = id;
    }

    public int getMois() {
        return mois;
    }

    public void setMois(int mois) {
        this.mois = mois;
    }

    public int getAnnee() {
        return annee;
    }

    public void setAnnee(int annee) {
        this.annee = annee;
    }

    public LocalDateTime getDate() {
        return date;
    }

    public void setDate(LocalDateTime date) {
        this.date = date;
    }

    public Employeur getEmployeur() {
        return employeur;
    }

    public void setEmployeur(Employeur employeur) {
        this.employeur = employeur;
    }
}
