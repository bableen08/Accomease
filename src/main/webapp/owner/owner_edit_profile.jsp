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
<title>Edit Profile — AccomEase</title>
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

	<div class="main-content" style="max-width:520px;">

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

		<span class="eyebrow">ACCOUNT SETTINGS</span>
		<h1 style="margin-bottom:28px;">Hello <%=o.getName() %>, edit your profile</h1>

		<div class="form-shell" style="margin:0;">

			<p class="subtitle" style="margin-bottom:20px;">Email: <strong><%=o.getEmail() %></strong> (cannot be changed)</p>

			<form method="post" action="/AC/OwnerEditProfile" novalidate="novalidate" class="needs-validation">

				<div class="form-group">
					<label class="form-label">Name</label>
					<input type="text" name="name" required="required" class="form-control" value="<%=o.getName() %>" onkeyup="checkAlpha(event)">
				</div>

				<div class="form-group">
					<label class="form-label">Phone</label>
					<input type="text" name="phone" required="required" class="form-control" value="<%=o.getPhone() %>" onkeyup="checkDigit(event)" maxlength="10">
				</div>

				<div class="form-group">
					<label class="form-label">Password</label>
					<input type="password" name="password" required="required" class="form-control" value="<%=o.getPassword() %>">
				</div>

				<div class="form-group">
					<label class="form-label">City</label>
					<input type="text" name="city" required="required" class="form-control" value="<%=o.getCity() %>" onkeyup="checkAlpha(event)">
				</div>

				<button type="submit" class="btn btn-primary btn-block">Save Changes</button>

			</form>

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