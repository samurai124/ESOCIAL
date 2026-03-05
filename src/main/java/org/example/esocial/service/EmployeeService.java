package org.example.esocial.service;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import org.example.esocial.model.Employee;
import org.example.esocial.model.Employeur;

import java.util.List;

public class EmployeeService {

    private static final EntityManagerFactory emf =
            Persistence.createEntityManagerFactory("SocialSecurityPU");

    public void save(String name, double salaireMensuel, long employeurId) {

        EntityManager em = emf.createEntityManager();

        try {
            em.getTransaction().begin();

            Employeur employeur = em.find(Employeur.class, employeurId);

            if (employeur == null) {
                throw new RuntimeException("Employeur n'existe pas!");
            }

            Employee employee = new Employee();
            employee.setNom(name);
            employee.setSalaireMensuel(salaireMensuel);
            employee.setEmployeur(employeur);

            em.persist(employee);

            em.getTransaction().commit();

        } catch (Exception e) {
            em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    public List<Employee> getAllEmployees() {

        EntityManager em = emf.createEntityManager();

        try {
            return em.createQuery("SELECT e FROM Employee e", Employee.class)
                    .getResultList();
        } finally {
            em.close();
        }
    }


    public Employee findById(long id){
        EntityManager em = emf.createEntityManager();
        try {
            Employee employee = em.find(Employee.class,id);
            return employee;
        } catch (Exception e) {
            em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }



    public void deleteEmployee(long id){
        EntityManager em = emf.createEntityManager();

        try {
            em.getTransaction().begin();

            Employee employee = em.find(Employee.class, id);

            if (employee != null) {
                em.remove(employee);
            }

            em.getTransaction().commit();

        } catch (Exception e) {

            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }

            throw e;

        } finally {
            em.close();
        }

    }
}