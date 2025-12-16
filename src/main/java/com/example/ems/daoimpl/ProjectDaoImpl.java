package com.example.ems.daoimpl;

import com.example.ems.dao.ProjectDao;
import com.example.ems.entity.Project;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class ProjectDaoImpl implements ProjectDao {

    private static final EntityManagerFactory emf =
            Persistence.createEntityManagerFactory("my-persistence-unit");

    @Override
    public void save(Project project) {
        EntityManager em = emf.createEntityManager();
        em.getTransaction().begin();
        em.persist(project);
        em.getTransaction().commit();
        em.close();
    }

    @Override
    public Project findById(Integer id) {
        EntityManager em = emf.createEntityManager();
        Project project = em.find(Project.class, id);
        em.close();
        return project;
    }

    @Override
    public List<Project> findAll() {
        EntityManager em = emf.createEntityManager();
        List<Project> list =
                em.createQuery("from Project", Project.class).getResultList();
        em.close();
        return list;
    }
}
