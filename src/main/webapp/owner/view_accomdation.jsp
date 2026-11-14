<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	<%@page import="java.util.*" %>
<%@page import="ac.dao.*" %>
<%@page import="ac.beans.*" %>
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

<title>My Accommodations — AccomEase</title>
<%@include file="/common/common_css.html"%>

</head>
<body>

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
		else
		{
			OwnerDao dao = new OwnerDao();
			ArrayList<Hostel_pg> myList = dao.viewAccomdation(emailId);
%>

<div class="page-shell">

	<!-- Header div -->
	<%@include file="/owner/owner_header1.html"%>

	<div class="main-content">

		<span class="eyebrow">YOUR LISTINGS</span>
		<h1 style="margin-bottom:8px;">My Registered Hostels / PGs</h1>

		<%
			if (myList.size() > 0)
			{
				int total = myList.size();
				String path = request.getContextPath();
				String url = "";
		%>
		<p style="margin-bottom:28px;"><%=total %> accommodation(s) registered by you</p>

		<div class="card-grid">
			<%
				for (Hostel_pg h : myList)
				{
					url = path + "/" + h.getPic();
			%>
			<div class="tag-card">
				<div class="tag-num"><%= h.getType() %></div>
				<img class="tag-img" src="<%=url %>" alt="<%=h.getName() %>">

				<div class="tag-body">
					<h3><%=h.getName() %></h3>
					<div class="tag-meta">
						<span class="tag-pill"><i class="bi bi-geo-alt"></i> <%=h.getCity() %></span>
					</div>
					<p style="font-size:0.85rem; margin:6px 0 0;"><%=h.getAddress() %></p>
					<p style="font-size:0.85rem; margin:6px 0 0; color:var(--ink-soft);"><strong>Phone:</strong> <%=h.getPhone() %></p>
					<p style="font-size:0.85rem; margin:2px 0 0; color:var(--ink-soft);"><strong>Facilities:</strong> <%=h.getFacilities() %></p>
				</div>

				<div class="tag-footer">
					<a href="/AC/owner/room_details.jsp?id=<%=h.getId() %>" class="btn btn-sm btn-accent" style="width:100%; text-decoration:none;">
						<i class="fa-solid fa-plus"></i> Add Room Details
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
			<i class="fa-solid fa-house-circle-exclamation" style="font-size:2rem; color:var(--teal-500);"></i>
			<h3>No Accommodation Registered Yet</h3>
			<p>Start by adding your first hostel or PG listing.</p>
			<a href="/AC/owner/hostel_pg.jsp" class="btn btn-primary" style="margin-top:14px;">Add Accommodation</a>
		</div>
		<%
			}
		%>

	</div>

	<%@include file="/common/footer.html"%>

</div>

	<script src="/AC/lib/bootstrap.bundle.min.js"></script>
	<script src="/AC/lib/sweetalert2.all.min.js"></script>
	<script src="/AC/javascript/custom_validation.js"></script>
<%
		}
	}
%>
</body>
</html>