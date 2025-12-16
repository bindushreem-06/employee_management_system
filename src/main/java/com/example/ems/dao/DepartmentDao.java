package com.example.ems.dao;

import com.example.ems.entity.Department;
import java.util.List;

public interface DepartmentDao {

    void save(Department department);

    Department findById(Integer id);

    List<Department> findAll();
}
