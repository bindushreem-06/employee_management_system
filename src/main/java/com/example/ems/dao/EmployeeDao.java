package com.example.ems.dao;

import com.example.ems.entity.Employee;
import java.util.List;

public interface EmployeeDao {

    void saveEmployee(Employee employee);

    Employee getEmployeeById(Integer id);

    List<Employee> getAllEmployees();

    void updateEmployee(Employee employee);

    void deleteEmployeeById(Integer id);
}
