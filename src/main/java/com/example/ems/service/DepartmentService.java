package com.example.ems.service;

import com.example.ems.entity.Department;
import java.util.List;

public interface DepartmentService {

    void saveDepartment(Department department);

    Department getDepartmentById(Integer id);

    List<Department> getAllDepartments();
}
