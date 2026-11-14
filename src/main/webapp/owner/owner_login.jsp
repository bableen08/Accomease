<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Owner Login — AccomEase</title>
<%@include file="/common/common_css.html"%>
</head>
<body>

<div class="page-shell">

	<!-- Header div -->
	<%@include file="/common/header.jsp"%>

	<div class="main-content" style="display:flex; align-items:center; justify-content:center; min-height:70vh;">

		<div class="form-shell">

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

			<span class="eyebrow" style="display:block; text-align:center; margin-bottom:6px;">OWNER LOGIN</span>
			<h2>Welcome Back</h2>
			<p class="subtitle">Log in to manage your listed accommodations</p>

			<form method="post" action="/AC/OwnerLogin" novalidate="novalidate" class="needs-validation">

				<div class="form-group">
					<label class="form-label">Email Address</label>
					<input type="email" name="email" required class="form-control" placeholder="Enter your email">
					<div class="invalid-feedback">Email is required</div>
				</div>

				<div class="form-group">
					<label class="form-label">Password</label>
					<input type="password" required name="password" class="form-control" placeholder="Enter your password">
					<div class="invalid-feedback">Password is required</div>
				</div>

				<button type="submit" class="btn btn-primary btn-block">Login</button>

				<p style="text-align:center; margin-top:18px; font-size:0.9rem; color:var(--ink-soft);">
					New owner? <a href="/AC/owner/owner_registration.jsp">List your property</a>
				</p>

			</form>

		</div>

	</div>

	<%@include file="/common/footer.html"%>

</div>

<script src="/AC/lib/bootstrap.bundle.min.js"></script>
<script src="/AC/lib/sweetalert2.all.min.js"></script>
<script src="/AC/javascript/custom_validation.js"></script>

</body>
</html>