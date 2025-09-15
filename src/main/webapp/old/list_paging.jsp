<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.vo.Person" %>
<%@ page import="com.dao.PersonDao" %>
<%@ page import="com.mybatis.MyBatisConnectionFactory" %>
<%@ page import="com.vo.Person" %>

<% request.setCharacterEncoding("utf-8");%>

<%
	PersonDao personDao = new PersonDao(MyBatisConnectionFactory.getSqlSessionFactory());
	
	// Paging calculation
	int pages = 1;
	int recordsPerPage = 3;
	String str1 = "", str2 = "", str3 = "", str4 = "";
	
	if (request.getParameter("lines") != null)
		recordsPerPage = Integer.parseInt(request.getParameter("lines"));
	
	if (recordsPerPage == 3)
		str1 = "selected";
	else if (recordsPerPage == 5)
		str2 = "selected";
	else if (recordsPerPage == 10)
		str3 = "selected";
	else if (recordsPerPage == 20)
		str4 = "selected";	
	
	if (request.getParameter("pages") != null)
		pages = Integer.parseInt(request.getParameter("pages"));

	int offset = (pages-1) * recordsPerPage;

	List<Person> persons = personDao.selectAllLimit(offset, recordsPerPage);
		
	//int noOfRecords = personDao.getNoOfRecords();
	int noOfRecords = personDao.selectCount();
	int noOfPages = (int) Math.ceil(noOfRecords * 1.0 / recordsPerPage);
	
	out.println("debug> pages = " + pages + "<br>");
	out.println("debug> offset = " + offset + "<br>");
	out.println("debug> noOfRecords = " + noOfRecords + "<br>");
	out.println("debug> noOfPages = " + noOfPages + "<br>");
	
    request.setAttribute("noOfPages", noOfPages);
    request.setAttribute("currentPage", pages);
    
    out.println("debug> currentPage = " + request.getAttribute("currentPage") + "<br><br><br>");
	
	out.println("<a href=list_paging.jsp>[list]</a> <a href=insert_form.html>[insert]</a><br>");
	out.println("------------------------------------------------------------------<br>");
	out.println("<b>@ List</b><br><br>");
	
	// Total records
	out.println("<table border=0 width=400>");
	out.println("	<tr>");
	out.println("		<td align=left>");
	//out.println("			<select onchange=\"jfChangeForm('LINE_NUMBERS', this.value)\">");
	out.println("			<select onChange=\"window.location.href='list.jsp?lines=' + this.options[this.selectedIndex].value;\">");
	out.println("				<option value=3 " + str1 + ">3개 보기</option>");
	out.println("				<option value=5 " + str2 + ">5개 보기</option>");
	out.println("				<option value=10 " + str3 + ">10개 보기</option>");
	out.println("				<option value=20 " + str4 + ">20개 보기</option>");	
	out.println("			</select>");
	out.println("		</td>");
	
	out.println("		<td align=right>총 " + personDao.selectCount() + " 개</td>");
	out.println("	</tr>");
	out.println("</table>");
	
	out.println("<table border=1 width=400>");
	out.println("<tr>");
	out.println("	<th>#</th>");
	out.println("	<th>Name</th>");
	out.println("	<th>Sex</th>");
	out.println("	<th>Age</th>");
	out.println("</tr>");
	
	for (int i=0; i<persons.size(); i++) {
		out.println("<tr>");
		out.println("	<td align=middle>" + ((pages-1)*recordsPerPage+i+1) + "</td>");
		out.println("	<td align=middle><a href=content.jsp?id="+persons.get(i).getId()+">" + persons.get(i).getName() + "</a></td>");
		out.println("	<td align=middle>" + persons.get(i).getSex() + "</td>" + "<td align=middle>" + persons.get(i).getAge() + "</td>");
		out.println("</tr>");
	}
	
	out.println("</table>");
	
	// Paging
	out.println("<table border=0 width=400>");
	out.println("	<tr>");
	out.println("		<td colspan=4 align=right>");
// 	out.println("<c:if test=\"${currentPage != 1}\">");
// 	out.println("    <td><a href=\"list.jsp?pages=${currentPage - 1}\">Prev</a></td>");
// 	out.println("</c:if>");

	if (pages != 1)
		out.println("    <a href=list.jsp?pages=" + (pages - 1) + "&lines=" + recordsPerPage + ">[Prev]</a>");
	//out.println("</c:if>");
	
	if (pages < noOfPages)
		out.println("    <a href=list.jsp?pages=" + (pages + 1) + "&lines=" + recordsPerPage + ">[Next]</a>");
	
	out.println("		</td>");		
	out.println("	</tr>");
	out.println("</table>");
%>