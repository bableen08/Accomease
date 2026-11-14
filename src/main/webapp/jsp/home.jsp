<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>AccomEase — Find Hostels &amp; PGs Near You</title>

<%@include file="/common/common_css.html"%>

</head>
<body>

<div class="page-shell">

	<%@include file="/common/header.jsp"%>

	<%
		String logoutFlag = request.getParameter("logout");
		if (logoutFlag != null && logoutFlag.equals("success")) {
	%>
	<div class="ae-alert ae-alert-success" style="max-width:500px; margin:20px auto 0;">
		<strong>You have been logged out successfully.</strong>
		<button type="button" onclick="this.parentElement.style.display='none'">&times;</button>
	</div>
	<% } %>

	<!-- HERO -->
	<section class="ae-hero">
		<span class="eyebrow">HOSTELS &amp; PGs, VERIFIED</span>
		<h1>Find a place that feels like home — near your college or office.</h1>
		<p class="lead">AccomEase connects you with verified hostels and PGs in your city, listed directly by owners. Search by city and type, compare, and move in without the runaround.</p>

		<div class="ae-hero-actions">
			<a href="/AC/user/user_search.jsp" class="btn btn-accent">Search Accommodation</a>
			<a href="/AC/owner/owner_registration.jsp" class="btn btn-outline" style="background:rgba(255,255,255,0.06); color:#fff; border-color:rgba(255,255,255,0.4);">List Your Property</a>
		</div>

		<div class="stat-strip">
			<div class="stat"><b>5+</b><span>Cities Covered</span></div>
			<div class="stat"><b>100%</b><span>Owner Verified</span></div>
			<div class="stat"><b>24/7</b><span>Support</span></div>
		</div>
	</section>

	<div class="main-content">

		<!-- Features Section -->
		<div class="section-title">
			<span class="eyebrow">WHY ACCOMEASE</span>
			<h2>Everything you need to decide fast</h2>
		</div>

		<!-- Centered flex row instead of full-width grid -->
		<div style="display:flex; justify-content:center; flex-wrap:wrap; gap:24px; margin-bottom:60px;">

			<div class="ae-card" style="padding:28px; text-align:center; width:280px;">
				<img src="/AC/images/pexels-arindam-chowdhury-749288-33596159 (2).jpg" alt="Find nearby accommodation"
					style="width:96px; height:96px; margin-bottom:16px; object-fit:cover; border-radius:50%; border:2px solid var(--teal-100);">
				<h3>Find Nearby Accommodation</h3>
				<p>Quickly search nearby hostels and PGs in your city with one click.</p>
			</div>

			<div class="ae-card" style="padding:28px; text-align:center; width:280px;">
				<img src="/AC/images/pexels-karola-g-4968385.jpg" alt="Compare prices"
					style="width:96px; height:96px; margin-bottom:16px; object-fit:cover; border-radius:50%; border:2px solid var(--teal-100);">
				<h3>Compare Prices</h3>
				<p>Compare room charges across listings and pick what fits your budget.</p>
			</div>

			<div class="ae-card" style="padding:28px; text-align:center; width:280px;">
				<img src="/AC/images/pexels-rdne-7564172.jpg" alt="Verified facilities"
					style="width:96px; height:96px; margin-bottom:16px; object-fit:cover; border-radius:50%; border:2px solid var(--teal-100);">
				<h3>Verified Facilities</h3>
				<p>View details like Wi-Fi, food, parking, laundry, and AC rooms before you decide.</p>
			</div>

		</div>

		<!-- Key Benefits -->
		<section class="ae-card" style="padding:36px; margin-bottom:32px; display:flex; gap:36px; align-items:center; flex-wrap:wrap;">
			<div style="flex:1; min-width:260px;">
				<h2 style="margin-bottom:20px;">Key Benefits</h2>
				<ul style="list-style:none; padding:0; margin:0;">
					<li style="display:flex; gap:10px; margin-bottom:14px; align-items:flex-start;">
						<i class="bi bi-check-circle-fill" style="color:var(--success); margin-top:3px;"></i>
						<span><strong>Quick Access:</strong> Save time by finding nearby stays instantly.</span>
					</li>
					<li style="display:flex; gap:10px; margin-bottom:14px; align-items:flex-start;">
						<i class="bi bi-check-circle-fill" style="color:var(--success); margin-top:3px;"></i>
						<span><strong>User-Friendly:</strong> Compare prices and facilities easily, side by side.</span>
					</li>
					<li style="display:flex; gap:10px; align-items:flex-start;">
						<i class="bi bi-check-circle-fill" style="color:var(--success); margin-top:3px;"></i>
						<span><strong>Community Focused:</strong> Access detailed accommodation information in one place.</span>
					</li>
				</ul>
			</div>
			<div style="flex:0 0 220px;">
				<img src="/AC/images/pexels-gustavo-fring-5621970.jpg" alt="Key benefits" style="width:100%; aspect-ratio:1/1; object-fit:cover; border-radius:16px; background:var(--teal-100); display:block;">
			</div>
		</section>

		<!-- Platform Highlights -->
		<section class="ae-card" style="padding:36px; margin-bottom:32px; display:flex; gap:36px; align-items:center; flex-wrap:wrap;">
			<div style="flex:1; min-width:260px;">
				<h2 style="margin-bottom:20px;">Platform Highlights</h2>
				<ul style="list-style:none; padding:0; margin:0;">
					<li style="display:flex; gap:10px; margin-bottom:14px; align-items:flex-start;">
						<i class="bi bi-browser-chrome" style="color:var(--teal-500); margin-top:3px;"></i>
						<span><strong>No App Required:</strong> Use directly via browser, no downloads needed.</span>
					</li>
					<li style="display:flex; gap:10px; margin-bottom:14px; align-items:flex-start;">
						<i class="bi bi-graph-up-arrow" style="color:var(--teal-500); margin-top:3px;"></i>
						<span><strong>Real-Time Availability:</strong> Check room availability instantly.</span>
					</li>
					<li style="display:flex; gap:10px; align-items:flex-start;">
						<i class="bi bi-geo-alt-fill" style="color:var(--teal-500); margin-top:3px;"></i>
						<span><strong>Location-Based Matching:</strong> Find a stay closest to you in seconds.</span>
					</li>
				</ul>
			</div>
			<div style="flex:0 0 220px;">
				<img src="/AC/images/pexels-pixabay-38271 (1).jpg" alt="Platform highlights" style="width:100%; aspect-ratio:1/1; object-fit:cover; border-radius:16px; background:var(--teal-100); display:block;">
			</div>
		</section>

		<!-- What Makes Us Different -->
		<section class="ae-card" style="padding:36px; margin-bottom:50px; display:flex; gap:36px; align-items:center; flex-wrap:wrap;">
			<div style="flex:1; min-width:260px;">
				<h2 style="margin-bottom:20px;">What Makes Us Different?</h2>
				<ul style="list-style:none; padding:0; margin:0;">
					<li style="display:flex; gap:10px; margin-bottom:14px; align-items:flex-start;">
						<i class="bi bi-people-fill" style="color:var(--amber-600); margin-top:3px;"></i>
						<span><strong>Real Owners, Real Replies:</strong> Connect directly with the property owner.</span>
					</li>
					<li style="display:flex; gap:10px; margin-bottom:14px; align-items:flex-start;">
						<i class="bi bi-lightning-charge-fill" style="color:var(--amber-600); margin-top:3px;"></i>
						<span><strong>No Brokers:</strong> No middlemen, no hidden brokerage fees.</span>
					</li>
					<li style="display:flex; gap:10px; align-items:flex-start;">
						<i class="bi bi-check2-circle" style="color:var(--amber-600); margin-top:3px;"></i>
						<span><strong>No Confusion:</strong> Simple, fast, and user-friendly interface.</span>
					</li>
				</ul>
			</div>
			<div style="flex:0 0 220px;">
				<img src="/AC/images/pexels-ivan-s-8117463.jpg" alt="What makes us different" style="width:100%; aspect-ratio:1/1; object-fit:cover; border-radius:16px; background:var(--teal-100); display:block;">
			</div>
		</section>

		<!-- Sample listing preview -->
		<div class="ae-card" style="padding:44px; display:flex; gap:40px; flex-wrap:wrap; align-items:center; justify-content:space-between; margin-bottom:50px;">
			<div style="flex:1; min-width:260px;">
				<span class="eyebrow">A SAMPLE LISTING</span>
				<h2 style="margin-top:8px;">Room-level detail, not just a photo.</h2>
				<p>Every listing shows exact room type, charges, and facilities — down to whether the room is AC or Non-AC. No guessing, no surprise costs after you arrive.</p>
				<a href="/AC/user/user_search.jsp" class="btn btn-primary" style="margin-top:8px;">Search Accommodation</a>
			</div>
			<div style="flex:1; min-width:260px;">
				<div class="tag-card" style="max-width:320px; margin:0 auto;">
					<div class="tag-num">RM · 204</div>
					<img class="tag-img" src="/AC/images/pexels-chrislyn-dsouza-424969149-34496701.jpg" alt="Sample room">
					<div class="tag-body">
						<h3>AC 2-Seater Room</h3>
						<div class="tag-meta">
							<span class="tag-pill">Wi-Fi</span>
							<span class="tag-pill">Laundry</span>
							<span class="tag-pill">Meals</span>
						</div>
					</div>
					<div class="tag-footer">
						<span class="eyebrow" style="color:var(--teal-700);">₹6,000/mo</span>
						<a href="/AC/user/user_search.jsp" class="btn btn-sm btn-primary">View</a>
					</div>
				</div>
			</div>
		</div>

		<!-- Call to Action -->
		<div class="ae-card" style="padding:44px; text-align:center;">
			<h2>Start your search today</h2>
			<p style="max-width:460px; margin:0 auto 20px;">Verified hostels and PGs, listed directly by owners near you.</p>
			<a href="/AC/user/user_search.jsp" class="btn btn-accent">Search Accommodation</a>
		</div>

	</div>

	<%@include file="/common/footer.html"%>

</div>

<script src="/AC/lib/bootstrap.bundle.min.js"></script>
<script src="/AC/lib/sweetalert2.all.min.js"></script>
<script src="/AC/javascript/custom_validation.js"></script>

</body>
</html>