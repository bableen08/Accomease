<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>

<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Owner Registration — AccomEase</title>
<%@include file="/common/common_css.html"%>
</head>
<body>

<div class="page-shell">

	<%@include file="/common/header.jsp"%>

	<section class="ae-hero" style="padding:56px 24px 80px;">
		<span class="eyebrow">LIST YOUR PROPERTY</span>
		<h1>Become an AccomEase Owner</h1>
		<p class="lead">Register your hostel or PG and reach students and professionals actively searching for a stay near you.</p>
	</section>

	<div class="main-content" style="max-width:640px;">

		<%
			String msg = (String) request.getAttribute("successMsg");
			if (msg != null) {
		%>
		<div class="ae-alert ae-alert-success">
			<strong><%=msg %></strong>
			<button type="button" onclick="this.parentElement.style.display='none'">&times;</button>
		</div>
		<% } %>

		<div class="form-shell" style="margin:0 auto;">

			<h2>Owner Registration</h2>
			<p class="subtitle">Takes less than a minute</p>

			<form method="post" action="/AC/OwnerRegistration" novalidate="novalidate" class="needs-validation">

				<div class="form-group">
					<label for="name" class="form-label">Name</label>
					<input type="text" class="form-control" id="name"
						placeholder="Enter your name" required="required" name="name"
						onkeyup="checkAlpha(event)">
					<div class="invalid-feedback">Name is required</div>
				</div>

				<div class="form-group">
					<label for="phone" class="form-label">Phone Number</label>
					<input type="text" class="form-control" id="phone"
						placeholder="Enter your phone number" required="required" name="phone"
						onkeyup="checkDigit(event)" maxlength="10">
					<div class="invalid-feedback">Phone number is required</div>
				</div>

				<div class="form-group">
					<label for="email" class="form-label">Email Address</label>
					<input type="email" class="form-control" id="email"
						placeholder="name@example.com" required="required" name="email">
					<div class="invalid-feedback">Email is required</div>
				</div>

				<div class="form-group">
					<label for="password" class="form-label">Password</label>
					<input type="password" required name="password" id="password"
						class="form-control" placeholder="Enter Password">
					<div class="invalid-feedback">Password is required</div>
				</div>

				<div class="form-group">
					<label for="city" class="form-label">City</label>
					<select required name="city" id="city" class="form-select">
						<option selected disabled value="">Select City</option>
						<option selected disabled value="Lucknow">Lucknow</option>
						<option selected disabled value="Kanpur">Kanpur</option>
						<option selected disabled value="Delhi">Delhi</option>
						<option selected disabled value="Noida">Noida</option>
					</select>
				</div>

				<button type="submit" class="btn btn-primary btn-block">Create Account</button>

				<p style="text-align:center; margin-top:18px; font-size:0.9rem; color:var(--ink-soft);">
					Already registered? <a href="/AC/owner/owner_login.jsp">Log in</a>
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