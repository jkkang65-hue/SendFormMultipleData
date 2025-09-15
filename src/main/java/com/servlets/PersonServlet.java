package com.servlets;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletConfig;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.PersonDao;
import com.mybatis.MyBatisConnectionFactory;
import com.vo.Person;

/**
 * Servlet implementation class PersonServlet
 */
@SuppressWarnings("serial")
@WebServlet("/personServlet.do")
public class PersonServlet extends HttpServlet {

	/**
	 * @see Servlet#init(ServletConfig)
	 */
	public void init(ServletConfig config) throws ServletException {
		
		System.out.println("####### ^^^^^^ ######");
	}
	
	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		PersonDao personDao = new PersonDao(MyBatisConnectionFactory.getSqlSessionFactory());

		List<Person> persons = personDao.selectAll();

		System.out.println("Debug> persons : " + persons);
		System.out.println("Debug> persons.count() : " + persons.size());
		
		request.setAttribute("personList", persons);
		request.setAttribute("noOfRecords", persons.size());

		RequestDispatcher rd = request.getRequestDispatcher("list_multiple_data_form.jsp");
		rd.forward(request, response);
	}
	
	
	
	
/*	protected void doGet(HttpServletRequest request, HttpServletResponse response)
							throws ServletException, IOException {

		PersonDao personDao = new PersonDao(MyBatisConnectionFactory.getSqlSessionFactory());
		
		int pages = 1;
		int recordsPerPage = 3;
		
		if (request.getParameter("lines") != null) {
			recordsPerPage = Integer.parseInt(request.getParameter("lines"));
			//System.out.println("debug> PersonServlet.java - recordsPerPage = " + recordsPerPage);
		}
		
		if (request.getParameter("pages") != null)
			pages = Integer.parseInt(request.getParameter("pages"));

		//System.out.printf("debug> pages = %d, recordsPerPage = %d\n", pages, recordsPerPage); 
		
		int offset = (pages-1) * recordsPerPage;
		
		List<Person> persons = personDao.selectAllLimit(offset, recordsPerPage);
		
		//int noOfRecords = personDao.getNoOfRecords();
		int noOfRecords = personDao.selectCount();
		int noOfPages = (int) Math.ceil(noOfRecords * 1.0 / recordsPerPage);
		
		request.setAttribute("personList", persons);
		request.setAttribute("noOfRecords", noOfRecords);
		request.setAttribute("noOfPages", noOfPages);
		request.setAttribute("recordsPerPage", recordsPerPage);
		request.setAttribute("currentPage", pages);
		
		RequestDispatcher rd = request.getRequestDispatcher("list_multiple_data_form.jsp");
		rd.forward(request, response);		
	}*/
}