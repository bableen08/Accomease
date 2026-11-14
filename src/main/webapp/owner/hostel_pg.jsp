<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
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
<title>Add Accommodation — AccomEase</title>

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
%>

<div class="page-shell">

    <%@include file="/owner/owner_header1.html"%>

    <div class="main-content" style="max-width:640px;">

        <%
            String msg = (String) request.getAttribute("successMsg");
            if(msg != null){
        %>
        <div class="ae-alert ae-alert-success">
            <strong><%=msg%></strong>
            <button type="button" onclick="this.parentElement.style.display='none'">&times;</button>
        </div>

        <%
        	Integer newId = (Integer) request.getAttribute("newId");
        	if(newId != null)
        	{
        %>
        <div style="text-align:center; margin-bottom:20px;">
            <a href="/AC/owner/room_details.jsp?id=<%=newId %>" class="btn btn-accent">
                <i class="fa-solid fa-plus"></i> Add Room Details for This Property
            </a>
        </div>
        <%
        	}
        %>

        <% } %>

        <span class="eyebrow">NEW LISTING</span>
        <h1 style="margin-bottom:28px;">Add Accommodation</h1>

        <div class="ae-card" style="padding:36px;">

            <form method="post"
                action="/AC/AddHostel_pg"
                enctype="multipart/form-data"
                novalidate
                class="needs-validation">

                <!-- Name -->
                <div class="form-group">
                    <label class="form-label">Name</label>
                    <input type="text" name="name" required
                        class="form-control"
                        placeholder="Enter Name">
                    <div class="invalid-feedback">Name is required</div>
                </div>

                <!-- Email -->
                <div class="form-group">
                    <label class="form-label">Email</label>
                    <input type="email" name="owner_email" required
                        class="form-control"
                        placeholder="Enter Email">
                    <div class="invalid-feedback">Email is required</div>
                </div>

                <!-- Phone -->
                <div class="form-group">
                    <label class="form-label">Phone Number</label>
                    <input type="text" name="phone" required
                        class="form-control"
                        placeholder="Enter Phone Number">
                    <div class="invalid-feedback">Phone number is required</div>
                </div>

                <!-- City-->
                <div class="form-group">
                    <label class="form-label">City</label>
                    <select name="city" class="form-select" required="required">
                        <option value="">Select City</option>
                        <option value="Lucknow">Lucknow</option>
                        <option value="Prayagraj">Prayagraj</option>
                        <option value="Kanpur">Kanpur</option>
                        <option value="Delhi">Delhi</option>
                        <option value="Noida">Noida</option>
                    </select>
                </div>

                <!-- Address -->
                <div class="form-group">
                    <label class="form-label">Address</label>
                    <textarea class="form-control" rows="3"
                        placeholder="Enter your address" required="required" name="address"></textarea>
                    <div class="invalid-feedback">Address is required</div>
                </div>

                <!-- Type -->
                <div class="form-group">
                    <label class="form-label">Type</label>
                    <select name="type" class="form-select" required="required">
                        <option value="">Select Type</option>
                        <option value="Hostel">Hostel</option>
                        <option value="PG">PG</option>
                    </select>
                </div>

                <!-- Facilities  -->
                <div class="form-group">
                    <label class="form-label">Facilities</label>
                    <textarea class="form-control" rows="3"
                        placeholder="Enter Facilities you provide" required="required" name="facilities"></textarea>
                    <div class="invalid-feedback">Facilities are required</div>
                </div>

                <!-- About rooms  -->
                <div class="form-group">
                    <label class="form-label">About Rooms</label>
                    <textarea class="form-control" rows="3"
                        placeholder="Enter Room details" required="required" name="about_rooms"></textarea>
                    <div class="invalid-feedback">Room details are required</div>
                </div>

                <!-- Profile Picture -->
                <div class="form-group">
                    <label class="form-label">Upload Property Photo</label>
                    <input type="file"
                        name="profilePic"
                        class="form-control"
                        accept="image/*"
                        required>
                    <div class="invalid-feedback">Photo is required</div>
                </div>

                <button type="submit" class="btn btn-primary btn-block">Submit</button>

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