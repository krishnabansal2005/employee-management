package com.employee.repository;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import org.springframework.stereotype.Repository;

import com.employee.model.Employee;

@Repository
public class EmployeeRepository 
{
	private Session session;
	private Transaction trn;
	
	public EmployeeRepository(SessionFactory factory)
	{
		session = factory.openSession();
		trn = session.getTransaction();
	}

	public void persistEmployee(Employee employee) 
	{
		trn.begin();
		session.persist(employee);
		trn.commit();
	}

	public List<Employee> findAllEmployees() 
	{
		Query<Employee> query = session.createQuery("from Employee", Employee.class);
		List<Employee> employeeList = query.list();
		return employeeList;
	}

	public Employee findEmployeeById(int eid) 
	{
		Employee employee = session.get(Employee.class, eid);
		return employee;
	}

	public void deleteById(Employee employee) 
	{
		trn.begin();
		session.delete(employee);
		trn.commit();
	}

	public void updateById(Employee employeeCurrent, Employee employeeUpdated) 
	{
		trn.begin();
		employeeCurrent.setName(employeeUpdated.getName());
		employeeCurrent.setDepartment(employeeUpdated.getDepartment());
		employeeCurrent.setSalary(employeeUpdated.getSalary());
		trn.commit();
	}
	
	
}
