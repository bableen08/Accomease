<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Admin Dashboard — AccomEase</title>
<%@include file="/common/common_css.html"%>

</head>
<body>
<!-- //session creation -->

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
//else closes at the end of script tag
%>

<div class="page-shell">

	<!-- Header div -->
	<%@include file="/admin/admin_header.html"%>

	<div class="main-content">

		<%
		String msg=(String)request.getAttribute("errorMessage");
		if(msg!=null)
		{
		%>
		<div class="ae-alert ae-alert-danger">
			<strong><%=msg %></strong>
			<button type="button" onclick="this.parentElement.style.display='none'">&times;</button>
		</div>
		<%} %>

		<span class="eyebrow">ADMIN DASHBOARD</span>
		<h1 style="margin-bottom:6px;">Welcome, Admin</h1>
		<p style="margin-bottom:32px;">Logged in as <strong><%=emailId %></strong></p>

		<div class="card-grid">

			<div class="ae-card" style="padding:26px;">
				<i class="fa-solid fa-address-book" style="font-size:1.5rem; color:var(--teal-700);"></i>
				<h3 style="margin-top:12px;">Contacts</h3>
				<p>View and manage messages submitted through Contact Us.</p>
				<a href="/AC/admin/all_contacts.jsp" class="btn btn-sm btn-primary">View Contacts</a>
			</div>

			<div class="ae-card" style="padding:26px;">
				<i class="fa-solid fa-comment-dots" style="font-size:1.5rem; color:var(--teal-700);"></i>
				<h3 style="margin-top:12px;">Feedbacks</h3>
				<p>Review feedback and ratings submitted by users.</p>
				<a href="/AC/admin/all_feedbacks.jsp" class="btn btn-sm btn-primary">View Feedbacks</a>
			</div>

			<div class="ae-card" style="padding:26px;">
				<i class="fa-solid fa-house-chimney" style="font-size:1.5rem; color:var(--teal-700);"></i>
				<h3 style="margin-top:12px;">Owners</h3>
				<p>View all property owners registered on AccomEase.</p>
				<a href="/AC/admin/all_owners.jsp" class="btn btn-sm btn-primary">View Owners</a>
			</div>

			<div class="ae-card" style="padding:26px;">
				<i class="fa-regular fa-user" style="font-size:1.5rem; color:var(--teal-700);"></i>
				<h3 style="margin-top:12px;">Users</h3>
				<p>View all users registered on AccomEase.</p>
				<a href="/AC/admin/all_users.jsp" class="btn btn-sm btn-primary">View Users</a>
			</div>

		</div>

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
