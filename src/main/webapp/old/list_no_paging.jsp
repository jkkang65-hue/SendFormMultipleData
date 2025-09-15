<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%-- <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %> --%>

<%@ page import="java.util.List" %>
<%@ page import="com.vo.Person" %>
<%@ page import="com.dao.PersonDao" %>
<%@ page import="com.mybatis.MyBatisConnectionFactory" %>
<%@ page import="com.vo.Person" %>

<% request.setCharacterEncoding("utf-8");%>

<%
	PersonDao personDao = new PersonDao(MyBatisConnectionFactory.getSqlSessionFactory());
	
	// Show all data
 	List<Person> persons = personDao.selectAll();
	
	out.println("<a href=list_no_paging.jsp>[list]</a> <a href=insert_form.html>[insert]</a><br>");
	out.println("---------------------------------<br>");
	out.println("<b>@ List</b><br><br>");
	
	// Total records
	out.println("<table border=0 width=400>");
	out.println("	<tr>");
	out.println("		<td colspan=4 align=right>총 " + persons.size() + " 개</td>");
	out.println("	</tr>");
	out.println("</table>");
	
	out.println("<table border=1 width=400>");
	out.println("<tr>");
	out.println("	<th>Id</th>");
	out.println("	<th>Name</th>");
	out.println("	<th>Sex</th>");
	out.println("	<th>Age</th>");
	out.println("</tr>");
	
	for (int i=0; i<persons.size(); i++) {
		out.println("<tr>");
		out.println("	<td align=middle>" + persons.get(i).getId() + "</td>");
		out.println("	<td align=middle><a href=content.jsp?id="+persons.get(i).getId()+">" + persons.get(i).getName() + "</a></td>");
		out.println("	<td align=middle>" + persons.get(i).getSex() + "</td>" + "<td align=middle>" + persons.get(i).getAge() + "</td>");
		out.println("</tr>");
	}
	
	out.println("</table>");	
%>