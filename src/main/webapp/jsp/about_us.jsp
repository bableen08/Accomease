<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>About Us — AccomEase</title>
<%@include file="/common/common_css.html"%>
</head>
<body>

<div class="page-shell">

<%@include file="/common/header.jsp"%>
	<!-- Page intro banner -->
	<section class="ae-hero" style="padding:70px 24px 90px;">
		<span class="eyebrow">ABOUT ACCOMEASE</span>
		<h1>Built so no one has to search for a stay the hard way.</h1>
		<p class="lead">We started AccomEase after seeing too many students and new employees struggle to find a trustworthy hostel or PG — endless calls to brokers, no real photos, no clear pricing.</p>
	</section>

	<div class="main-content">

		<!-- Our Story -->
		<div class="ae-card" style="padding:44px; display:flex; gap:40px; flex-wrap:wrap; align-items:center; margin-bottom:50px;">
			<div style="flex:1; min-width:260px;">
				<img src="/AC/images/WhatsApp Image 2026-09-24 at 1.26.29 PM.jpeg" alt="AccomEase team"
					style="width:100%; height:320px; object-fit:cover; border-radius:16px; background:var(--teal-100);">
			</div>
			<div style="flex:1; min-width:260px;">
				<span class="eyebrow">OUR STORY</span>
				<h2 style="margin-top:8px;">From a frustrating search to a simple platform.</h2>
				<p>AccomEase began as a small idea: what if finding a hostel or PG felt as easy as searching for a product online? Today, we connect verified property owners directly with people looking for a place to stay — cutting out brokers, guesswork, and outdated listings.</p>
			</div>
		</div>

		<!-- Mission / Vision / Values -->
		<div class="section-title">
			<span class="eyebrow">WHAT WE STAND FOR</span>
			<h2>Our Mission &amp; Values</h2>
		</div>

		<div style="display:flex; flex-wrap:wrap; justify-content:center; gap:24px; margin-bottom:60px;">

			<div class="ae-card" style="padding:28px; text-align:center; width:320px; flex:0 1 320px;">
				<div class="tag-pill" style="margin-bottom:14px;">Mission</div>
				<h3>Make moving-in stress-free</h3>
				<p>Give every student and working professional a fast, transparent way to find verified accommodation near their college or office.</p>
			</div>

			<div class="ae-card" style="padding:28px; text-align:center; width:320px; flex:0 1 320px;">
				<div class="tag-pill" style="margin-bottom:14px;">Vision</div>
				<h3>A trusted stay, one search away</h3>
				<p>To become the first place anyone thinks of when relocating for study or work — in every city we serve.</p>
			</div>

			<div class="ae-card" style="padding:28px; text-align:center; width:320px; flex:0 1 320px;">
				<div class="tag-pill" style="margin-bottom:14px;">Values</div>
				<h3>Transparency over everything</h3>
				<p>Real listings from real owners. No hidden charges, no fake photos, no brokers standing in between.</p>
			</div>

		</div>

		<!-- Stats strip -->
		<div class="ae-card" style="padding:40px; text-align:center; background:var(--teal-900); margin-bottom:60px;">
			<div class="stat-strip" style="margin-top:0;">
				<div class="stat"><b>5+</b><span>Cities Covered</span></div>
				<div class="stat"><b>100%</b><span>Owner Verified</span></div>
				<div class="stat"><b>1,000+</b><span>Rooms Listed</span></div>
				<div class="stat"><b>24/7</b><span>Support</span></div>
			</div>
		</div>

		<!-- Team -->
		<div class="section-title">
			<span class="eyebrow">THE PEOPLE BEHIND IT</span>
			<h2>Meet the Team</h2>
		</div>

		<div style="display:flex; flex-wrap:wrap; justify-content:center; gap:24px;">

			<div class="ae-card" style="padding:24px; text-align:center; width:260px; flex:0 1 260px;">
				<img src="/AC/images/WhatsApp Image 2026-09-24 at 1.23.01 PM.jpeg" alt="Founder"
					style="width:110px; height:110px; border-radius:50%; object-fit:cover; background:var(--teal-100); margin-bottom:14px;">
				<h3 style="margin-bottom:2px;">Founder &amp; CEO</h3>
				<p class="eyebrow" style="color:var(--ink-soft);">Product &amp; Strategy</p>
			</div>

			<div class="ae-card" style="padding:24px; text-align:center; width:260px; flex:0 1 260px;">
				<img src="/AC/images/WhatsApp Image 2026-09-24 at 1.23.01 PM.jpeg" alt="Operations Lead"
					style="width:110px; height:110px; border-radius:50%; object-fit:cover; background:var(--teal-100); margin-bottom:14px;">
				<h3 style="margin-bottom:2px;">Operations Lead</h3>
				<p class="eyebrow" style="color:var(--ink-soft);">Owner Onboarding</p>
			</div>

			<div class="ae-card" style="padding:24px; text-align:center; width:260px; flex:0 1 260px;">
				<img src="/AC/images/WhatsApp Image 2026-09-24 at 1.23.01 PM.jpeg" alt="Tech Lead"
					style="width:110px; height:110px; border-radius:50%; object-fit:cover; background:var(--teal-100); margin-bottom:14px;">
				<h3 style="margin-bottom:2px;">Tech Lead</h3>
				<p class="eyebrow" style="color:var(--ink-soft);">Platform &amp; Support</p>
			</div>

		</div>

		<!-- CTA -->
		<div class="ae-card" style="padding:44px; text-align:center; margin-top:60px;">
			<h2>Ready to find your next stay?</h2>
			<p style="max-width:480px; margin:0 auto 20px;">Search verified hostels and PGs in your city in under a minute.</p>
			<a href="/AC/user/user_search.jsp" class="btn btn-primary">Search Accommodation</a>
		</div>

	</div>

	<%@include file="/common/footer.html"%>

</div>

<script src="/AC/lib/bootstrap.bundle.min.js"></script>
<script src="/AC/lib/sweetalert2.all.min.js"></script>
<script src="/AC/javascript/custom_validation.js"></script>

</body>
</html>