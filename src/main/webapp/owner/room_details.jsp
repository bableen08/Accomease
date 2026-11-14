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
<title>Add Room Details</title>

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
			
			String hostelId=request.getParameter("id");
			/* int hId=Integer.parseInt(hostelId); */
		
%>

<div class="page-shell">

    <!-- Header div -->
	<%@include file="/owner/owner_header1.html"%>

    <div class="main-content" style="max-width:560px;">

        <%
            String msg = (String) request.getAttribute("successMsg");
            if(msg != null){
        %>
        <div class="ae-alert ae-alert-success">
            <strong><%=msg%></strong>
            <button type="button" onclick="this.parentElement.style.display='none'">&times;</button>
        </div>
        <% } %>

        <%
            String errMsg = (String) request.getAttribute("errorMessage");
            if(errMsg != null){
        %>
        <div class="ae-alert ae-alert-danger">
            <strong><%=errMsg%></strong>
            <button type="button" onclick="this.parentElement.style.display='none'">&times;</button>
        </div>
        <% } %>

        <span class="eyebrow">ROOM DETAILS</span>
        <h1 style="margin-bottom:28px;">Add Room Details</h1>

        <div class="ae-card" style="padding:36px;">

            <form method="post" action="/AC/RoomDetails" enctype="multipart/form-data" novalidate
          class="needs-validation">

<input type="hidden" name="hostelId" value="<%=hostelId %>">
               

                <!-- Room Type-->
                <div class="form-group">
                    <label class="form-label">Room Type</label>
                    <select name="roomtype" class="form-select">
                        <option>Room Type</option>
                        <option value="AC">AC</option>
                        <option value="Non-AC">Non-AC</option>
                        <option value="AC-2 Seater">AC-2 Seater</option>
                        <option value="Non-AC-2 Seater">Non-AC-2 Seater</option>
                    </select>
                </div>

                <!-- Charges -->
                <div class="form-group">
                    <label class="form-label">Charges</label>
                    <select name="charges" class="form-select">
                        <option>Select Room Charges</option>
                        <option value="1000">1000</option>
                        <option value="2000">2000</option>
                        <option value="2500">2500</option>
                        <option value="3000">3000</option>
                        <option value="3500">3500</option>
                        <option value="4000">4000</option>
                    </select>
                </div>

                <!-- Facilities  -->
                <div class="form-group">
                    <label class="form-label">Facilities</label>
                    <textarea class="form-control" rows="3"
                        placeholder="Enter Facilities you provide" required="required" name="facilities"></textarea>
                    <div class="invalid-feedback">Facilities are required</div>
                </div>

                <!-- VIDEO  -->
                <div class="form-group">
                    <label class="form-label">Video</label>
                    <input type="file"
                        class="form-control"
                        name="room_video"
                        accept="video/*"
                        required>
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