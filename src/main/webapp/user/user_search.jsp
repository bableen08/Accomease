<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import ="ac.dao.*"%>
<%@page import ="ac.beans.*"%>
<%@page import ="java.util.*"%>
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
<title>Search</title>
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

		<span class="eyebrow">FIND YOUR STAY</span>
		<h1 style="margin-bottom:28px;">Search Hostel / PG</h1>

		<div class="ae-card" style="padding:30px; max-width:640px; margin-bottom:36px;">

			<p style="margin-bottom:18px;">Select your city and the type of accommodation you're looking for.</p>

			<form method="post" action="/AC/Search" novalidate="novalidate" class="needs-validation"
				style="display:flex; gap:14px; flex-wrap:wrap; align-items:end;">

				<div class="form-group" style="flex:1; min-width:180px; margin-bottom:0;">
					<label class="form-label">City</label>
					<select name="city" class="form-select" required="required">
						<option value="">Select City</option>
						<option value="Lucknow">Lucknow</option>
						<option value="Noida">Noida</option>
						<option value="Prayagraj">Prayagraj</option>
						<option value="Delhi">Delhi</option>
						<option value="Kanpur">Kanpur</option>
					</select>
				</div>

				<div class="form-group" style="flex:1; min-width:160px; margin-bottom:0;">
					<label class="form-label">Type</label>
					<select name="type" class="form-select" required="required">
						<option value="">Select Type</option>
						<option value="Hostel">Hostel</option>
						<option value="PG">PG</option>
					</select>
				</div>

				<button type="submit" class="btn btn-primary">Search</button>

			</form>
		</div>

		<%
			ArrayList<Hostel_pg> hostelList = (ArrayList<Hostel_pg>) request.getAttribute("hostelList");

			if (hostelList != null)
			{
				if (hostelList.size() > 0)
				{
					String path = request.getContextPath();
					String url = "";
		%>

		<h3 style="margin-bottom:18px;"><%=hostelList.size() %> result(s) found</h3>

		<div class="card-grid">
			<%
				for (Hostel_pg h : hostelList)
				{
					url = path + "/" + h.getPic();
			%>
			<div class="tag-card">
				<div class="tag-num"><%= h.getType() %></div>
				<img class="tag-img" src="<%= url %>" alt="<%= h.getName() %>">

				<div class="tag-body">
					<h3><%= h.getName() %></h3>
					<div class="tag-meta">
						<span class="tag-pill"><i class="bi bi-geo-alt"></i> <%= h.getCity() %></span>
					</div>
					<p style="font-size:0.88rem; margin:6px 0 0;"><%= h.getAddress() %></p>
					<p style="font-size:0.85rem; margin:6px 0 0; color:var(--ink-soft);"><strong>Facilities:</strong> <%= h.getFacilities() %></p>
					<p style="font-size:0.85rem; margin:2px 0 0; color:var(--ink-soft);"><strong>Rooms:</strong> <%= h.getAbout_rooms() %></p>
				</div>

				<div class="tag-footer" style="display:flex; flex-direction:column; gap:10px; align-items:stretch;">
					<span class="eyebrow" style="color:var(--teal-700);">Contact Owner</span>
					<a href="https://wa.me/91<%=h.getPhone()%>?text=Hi, I found your listing on AccomEase"
						target="_blank" class="btn btn-sm btn-accent" style="text-decoration:none; width:100%; text-align:center;">
						<i class="fab fa-whatsapp"></i> <%=h.getPhone()%>
					</a>
					<a href="/AC/user/about_room.jsp?hostelId=<%=h.getId()%>" class="btn btn-sm btn-primary" style="text-decoration:none; width:100%; text-align:center;">
						<i class="bi bi-door-open"></i> View Rooms
					</a>
				</div>
			</div>
			<%
				}
			%>
		</div>

		<%
				}
				else
				{
		%>
		<div class="empty-state">
			<i class="bi bi-search" style="font-size:2rem; color:var(--teal-500);"></i>
			<h3>No records found</h3>
			<p>Try a different city or accommodation type.</p>
		</div>
		<%
				}
			}
		%>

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