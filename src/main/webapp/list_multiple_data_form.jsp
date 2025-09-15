<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>list_multiple_data_form.jsp</title>
</head>

<body>

	<a href=personServlet.do>[list]</a> <a href=insert_form.html>[insert]</a><br>
	------------------------------------------------------------------<br>
	<b>@ List Multiple Data Form</b><br><br>

noOfRecords = ${noOfRecords}<br>
<%-- noOfPages = ${noOfPages}<br> --%>
<%-- recordsPerPage = ${recordsPerPage}<br> --%>
<%-- currentPage = ${currentPage}<br> --%>
		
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

<form method="post" action="save.do">
	<table border=1 width=400>
		<tr>
			<th>#</th>
			<th>Name</th>
			<th>Sex</th>
			<th>Age</th>
		</tr>
		<c:forEach var="person" items="${personList}" varStatus="index">
		<tr>
			<td align="center">${(currentPage - 1) * recordsPerPage + index.count}</td>
			<td contenteditable="true" align="center"><input type="text" name="name" value="${person.name}"></td>
			<td contenteditable="true" align="center"><input type="text" name="sex" value="${person.sex}"></td>
			<td contenteditable="true" align="center"><input type="text" name="age" value="${person.age}"></td>
		</tr>
		</c:forEach>
	
		<tr>
			<td colspan=4 align="center">
				<input type="submit" value="저장" onclick="document.location.href='safe.do%>'">
			</td>
		</tr>
	</table>
</form>

</body>
</html>