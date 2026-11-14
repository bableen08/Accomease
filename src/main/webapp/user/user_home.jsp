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
	RequestDispatcher rd= request.getRequestDispatcher("/user/user_login.jsp");
	request.setAttribute("errorMessage","UNAUTHORISED ACCESS");
	rd.forward(request,response);
}
else
{
	/* student logout code */
	if(!role.equals("user"))
	{
		RequestDispatcher rd= request.getRequestDispatcher("/jsp/home.jsp");
		request.setAttribute("errorMessage","UNAUTHORISED ACCESS FOR THIS TASK");
		rd.forward(request,response);
	}
	else{
	
	UserDao dao=new UserDao();
	User u=dao.viewProfile(emailId);
//else closes at the end of script tag
%>

<div class="page-shell">

	<!-- Header div -->
	<%@include file="/user/user_header1.html"%>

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
		<h1 style="margin-bottom:32px;">Welcome, <%=u.getName() %></h1>

		<div class="ae-card" style="max-width:480px; padding:32px;">

			<div style="display:flex; align-items:center; gap:16px; margin-bottom:24px;">
				<div style="width:56px; height:56px; border-radius:50%; background:var(--teal-100); display:flex; align-items:center; justify-content:center;">
					<i class="fa-regular fa-user" style="font-size:1.4rem; color:var(--teal-700);"></i>
				</div>
				<div>
					<h3 style="margin-bottom:2px;"><%=u.getName() %></h3>
					<span class="eyebrow" style="color:var(--ink-soft);">USER ACCOUNT</span>
				</div>
			</div>

			<div style="border-top:1px dashed var(--border); padding-top:18px;">
				<p style="display:flex; justify-content:space-between; margin:0 0 12px;">
					<span style="color:var(--ink-soft);">Email</span>
					<strong><%=u.getEmail() %></strong>
				</p>
				<p style="display:flex; justify-content:space-between; margin:0;">
					<span style="color:var(--ink-soft);">Phone</span>
					<strong><%=u.getPhone() %></strong>
				</p>
			</div>

			<a href="/AC/user/user_edit_profile.jsp" class="btn btn-outline btn-block" style="margin-top:24px;">Edit Profile</a>

		</div>

		
	</div>

	<%@include file="/common/footer.html"%>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
	integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI"
	crossorigin="anonymous"></script>
	<script src="/AC/lib/bootstrap.bundle.min.js"></script>
<script src="/AC/lib/sweetalert2.all.min.js"></script>
<script src="/AC/javascript/custom_validation.js"></script>

<%}} %>
</body>
</html>
