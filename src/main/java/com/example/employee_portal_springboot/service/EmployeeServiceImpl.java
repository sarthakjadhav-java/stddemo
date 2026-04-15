package com.example.employee_portal_springboot.service;

import com.example.employee_portal_springboot.model.Employee;
import com.example.employee_portal_springboot.repository.EmployeeRepository;
import org.springframework.stereotype.Service;

import java.util.List;
@Service
public class EmployeeServiceImpl  implements EmployeeService {


        private final EmployeeRepository repository;

        public EmployeeServiceImpl(EmployeeRepository repository) {
            this.repository = repository;
        }


        @Override
        public List<Employee> getAllEmployees() {

            return repository.findAll();
        }

        @Override
        public void saveEmployee(Employee employee) {

            repository.save(employee);
        }

        @Override
        public Employee getEmployeeById(Long id) {

            return repository.findById(id).orElse(null);
        }

        @Override
        public void deleteEmployee(Long id) {

            repository.deleteById(id);
        }
}
