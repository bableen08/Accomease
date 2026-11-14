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
<title>All Feedbacks — AccomEase</title>
<%@include file="/common/common_css.html"%>

<style>
.fb-card{
	background:var(--card);
	border:1px solid var(--border);
	border-radius:16px;
	box-shadow:var(--shadow-sm);
	padding:20px;
	width:240px;
	display:flex;
	flex-direction:column;
	gap:8px;
	transition:transform 0.15s ease, box-shadow 0.15s ease;
}
.fb-card:hover{ transform:translateY(-3px); box-shadow:var(--shadow-md); }
.fb-stars{ color:var(--amber-500); font-size:1.1rem; letter-spacing:2px; }
.fb-remark{ color:var(--ink); font-size:0.92rem; flex:1; }
.fb-name{ color:var(--ink-soft); font-size:0.82rem; font-style:italic; }
</style>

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
     ArrayList<Feedback>feedbackList=dao.allFeedbacks();
%>

<div class="page-shell">

	<!-- Header div -->
	<%@include file="/admin/admin_header.html"%>

	<div class="main-content">

		<span class="eyebrow">USER VOICES</span>
		<h1 style="margin-bottom:8px;">All Feedbacks</h1>

		<%
		if(feedbackList.size()>0)
		{
			int totalfeedbacks=feedbackList.size();
		%>

		<p style="margin-bottom:24px;"><%=totalfeedbacks %> feedback(s) received so far</p>

		<form method="post" action="/AC/DeleteFeedback">

			<div style="display:flex; flex-wrap:wrap; gap:20px;">

				<%
					String star="";

				      for(Feedback f :feedbackList)
				      {
				    	  if(f.getRating()==1) { star="&#9733;"; }
				    	  if(f.getRating()==2) { star="&#9733;&#9733;"; }
				          if(f.getRating()==3) { star="&#9733;&#9733;&#9733;"; }
				          if(f.getRating()==4) { star="&#9733;&#9733;&#9733;&#9733;"; }
				          if(f.getRating()==5) { star="&#9733;&#9733;&#9733;&#9733;&#9733;"; }
				%>
				<div class="fb-card">

					<div style="display:flex; justify-content:space-between; align-items:center;">
						<span class="fb-stars"><%=star%></span>
						<input type="checkbox" class="form-check-input" name="chk" value="<%=f.getId()%>">
					</div>

					<p class="fb-remark">"<%=f.getRemark() %>"</p>

					<p class="fb-name">— <%=f.getName() %></p>

				</div>
				<%} %>

			</div>

			<div style="margin-top:24px; text-align:center;">
				<button class="btn btn-danger"><i class="fa-solid fa-trash"></i> Delete Selected</button>
			</div>

		</form>

		<%} else { %>
		<div class="empty-state">
			<i class="fa-solid fa-comment-dots" style="font-size:2rem; color:var(--teal-500);"></i>
			<h3>No Feedbacks Available</h3>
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
