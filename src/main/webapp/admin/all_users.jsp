<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	<%@page import="java.util.*" %>
<%@page import="ac.dao.*" %>
<%@page import="ac.beans.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>All Users — AccomEase</title>
<%@include file="/common/common_css.html"%>

</head>
<body>

<!-- //session creation — was missing before, added for security -->
<%
	String emailId = (String)session.getAttribute("sessionEmail");
	String role = (String)session.getAttribute("role");
	if(emailId==null)
	{
		RequestDispatcher rd= request.getRequestDispatcher("/admin/admin_login.jsp");
		request.setAttribute("errorMessage","UNAUTHORISED ACCESS");
		rd.forward(request,response);
	}
	else
	{
		if(!role.equals("admin"))
		{
			RequestDispatcher rd= request.getRequestDispatcher("/jsp/home.jsp");
			request.setAttribute("errorMessage","UNAUTHORISED ACCESS FOR THIS TASK");
			rd.forward(request,response);
		}
		else{

  AdminDao dao=new AdminDao();
  ArrayList<User>UserList=dao.allUsers();
%>

<div class="page-shell">

	<!-- Header div -->
	<%@include file="/admin/admin_header.html"%>

	<div class="main-content">

		<span class="eyebrow">REGISTERED USERS</span>
		<h1 style="margin-bottom:8px;">All Users</h1>

		<% if (UserList.size()>0) {
			int totalUsers=UserList.size();
		%>

		<p style="margin-bottom:24px;"><%=totalUsers %> user(s) registered so far</p>

		<div class="ae-table-wrap">
		<table class="ae-table">
			<thead>
				<tr>
					<th>Name</th>
					<th>Email</th>
					<th>Phone</th>
				</tr>
			</thead>
			<tbody>
				<%
				      for(User u :UserList)
				      {
				    	  %>
				    	  <tr>
				    	  <td><%=u.getName()%></td>
				    	  <td><%=u.getEmail()%></td>
				    	  <td><%=u.getPhone()%></td>
				    	  </tr>
				     <%} %>
			</tbody>
		</table>
		</div>

		<%} else { %>
		<div class="empty-state">
			<i class="fa-regular fa-user" style="font-size:2rem; color:var(--teal-500);"></i>
			<h3>No user details available</h3>
		</div>
		<%} %>

	</div>

	<%@include file="/common/footer.html"%>

</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI"
		crossorigin="anonymous"></script>
<script src="/AC/lib/bootstrap.bundle.min.js"></script>
<script src="/AC/lib/sweetalert2.all.min.js"></script>
		<script src="/AC/javascript/custom_validation.js"></script>
<%}} %>

</body>
</html>
