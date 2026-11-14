<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>
<%@page import="ac.dao.*"%>
<%@page import="ac.beans.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<%
response.setHeader("Cache-Control","no-cache,no-store,must-revalidate");
response.setHeader("Pragma","no-cache");
response.setDateHeader("Expires", 0);
%>
<title>Room Details — Owner View</title>
<%@include file="/common/common_css.html"%>
</head>
<body>

<%
	String emailID = (String) session.getAttribute("sessionEmail");
	String role = (String) session.getAttribute("role");

	if (emailID == null) {
		RequestDispatcher rd = request.getRequestDispatcher("/owner/owner_login.jsp");
		request.setAttribute("errorMessage", "UNAUTHORISED ACCESS");
		rd.forward(request, response);
	}
	else {
		if (!role.equals("owner")) {
			RequestDispatcher rd = request.getRequestDispatcher("/jsp/home.jsp");
			request.setAttribute("errorMessage", "UNAUTHORISED ACCESS FOR THIS TASK");
			rd.forward(request, response);
		}
		else {

			OwnerDao dao = new OwnerDao();
			int hostelId = Integer.parseInt(request.getParameter("hostelId"));

			Hostel_pg hostel = dao.viewHostelById(hostelId);

			// SECURITY CHECK: hostel must belong to the logged-in owner
			if (hostel == null || !hostel.getOwner_email().equals(emailID)) {
%>
	<div class="empty-state" style="margin-top:60px;">
		<h3>Unauthorised Access</h3>
		<p>This property does not belong to your account.</p>
		<a href="/AC/owner/view_accomdation.jsp" class="btn btn-primary" style="margin-top:10px;">Back to My Accommodations</a>
	</div>
<%
			}
			else {

			ArrayList<Room> RoomList = dao.viewRooms(hostelId);
			String path = request.getContextPath();
%>

<div class="page-shell">

	<%@include file="/owner/owner_header1.html"%>

	<div class="main-content">

		<a href="javascript:history.back()" class="btn btn-sm btn-outline-secondary" style="margin-bottom:20px; text-decoration:none;">
			<i class="bi bi-arrow-left"></i> Back to My Accommodations
		</a>

		<!-- HOSTEL INFO CARD -->
		<div class="ae-card" style="padding:30px; margin-bottom:36px; display:flex; gap:24px; flex-wrap:wrap;">
			<img src="<%= path + "/" + hostel.getPic() %>" alt="<%= hostel.getName() %>"
				style="width:280px; height:200px; object-fit:cover; border-radius:12px;">

			<div style="flex:1; min-width:240px;">
				<span class="eyebrow"><%= hostel.getType() %></span>
				<h2 style="margin:4px 0 10px;"><%= hostel.getName() %></h2>
				<p><i class="bi bi-geo-alt"></i> <%= hostel.getAddress() %>, <%= hostel.getCity() %></p>
				<p style="margin-top:10px;"><strong>Facilities:</strong> <%= hostel.getFacilities() %></p>
				<p style="margin-top:6px; color:var(--ink-soft);"><%= hostel.getAbout_rooms() %></p>
			</div>
		</div>

		<!-- ROOMS SECTION -->
		<div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:18px; flex-wrap:wrap; gap:10px;">
			<h3 style="margin:0;">Rooms in this Property</h3>
			<a href="/AC/owner/room_details.jsp?id=<%=hostel.getId()%>" class="btn btn-sm btn-accent" style="text-decoration:none;">
				<i class="fa-solid fa-plus"></i> Add Room
			</a>
		</div>

		<% if (RoomList.size() > 0) { %>

		<div class="card-grid">
			<% for (Room r : RoomList) { %>
			<div class="tag-card">
				<div class="tag-num">Room #<%= r.getRoom_id() %></div>

				<% if (r.getRoom_video() != null && !r.getRoom_video().trim().isEmpty()) { %>
				<video width="100%" height="200" controls style="border-radius:10px 10px 0 0;">
					<source src="<%= path + "/" + r.getRoom_video() %>" type="video/mp4">
				</video>
				<% } %>

				<div class="tag-body">
					<h3><%= r.getRoom_type() %></h3>
					<p style="font-size:1.15rem; font-weight:700; color:var(--amber-500); margin:8px 0;">
						&#8377; <%= (int) r.getCharges() %> / month
					</p>
					<p style="font-size:0.88rem; color:var(--ink-soft);"><strong>Facilities:</strong> <%= r.getRoom_facilities() %></p>
				</div>
			</div>
			<% } %>
		</div>

		<% } else { %>
		<div class="empty-state">
			<i class="bi bi-door-closed" style="font-size:2rem; color:var(--teal-500);"></i>
			<h3>No rooms added yet</h3>
			<p>Add your first room to start receiving inquiries.</p>
		</div>
		<% } %>

	</div>

	<%@include file="/common/footer.html"%>

</div>

<script src="/AC/lib/bootstrap.bundle.min.js"></script>
<script src="/AC/lib/sweetalert2.all.min.js"></script>
<script src="/AC/javascript/custom_validation.js"></script>

<%}}} %>

</body>
</html>