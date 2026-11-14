<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>

<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Message Sent — AccomEase</title>
<%@include file="/common/common_css.html"%>
</head>
<body>

<div class="page-shell">

	<%@include file="/common/header.jsp"%>

	<div class="main-content" style="display:flex; align-items:center; justify-content:center; min-height:50vh;">

		<div class="ae-card" style="max-width:520px; padding:48px; text-align:center;">
			<!-- IMAGE: small success/checkmark illustration, ~140x140 -->
			<img src="" alt="Message sent"
				style="width:100px; height:100px; margin:0 auto 20px; display:block; background:var(--success-bg); border-radius:50%;">

			<span class="eyebrow">MESSAGE RECEIVED</span>
			<h2 style="margin-top:8px;">Thank You for Contacting Us</h2>
			<p>We've received your message and will get back to you as soon as possible.</p>

			<a href="/AC/jsp/home.jsp" class="btn btn-primary" style="margin-top:12px;">Back to Home</a>
		</div>

	</div>

	<%@include file="/common/footer.html"%>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
	integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI"
	crossorigin="anonymous"></script>
<script src="/AC/javascript/custom_validation.js"></script>

</body>
</html>
