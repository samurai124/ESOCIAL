package org.example.esocial.service;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import org.example.esocial.model.Declaration;
import org.example.esocial.model.Employee;
import org.example.esocial.model.Employeur;

import java.time.LocalDateTime;
import java.util.List;

import static java.nio.file.Files.exists;

public class DeclarationService {
    private static final EntityManagerFactory emf = Persistence.createEntityManagerFactory("SocialSecurityPU");
    public List<Declaration> getAllDeclartion(){
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery("SELECT e FROM Declaration e", Declaration.class)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public void saveDeclaration(int mois, int annee, long employeurId) {
        EntityManager em = emf.createEntityManager();

        Employeur employeur = em.find(Employeur.class, employeurId);

        if (employeur != null) {
            try {
                em.getTransaction().begin();
                Declaration declaration = new Declaration();
                declaration.setMois(mois);
                declaration.setAnnee(annee);
                declaration.setDate(LocalDateTime.now());
                declaration.setEmployeur(employeur);
                em.persist(declaration);
                em.getTransaction().commit();
            } catch (Exception e) {
                throw new RuntimeException(e);
            }finally {
                em.close();
            }
        }
    }
}
