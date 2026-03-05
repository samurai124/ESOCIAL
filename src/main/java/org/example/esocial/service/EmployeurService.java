package org.example.esocial.service;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import org.example.esocial.model.Employeur;

import java.util.List;

public class EmployeurService {

    private static final EntityManagerFactory emf = Persistence.createEntityManagerFactory("SocialSecurityPU");

    public void save(String raisonSociale, String secteurActivite) {

        EntityManager em = emf.createEntityManager();
        try {
            em.getTransaction().begin();

            Employeur employeur = new Employeur();
            employeur.setRaisonSociale(raisonSociale);
            employeur.setSecteurActivite(secteurActivite);

            em.persist(employeur);

            em.getTransaction().commit();

        } catch (Exception e) {
            em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    public List<Employeur> getAll() {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery(
                    "SELECT e FROM Employeur e",
                    Employeur.class
            ).getResultList();

        } finally {
            em.close();
        }
    }
    public void delete(long id){
        EntityManager em = emf.createEntityManager();

        try {
            em.getTransaction().begin();

            Employeur employeur = em.find(Employeur.class, id);

            if (employeur != null) {
                em.remove(employeur);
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
    public Employeur findById(long id){
        EntityManager em = emf.createEntityManager();
        try {
            Employeur employeur = em.find(Employeur.class,id);
            return employeur;
        } catch (Exception e) {
            em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }
    public void update(long id,String raisonSociale, String secteurActivite){
        EntityManager em = emf.createEntityManager();
        try {
            Employeur employeur = findById(id);
            employeur.setRaisonSociale(raisonSociale);
            employeur.setSecteurActivite(secteurActivite);
            em.merge(employeur);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }finally {
            em.close();
        }
    }
}