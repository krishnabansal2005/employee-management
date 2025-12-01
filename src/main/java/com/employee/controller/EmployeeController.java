package com.employee.controller;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.employee.model.Employee;
import com.employee.service.EmployeeService;

@Controller
public class EmployeeController 
{
	private EmployeeService service;

	public EmployeeController(EmployeeService service) 
	{
		this.service = service;
	}
	
	@GetMapping("addEmployee")
	public String getAddEmployeeView()
	{
		return "add-employee";
	}
	
	@PostMapping("/addEmployee.do")
	public String saveEmployee(Employee employee)
	{
		service.addEmployee(employee);
		return "add-success";
	}
	
	@GetMapping("/employeeList")
	public ModelAndView getList()
	{
		List<Employee> employees = service.getList();
		ModelAndView modelAndView = new ModelAndView("employee-list");
		modelAndView.addObject("employeeList", employees);
		return modelAndView;
	}
	
	@GetMapping("/deleteEmployee")
	public String getDeleteEmployeeView()
	{
		return "delete-employee";
	}
	
	@GetMapping("/findEmployee")
	public String findEmployee(@RequestParam int eid, Model model)
	{
		Employee employee = service.getEmployeeById(eid);
		if(employee != null) 
		{
			model.addAttribute("employee", employee);
		}
		else 
		{
			model.addAttribute("errorMessage", "Employee not found with ID : " +eid);
		}
		return "delete-employee";
	}
	
	@GetMapping("/deleteEmployee.do")
	public String deleteEmployee(@RequestParam int eid, Model model)
	{
		service.deleteEmployeeById(eid);
		model.addAttribute("errorMessage", "Employee with ID : "+eid+ " has been deleted successfully..");
		return "delete-employee";
	}
	
	@GetMapping("/searchEmployee")
	public String getSearchEmployeeView()
	{
		return "search-employee";
	}
	
	@GetMapping("/searchEmployee.do")
	public String searchEmployee(@RequestParam int eid, Model model)
	{
		Employee employee = service.getEmployeeById(eid);
		if(employee != null) 
		{
			model.addAttribute("employee", employee);
		}
		else 
		{
			model.addAttribute("errorMessage", "Employee not found with ID : " +eid);
		}
		return "search-employee";
	}
	
	@GetMapping("/editEmployee")
	public String getEditEmployeeView()
	{
		return "edit-employee";
	}
	
	@GetMapping("/findEmployeeForEdit")
	public String findEmployeeForEdit(@RequestParam int eid, Model model)
	{
		Employee employee = service.getEmployeeById(eid);
		if(employee != null) 
		{
			model.addAttribute("employee", employee);
		}
		else 
		{
			model.addAttribute("errorMessage", "Employee not found with ID : " +eid);
		}
		return "edit-employee";
	}
	
	@PostMapping("/updateEmployee.do")
	public String updateEmployee(Employee employeeUpdated, Model model)
	{
		service.updateEmployeeById(employeeUpdated);
		model.addAttribute("employee", null);
		model.addAttribute("successMessage", "Employee with ID : "+employeeUpdated.getEid()+ " has been updated successfully..");
		return "edit-employee";
	}
}
