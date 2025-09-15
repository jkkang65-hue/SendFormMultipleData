<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.vo.Person" %>
<%@ page import="com.dao.PersonDao" %>
<%@ page import="com.mybatis.MyBatisConnectionFactory" %>
<%@ page import="com.vo.Person" %>

<% request.setCharacterEncoding("utf-8");%>

<jsp:useBean id="my_person" scope="page" class="com.vo.Person">
	<jsp:setProperty name="my_person" property="*"/>
</jsp:useBean>

<%
	//out.println("debug> name = " + my_person.getName());

	PersonDao personDao = new PersonDao(MyBatisConnectionFactory.getSqlSessionFactory());
		
	Person person = new Person();
	
	person.setName(my_person.getName());
	person.setSex(my_person.getSex());
	person.setAge(my_person.getAge());
	
	//System.out.println("debug> ");
	
	int id = personDao.insert(person);

	response.sendRedirect("personServlet.do");
%>