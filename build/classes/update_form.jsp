<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.vo.Person" %>
<%@ page import="com.dao.PersonDao" %>
<%@ page import="com.mybatis.MyBatisConnectionFactory" %>
<%@ page import="com.vo.Person" %>

<%
	int id = Integer.parseInt(request.getParameter("id"));

	//out.println("debug> id : " + id + "<br>");
	
	PersonDao personDao = new PersonDao(MyBatisConnectionFactory.getSqlSessionFactory());
	Person person = new Person();
	
	person = personDao.selectById(id);
	
	//out.println("debug> name : " + person.getName() + "<br>");
%>

<%!
	public String isSelectedMale(String str) {
		if (str.equals("남자"))
			return " selected";
		else
			return "";
	}

	public String isSelectedFemale(String str) {
		if (str.equals("여자"))
			return " selected";
		else
			return "";
	}
%>

<script type="text/javascript" src="./js/script.js"></script>

<a href=personServlet.do>[list]</a> <a href=insert_form.html>[insert]</a><br>
---------------------------------<br>

<form method="post" name="writeform" action="update_pro.jsp" onsubmit="return writeSave()">
<input type="hidden" name="id" value="<%=person.getId()%>">
	<table>
		<tr>
			<td colspan=2><b>@ Update</b></td>
		</tr>
		<tr>
			<td align="right">이름 :</td>
			<td>
				<input type="text" size="10" maxlength="10" name="name" value="<%=person.getName()%>">
			</td>
		</tr>
		<tr>
			<td align="right">성 별 :</td>
			<td>
				<select name="sex">
					<option value="남자"<%=isSelectedMale(person.getSex())%>>남자</option>
					<option value="여자"<%=isSelectedFemale(person.getSex())%>>여자</option>
				</select>
         	</td>
		</tr>
		<tr>
			<td align="right">나 이 :</td>
			<td>
				<input type="text" size="3" maxlength="3" name="age" value="<%=person.getAge()%>">
         	</td>
		</tr>	
		<tr>
			<td>
			</td>
		</tr>		
		<tr>
		    <td colspan=2 align="center"> 
      			<input type="submit" value="수정" onclick="document.location.href='update_pro.jsp%>'">
			</td>
		</tr>
	</table>
</form>
