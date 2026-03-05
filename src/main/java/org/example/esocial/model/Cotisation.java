package org.example.esocial.model;
import jakarta.persistence.*;
@Entity
@Table(name = "cotisations")
public class Cotisation {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private long id;

    private double salaireDeclare;

    private double cotisationSalariale;

    private double cotisationPatronale;

    private double totale;

    @ManyToOne
    @JoinColumn(name = "declaration_id")
    private Declaration declaration;

    @ManyToOne
    @JoinColumn(name = "empolyee_id")
    private Employee employee;

    public Cotisation(){}

    public long getId() {
        return id;
    }

    public void setId(long id) {
        this.id = id;
    }

    public double getSalaireDeclare() {
        return salaireDeclare;
    }

    public void setSalaireDeclare(double salaireDeclare) {
        this.salaireDeclare = salaireDeclare;
    }

    public double getCotisationSalariale() {
        return cotisationSalariale;
    }

    public void setCotisationSalariale(double cotisationSalariale) {
        this.cotisationSalariale = cotisationSalariale;
    }

    public double getCotisationPatronale() {
        return cotisationPatronale;
    }

    public void setCotisationPatronale(double cotisationPatronale) {
        this.cotisationPatronale = cotisationPatronale;
    }

    public double getTotale() {
        return totale;
    }

    public void setTotale(double totale) {
        this.totale = totale;
    }

    public Declaration getDeclaration() {
        return declaration;
    }

    public void setDeclaration(Declaration declaration) {
        this.declaration = declaration;
    }

    public Employee getEmployee() {
        return employee;
    }

    public void setEmployee(Employee employee) {
        this.employee = employee;
    }
}
