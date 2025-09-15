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
	int id = Integer.parseInt(request.getParameter("id"));

	PersonDao personDao = new PersonDao(MyBatisConnectionFactory.getSqlSessionFactory());
	
	personDao.delete(id);

	response.sendRedirect("personServlet.do");
%>