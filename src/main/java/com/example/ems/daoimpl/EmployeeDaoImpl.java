package com.example.ems.daoimpl;

import com.example.ems.dao.EmployeeDao;
import com.example.ems.entity.Employee;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class EmployeeDaoImpl implements EmployeeDao {

    private static final EntityManagerFactory emf =
            Persistence.createEntityManagerFactory("my-persistence-unit");

    // =========================
    // SAVE
    // =========================
    @Override
    public void saveEmployee(Employee employee) {
        EntityManager em = emf.createEntityManager();
        em.getTransaction().begin();
        em.persist(employee);
        em.getTransaction().commit();
        em.close();
    }

    // =========================
    // FIND BY ID (with relations)
    // =========================
    @Override
    public Employee getEmployeeById(Integer id) {
        EntityManager em = emf.createEntityManager();

        Employee employee = em.createQuery(
                        """
                        select distinct e from Employee e
                        left join fetch e.aadhar
                        left join fetch e.addresses
                        left join fetch e.department
                        left join fetch e.projects
                        where e.id = :id
                        """,
                        Employee.class
                ).setParameter("id", id)
                .getSingleResult();

        em.close();
        return employee;
    }

    // =========================
    // FIND ALL (with relations)
    // =========================
    @Override
    public List<Employee> getAllEmployees() {
        EntityManager em = emf.createEntityManager();

        List<Employee> employees = em.createQuery(
                """
                select distinct e from Employee e
                left join fetch e.aadhar
                left join fetch e.addresses
                left join fetch e.department
                left join fetch e.projects
                """,
                Employee.class
        ).getResultList();

        em.close();
        return employees;
    }

    // =========================
    // UPDATE
    // =========================
    @Override
    public void updateEmployee(Employee employee) {
        EntityManager em = emf.createEntityManager();
        em.getTransaction().begin();
        em.merge(employee);
        em.getTransaction().commit();
        em.close();
    }

    // =========================
    // DELETE
    // =========================
    @Override
    public void deleteEmployeeById(Integer id) {
        EntityManager em = emf.createEntityManager();
        em.getTransaction().begin();

        Employee employee = em.find(Employee.class, id);
        if (employee != null) {
            em.remove(employee);
        }

        em.getTransaction().commit();
        em.close();
    }
}
