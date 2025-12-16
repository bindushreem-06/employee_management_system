package com.example.ems.dao;

import com.example.ems.entity.Employee;
import java.util.List;

public interface EmployeeDao {

    void save(Employee employee);

    Employee findById(Integer id);

    List<Employee> findAll();

    void update(Employee employee);

    void deleteById(Integer id);
}

