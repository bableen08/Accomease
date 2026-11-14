<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>

<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Contact Us — AccomEase</title>
<%@include file="/common/common_css.html"%>
</head>
<body>

<div class="page-shell">

	<%@include file="/common/header.jsp"%>

	<section class="ae-hero" style="padding:60px 24px 90px;">
		<span class="eyebrow">GET IN TOUCH</span>
		<h1>Feel Free to Reach Us</h1>
		<p class="lead">Have a question about a listing, or want to report an issue? Send us a message and we'll get back to you.</p>
	</section>

	<div class="main-content">

		<%
			String msg = (String) request.getAttribute("successMsg");
			if (msg != null) {
		%>
		<div class="ae-alert ae-alert-success" style="max-width:700px; margin:0 auto 24px;">
			<strong><%=msg %></strong>
			<button type="button" onclick="this.parentElement.style.display='none'">&times;</button>
		</div>
		<% } %>

		<div class="ae-card" style="max-width:800px; margin:0 auto; padding:40px; display:flex; gap:36px; flex-wrap:wrap;">

			<div style="flex:1; min-width:240px;">
				<img src="/AC/images/pexels-mikhail-nilov-7682337.jpg" alt="Contact AccomEase"
					style="width:100%; border-radius:16px; background:var(--teal-100); min-height:260px; object-fit:cover;">
			</div>

			<div style="flex:1.2; min-width:260px;">
				<form method="post" action="/AC/ContactUs" novalidate="novalidate" class="needs-validation">

					<div class="form-group">
						<label for="name" class="form-label">Name</label>
						<input type="text" class="form-control" id="name"
							placeholder="Enter your name" required="required" onkeyup="checkAlpha(event)" name="name">
						<div class="invalid-feedback">Name is required</div>
					</div>

					<div class="form-group">
						<label for="phone" class="form-label">Phone Number</label>
						<input type="text" class="form-control" id="phone"
							placeholder="Enter your phone number" required="required" onkeyup="checkDigit(event)" name="phone" maxlength="10">
						<div class="invalid-feedback">Phone number is required</div>
					</div>

					<div class="form-group">
						<label for="email" class="form-label">Email Address</label>
						<input type="email" class="form-control" id="email"
							placeholder="name@example.com" required="required" name="email">
						<div class="invalid-feedback">Email is required</div>
					</div>

					<div class="form-group">
						<label for="question" class="form-label">Question</label>
						<textarea class="form-control" id="question" rows="3"
							placeholder="Enter your complaint or query" required="required" name="question"></textarea>
						<div class="invalid-feedback">Question is required</div>
					</div>

					<button type="submit" class="btn btn-primary btn-block">Submit</button>
				</form>
			</div>

		</div>

	</div>

	<%@include file="/common/footer.html"%>

</div>

<script src="/AC/lib/bootstrap.bundle.min.js"></script>
<script src="/AC/lib/sweetalert2.all.min.js"></script>
<script src="/AC/javascript/custom_validation.js"></script>

</body>
</html>