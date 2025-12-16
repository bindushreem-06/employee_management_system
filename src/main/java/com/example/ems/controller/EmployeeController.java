package com.example.ems.controller;

import com.example.ems.entity.Aadhar;
import com.example.ems.entity.Address;
import com.example.ems.entity.Employee;
import com.example.ems.service.EmployeeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.ArrayList;
import java.util.List;

@Controller
@RequestMapping("/employee")
public class EmployeeController {

    @Autowired
    private EmployeeService employeeService;

    @GetMapping("/list")
    public String getAllEmployees(Model model) {
        model.addAttribute("employees", employeeService.getAllEmployees());
        return "viewEmployees";
    }

    @GetMapping("/add")
    public String showAddEmployeeForm() {
        return "addEmployee";
    }

    @PostMapping("/save")
    public String saveEmployee(
            @RequestParam("name") String name,
            @RequestParam("email") String email,
            @RequestParam("salary") double salary,
            @RequestParam("aadharNumber") String aadharNumber,
            @RequestParam("city") String city,
            @RequestParam("state") String state
    ) {
        Employee employee = new Employee();
        employee.setName(name);
        employee.setEmail(email);
        employee.setSalary(salary);

        Aadhar aadhar = new Aadhar();
        aadhar.setAadharNumber(aadharNumber);
        aadhar.setEmployee(employee);
        employee.setAadhar(aadhar);

        Address address = new Address();
        address.setCity(city);
        address.setState(state);
        address.setEmployee(employee);

        List<Address> addresses = new ArrayList<>();
        addresses.add(address);
        employee.setAddresses(addresses);

        employeeService.saveEmployee(employee);
        return "redirect:/employee/list";
    }


    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable("id") Integer id, Model model) {
        model.addAttribute("employee", employeeService.getEmployeeById(id));
        return "editEmployee";
    }

    @PostMapping("/update")
    public String updateEmployee(
            @RequestParam("id") Integer id,
            @RequestParam("name") String name,
            @RequestParam("email") String email,
            @RequestParam("salary") double salary,
            @RequestParam("aadharNumber") String aadharNumber,
            @RequestParam("city") String city,
            @RequestParam("state") String state
    ) {
        Employee employee = employeeService.getEmployeeById(id);

        employee.setName(name);
        employee.setEmail(email);
        employee.setSalary(salary);

        if (employee.getAadhar() != null) {
            employee.getAadhar().setAadharNumber(aadharNumber);
        }

        if (employee.getAddresses() != null && !employee.getAddresses().isEmpty()) {
            Address address = employee.getAddresses().get(0);
            address.setCity(city);
            address.setState(state);
        }

        employeeService.updateEmployee(employee);
        return "redirect:/employee/list";
    }


    @GetMapping("/delete/{id}")
    public String deleteEmployee(@PathVariable("id") Integer id) {
        employeeService.deleteEmployeeById(id);
        return "redirect:/employee/list";
    }
}
