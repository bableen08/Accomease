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
<title>Feedback — AccomEase</title>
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

	<div class="main-content" style="max-width:600px;">

		<%
		String msg =(String)request.getAttribute("successMsg");
		if(msg!=null)
		{
		%>
		<div class="ae-alert ae-alert-success">
			<strong><%=msg %></strong>
			<button type="button" onclick="this.parentElement.style.display='none'">&times;</button>
		</div>
		<%} %>

		<span class="eyebrow">WE'D LOVE TO HEAR FROM YOU</span>
		<h1 style="margin-bottom:8px;">Share Your Feedback</h1>
		<p style="margin-bottom:28px;">Your feedback helps us improve our services and experience for everyone.</p>

		<div class="form-shell" style="margin:0;">

			<form method="post" action="/AC/UserFeedback" novalidate="novalidate" class="needs-validation">

				<div class="form-group">
					<label class="form-label">Name</label>
					<div class="input-group">
						<span class="input-group-text"><i class="fa-regular fa-user"></i></span>
						<input type="text" required name="name" class="form-control"
							value="<%=u.getName() %>" readonly="readonly">
					</div>
				</div>

				<div class="form-group">
					<label class="form-label">Email</label>
					<div class="input-group">
						<span class="input-group-text"><i class="fa-regular fa-envelope"></i></span>
						<input type="email" required name="email" class="form-control"
							value="<%=u.getEmail() %>" readonly="readonly">
					</div>
				</div>

				<div class="form-group">
					<label class="form-label">Your Feedback</label>
					<div class="input-group">
						<span class="input-group-text"><i class="fa-solid fa-book-open"></i></span>
						<textarea required class="form-control" name="remark"
							placeholder="Write Your Valuable Feedback Here"></textarea>
					</div>
				</div>

				<div class="form-group">
					<label class="form-label">Rating</label>
					<select name="rating" class="form-select" required="required">
						<option value="" disabled selected>Give a rating</option>
						<option value="2">★★</option>
						<option value="3">★★★</option>
						<option value="4">★★★★</option>
						<option value="5">★★★★★</option>
					</select>
				</div>

				<button type="submit" class="btn btn-primary btn-block">Submit Feedback</button>

			</form>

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
