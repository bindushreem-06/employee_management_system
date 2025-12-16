package com.example.ems.daoimpl;

import com.example.ems.dao.DepartmentDao;
import com.example.ems.entity.Department;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class DepartmentDaoImpl implements DepartmentDao {

    private static final EntityManagerFactory emf =
            Persistence.createEntityManagerFactory("my-persistence-unit");

    @Override
    public void save(Department department) {
        EntityManager em = emf.createEntityManager();
        em.getTransaction().begin();
        em.persist(department);
        em.getTransaction().commit();
        em.close();
    }

    @Override
    public Department findById(Integer id) {
        EntityManager em = emf.createEntityManager();
        Department department = em.find(Department.class, id);
        em.close();
        return department;
    }

    @Override
    public List<Department> findAll() {
        EntityManager em = emf.createEntityManager();
        List<Department> list =
                em.createQuery("from Department", Department.class).getResultList();
        em.close();
        return list;
    }
}
