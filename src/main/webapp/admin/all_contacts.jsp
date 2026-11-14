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
<title>All Contacts — AccomEase</title>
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
  ArrayList<Contact>contactList=dao.allContacts();
%>

<div class="page-shell">

	<!-- Header div -->
	<%@include file="/admin/admin_header.html"%>

	<div class="main-content">

		<span class="eyebrow">SUPPORT</span>
		<h1 style="margin-bottom:8px;">All Contact Messages</h1>

		<% if (contactList.size()>0) {
			int totalContacts=contactList.size();
		%>

		<p style="margin-bottom:24px;"><%=totalContacts %> message(s) received so far</p>

		<form method="post" action="/AC/DeleteContact">
		<div class="ae-table-wrap">
		<table class="ae-table">
			<thead>
				<tr>
					<th>Select</th>
					<th>Name</th>
					<th>Email</th>
					<th>Phone</th>
					<th>Question</th>
				</tr>
			</thead>
			<tbody>
				<%
				      for(Contact c :contactList)
				      {
				    	  %>
				    	  <tr>
				    	  <td><input type="checkbox" class="form-check-input" name="chk"
				    	   value="<%=c.getId()%>"></td>

				    	  <td><%=c.getName() %></td>
				    	  <td><%=c.getEmail() %></td>
				    	  <td> <a href="https://wa.me/91<%=c.getPhone()%>?text=Greeting Student" target="_blank"
				    	  style="text-decoration:none; color:var(--success); font-weight:600;">
				    	  <i class="fab fa-whatsapp"></i>
				    	  <%=c.getPhone()%></a></td>
				    	  <td><%=c.getQuestion() %></td>
				    	  </tr>
				     <%} %>
			</tbody>
		</table>
		</div>

		<div style="margin-top:16px; text-align:right;">
			<button class="btn btn-danger"><i class="fa-solid fa-trash"></i> Delete Selected</button>
		</div>

		</form>

		<%} else { %>
		<div class="empty-state">
			<i class="fa-solid fa-address-book" style="font-size:2rem; color:var(--teal-500);"></i>
			<h3>No contact messages yet</h3>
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
