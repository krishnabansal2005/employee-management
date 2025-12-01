package com.employee.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.employee.model.Employee;
import com.employee.repository.EmployeeRepository;

@Service
public class EmployeeService 
{
	private EmployeeRepository repository;

	public EmployeeService(EmployeeRepository repository) 
	{
		this.repository = repository;
	}

	public void addEmployee(Employee employee) 
	{
		repository.persistEmployee(employee);
	}

	public List<Employee> getList() 
	{
		return repository.findAllEmployees();
	}

	public Employee getEmployeeById(int eid) 
	{
		return repository.findEmployeeById(eid);
	}

	public void deleteEmployeeById(int eid) 
	{
		Employee employee = repository.findEmployeeById(eid);
		repository.deleteById(employee);
	}

	public void updateEmployeeById(Employee employeeUpdated) 
	{
		Employee employeeCurrent = repository.findEmployeeById(employeeUpdated.getEid());
		repository.updateById(employeeCurrent, employeeUpdated);
	}
	
}
