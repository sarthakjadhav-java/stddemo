package com.example.employee_portal_springboot.service;

import com.example.employee_portal_springboot.model.Employee;
import com.example.employee_portal_springboot.model.Employee;

import java.util.List;

public interface EmployeeService {

    List<Employee> getAllEmployees();

    void saveEmployee(Employee employee);

    Employee getEmployeeById(Long id);

    void deleteEmployee(Long id);
}
