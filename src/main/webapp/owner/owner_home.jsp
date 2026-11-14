<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	<%@page import ="ac.dao.*"%>
<%@page import ="ac.beans.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<%
response.setHeader("Cache-Control","no-cache,no-store,must-revalidate");
response.setHeader("Pragma","no-cache");
response.setDateHeader ("Expires", 0);
%>
<title>My Account — AccomEase</title>
<%@include file="/common/common_css.html"%>

</head>
<body>

<!-- //session creation -->

<%

  String emailId = (String)session.getAttribute("sessionEmail");
  String role = (String)session.getAttribute("role");
if(emailId==null)
{
	RequestDispatcher rd= request.getRequestDispatcher("/owner/owner_login.jsp");
	request.setAttribute("errorMessage","UNAUTHORISED ACCESS");
	rd.forward(request,response);
}
else
{

	if(!role.equals("owner"))
	{
		RequestDispatcher rd= request.getRequestDispatcher("/jsp/home.jsp");
		request.setAttribute("errorMessage","UNAUTHORISED ACCESS FOR THIS TASK");
		rd.forward(request,response);
	}
	else{
	
	OwnerDao dao=new OwnerDao();
	Owner o=dao.viewProfile(emailId);
%>

<div class="page-shell">

	<!-- Header div -->
	<%@include file="/owner/owner_header1.html"%>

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

		<span class="eyebrow">MY ACCOUNT</span>
		<h1 style="margin-bottom:32px;">Welcome, <%=o.getName() %></h1>

		<div class="ae-card" style="max-width:480px; padding:32px;">

			<div style="display:flex; align-items:center; gap:16px; margin-bottom:24px;">
				<div style="width:56px; height:56px; border-radius:50%; background:var(--teal-100); display:flex; align-items:center; justify-content:center;">
					<i class="fa-solid fa-house-chimney" style="font-size:1.3rem; color:var(--teal-700);"></i>
				</div>
				<div>
					<h3 style="margin-bottom:2px;"><%=o.getName() %></h3>
					<span class="eyebrow" style="color:var(--ink-soft);">OWNER ACCOUNT</span>
				</div>
			</div>

			<div style="border-top:1px dashed var(--border); padding-top:18px;">
				<p style="display:flex; justify-content:space-between; margin:0 0 12px;">
					<span style="color:var(--ink-soft);">Email</span>
					<strong><%=o.getEmail() %></strong>
				</p>
				<p style="display:flex; justify-content:space-between; margin:0 0 12px;">
					<span style="color:var(--ink-soft);">Phone</span>
					<strong><%=o.getPhone() %></strong>
				</p>
				<p style="display:flex; justify-content:space-between; margin:0;">
					<span style="color:var(--ink-soft);">City</span>
					<strong><%=o.getCity() %></strong>
				</p>
			</div>

			<a href="/AC/owner/owner_edit_profile.jsp" class="btn btn-outline btn-block" style="margin-top:24px;">Edit Profile</a>

		</div>

		<div class="card-grid" style="margin-top:40px;">

			<div class="ae-card" style="padding:24px;">
				<i class="fa-solid fa-plus-circle" style="font-size:1.4rem; color:var(--teal-700);"></i>
				<h3 style="margin-top:10px;">Add Accommodation</h3>
				<p>List a new hostel or PG for people to find.</p>
				<a href="/AC/owner/hostel_pg.jsp" class="btn btn-sm btn-primary">Add Now</a>
			</div>

			<div class="ae-card" style="padding:24px;">
				<i class="fa-solid fa-building" style="font-size:1.4rem; color:var(--teal-700);"></i>
				<h3 style="margin-top:10px;">View Accommodations</h3>
				<p>See and manage everything you've listed so far.</p>
				<a href="/AC/owner/view_accomdation.jsp" class="btn btn-sm btn-primary">View All</a>
			</div>

		</div>

	</div>

	<%@include file="/common/footer.html"%>

</div>

<script src="/AC/lib/bootstrap.bundle.min.js"></script>
<script src="/AC/lib/sweetalert2.all.min.js"></script>
<script src="/AC/javascript/custom_validation.js"></script>
<%}} %>

</body>
</html>