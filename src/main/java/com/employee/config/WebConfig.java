package com.employee.config;

import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.support.AbstractAnnotationConfigDispatcherServletInitializer;

@Configuration
public class WebConfig extends AbstractAnnotationConfigDispatcherServletInitializer 
{
	protected Class<?>[] getRootConfigClasses() 
	{
		return null;
	}

	protected Class<?>[] getServletConfigClasses() 
	{
		return new Class[] {AppConfig.class};
	}

	protected String[] getServletMappings() 
	{
		return new String[] {"/"};
	}
	
}
