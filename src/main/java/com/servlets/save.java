package com.servlets;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.PersonDao;
import com.mybatis.MyBatisConnectionFactory;
import com.vo.Person;

/**
 * Servlet implementation class save
 */
@WebServlet("/save.do")
public class save extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		System.out.println("Debug> save.do is called...");
		
		int size = request.getParameterValues("name").length;
		
		System.out.println("Debug> size : " + size);
		
		String[] name = request.getParameterValues("name");
		String[] sex = request.getParameterValues("sex");
		String[] age = request.getParameterValues("age");
		
		for (int i=0; i<size; i++)
			System.out.println("Debug> name : " + name[i]);
		
		List<Person> personList = new ArrayList<Person>();		
		
		for (int i=0; i<size; i++) {
			Person person = new Person();
			
			person.setName(name[i]);
			person.setSex(sex[i]);
			person.setAge(Integer.parseInt(age[i]));
			
			personList.add(person);
		}
			
		//System.out.println("Debug> array size : " + request.getParameterValues("name").length);
		
		for (int i=0; i<personList.size(); i++) {
			System.out.println("Debug> person : " + personList.get(i).toString());
		}
		
		PersonDao personDao = new PersonDao(MyBatisConnectionFactory.getSqlSessionFactory());
		
		Map<String, Object> map = new HashMap<String, Object>();
		map.put("personList", personList);

		//int id = personDao.insertList(map);
		int id = personDao.insertList2(map);
		
		
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}
}