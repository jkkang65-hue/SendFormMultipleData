<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%-- <%@ page import="java.util.List" %> --%>
<%-- <%@ page import="com.vo.Person" %> --%>
<%-- <%@ page import="com.dao.PersonDao" %> --%>
<%-- <%@ page import="com.mybatis.MyBatisConnectionFactory" %> --%>

<% request.setCharacterEncoding("utf-8");%>

<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>list_jstl_paging.jsp</title>
</head>

<body>

	<a href=personServlet.do>[list]</a> <a href=insert_form.html>[insert]</a><br>
	------------------------------------------------------------------<br>
	<b>@ List</b><br><br>

noOfRecords = ${noOfRecords}<br>
noOfPages = ${noOfPages}<br>
recordsPerPage = ${recordsPerPage}<br>
currentPage = ${currentPage}<br>
		
<br>
<br>

<!--  Total records -->
<table border=0 width=400>
	<tr>
		<td align=left>
			<select onChange="window.location.href='personServlet.do?lines=' + this.options[this.selectedIndex].value;">
				<option value=3<c:if test="${recordsPerPage == 3}"> selected</c:if>>3개 보기</option>
				<option value=5<c:if test="${recordsPerPage == 5}"> selected</c:if>>5개 보기</option>
				<option value=10<c:if test="${recordsPerPage == 10}"> selected</c:if>>10개 보기</option>
				<option value=20<c:if test="${recordsPerPage == 20}"> selected</c:if>>20개 보기</option>
			</select>
		</td>
	
		<td align=right>총 ${noOfRecords} 개</td>
	</tr>
</table>

<table border=1 width=400>
	<tr>
		<th>#</th>
		<th>Name</th>
		<th>Sex</th>
		<th>Age</th>
	</tr>
<%-- 	<c:forEach var="person" items="${personList}"> --%>
	<c:forEach var="person" items="${personList}" varStatus="index">
	<tr>
		<td align=middle>${(currentPage - 1) * recordsPerPage + index.count}</td>
		<td align=middle><a href=content.jsp?id=${person.id}>${person.name}</a></td>
		<td align=middle>${person.sex}</td>
		<td align=middle>${person.age}</td>
	</tr>
	</c:forEach>	
</table>

<!-- Paging -->
<table border=0 width=400>
	<tr>
		<td colspan=4 align=right>
			<c:if test="${currentPage != 1}">
				<a href='personServlet.do?pages=${currentPage-1}&lines=${recordsPerPage}'>[Prev]</a>
			</c:if>
			<c:if test="${currentPage < noOfPages}">
				<a href='personServlet.do?pages=${currentPage+1}&lines=${recordsPerPage}'>[Next]</a>
			</c:if>
		</td>
	</tr>
</table>

</body>
</html>