package com.example.ems.impl;


import com.example.ems.dao.DepartmentDao;
import com.example.ems.entity.Department;
import com.example.ems.service.DepartmentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;


import java.util.List;

@Service
public class DepartmentServiceImpl implements DepartmentService {

    @Autowired
    private DepartmentDao departmentDao;

    @Override
    public void saveDepartment(Department department) {
        departmentDao.save(department);
    }

    @Override
    public Department getDepartmentById(Integer id) {
        return departmentDao.findById(id);
    }

    @Override
    public List<Department> getAllDepartments() {
        return departmentDao.findAll();
    }
}

