package com.example.ems.controller;

import com.example.ems.entity.*;
import com.example.ems.service.DepartmentService;
import com.example.ems.service.EmployeeService;
import com.example.ems.service.ProjectService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.*;

@Controller
@RequestMapping("/employee")
public class EmployeeController {

    @Autowired
    private EmployeeService employeeService;

    @Autowired
    private DepartmentService departmentService;

    @Autowired
    private ProjectService projectService;

    // =========================
    // LIST EMPLOYEES
    // =========================
    @GetMapping("/list")
    public String getAllEmployees(Model model) {
        model.addAttribute("employees", employeeService.getAllEmployees());
        return "viewEmployees";
    }

    // =========================
    // SHOW ADD FORM
    // =========================
    @GetMapping("/add")
    public String showAddEmployeeForm(Model model) {
        model.addAttribute("departments", departmentService.getAllDepartments());
        model.addAttribute("projects", projectService.getAllProjects());
        return "addEmployee";
    }

    // =========================
    // SAVE EMPLOYEE
    // =========================
    @PostMapping("/save")
    public String saveEmployee(
            @RequestParam("name") String name,
            @RequestParam("email") String email,
            @RequestParam("salary") double salary,
            @RequestParam("aadharNumber") String aadharNumber,
            @RequestParam("city") String city,
            @RequestParam("state") String state,
            @RequestParam("departmentId") Integer departmentId,
            @RequestParam(value = "projectIds", required = false) List<Integer> projectIds
    ) {

        Employee employee = new Employee();
        employee.setName(name);
        employee.setEmail(email);
        employee.setSalary(salary);

        // -------- Aadhar --------
        Aadhar aadhar = new Aadhar();
        aadhar.setAadharNumber(aadharNumber);
        aadhar.setEmployee(employee);
        employee.setAadhar(aadhar);

        // -------- Address --------
        Address address = new Address();
        address.setCity(city);
        address.setState(state);
        address.setEmployee(employee);
        employee.setAddresses(List.of(address));

        // -------- Department --------
        Department department = departmentService.getDepartmentById(departmentId);
        employee.setDepartment(department);

        // -------- Projects --------
        if (projectIds != null) {
            Set<Project> projects = new HashSet<>();
            for (Integer pid : projectIds) {
                projects.add(projectService.getProjectById(pid));
            }
            employee.setProjects(projects);
        }

        employeeService.saveEmployee(employee);
        return "redirect:/employee/list";
    }

    // =========================
    // SHOW EDIT FORM
    // =========================
    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable("id") Integer id, Model model) {
        model.addAttribute("employee", employeeService.getEmployeeById(id));
        model.addAttribute("departments", departmentService.getAllDepartments());
        model.addAttribute("projects", projectService.getAllProjects());
        return "editEmployee";
    }

    // =========================
    // UPDATE EMPLOYEE
    // =========================
    @PostMapping("/update")
    public String updateEmployee(
            @RequestParam("id") Integer id,
            @RequestParam("name") String name,
            @RequestParam("email") String email,
            @RequestParam("salary") double salary,
            @RequestParam("aadharNumber") String aadharNumber,
            @RequestParam("city") String city,
            @RequestParam("state") String state,
            @RequestParam("departmentId") Integer departmentId,
            @RequestParam(value = "projectIds", required = false) List<Integer> projectIds
    ) {

        Employee employee = employeeService.getEmployeeById(id);

        employee.setName(name);
        employee.setEmail(email);
        employee.setSalary(salary);

        // Aadhar
        employee.getAadhar().setAadharNumber(aadharNumber);

        // Address
        Address address = employee.getAddresses().get(0);
        address.setCity(city);
        address.setState(state);

        // Department
        employee.setDepartment(departmentService.getDepartmentById(departmentId));

        // Projects
        Set<Project> projects = new HashSet<>();
        if (projectIds != null) {
            for (Integer pid : projectIds) {
                projects.add(projectService.getProjectById(pid));
            }
        }
        employee.setProjects(projects);

        employeeService.updateEmployee(employee);
        return "redirect:/employee/list";
    }

    // =========================
    // DELETE EMPLOYEE
    // =========================
    @GetMapping("/delete/{id}")
    public String deleteEmployee(@PathVariable("id") Integer id) {
        employeeService.deleteEmployeeById(id);
        return "redirect:/employee/list";
    }
}
