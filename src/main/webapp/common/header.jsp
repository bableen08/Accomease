<%
	String sessionEmail = (String) session.getAttribute("sessionEmail");
	String role = (String) session.getAttribute("role");
%>

<style>
.ae-navbar{
	background:var(--teal-900);
	padding:10px 25px;
	box-shadow:0 4px 15px rgba(0,0,0,0.18);
}
.ae-navbar .navbar-brand{
	color:#fff !important;
	font-family:var(--font-display);
	font-size:1.55rem;
	font-weight:700;
	display:flex;
	align-items:center;
	gap:8px;
}
.ae-navbar .navbar-brand .dot{
	width:9px; height:9px; border-radius:50%;
	background:var(--amber-500);
	box-shadow:0 0 0 4px rgba(232,169,74,0.22);
}
.ae-navbar .nav-link{
	color:#CFE0DD !important;
	font-size:0.95rem;
	font-weight:500;
	margin:0 3px;
	padding:8px 15px !important;
	border-radius:25px;
	transition:0.2s;
}
.ae-navbar .nav-link:hover, .ae-navbar .nav-link.active{
	background:rgba(255,255,255,0.10);
	color:#fff !important;
}
.ae-navbar .btn-login-dropdown{
	background:var(--amber-500);
	color:var(--teal-900) !important;
	border-radius:25px;
	padding:8px 20px !important;
	font-weight:600;
	border:none;
}
.ae-navbar .btn-login-dropdown:hover{ background:#f0b962; color:var(--teal-900) !important; }
.ae-navbar .dropdown-menu{
	border:none;
	border-radius:12px;
	box-shadow:0 8px 24px rgba(0,0,0,0.18);
	padding:8px;
	margin-top:10px;
}
.ae-navbar .dropdown-item{
	font-family:var(--font-body);
	padding:10px 14px;
	border-radius:8px;
	font-size:0.92rem;
}
.ae-navbar .dropdown-item:hover{
	background:var(--teal-100);
	color:var(--teal-900);
}
.ae-user-chip{
	color:#CFE0DD;
	font-size:0.83rem;
	padding:6px 14px;
	border:1px solid rgba(255,255,255,0.2);
	border-radius:20px;
	font-family:var(--font-mono);
	margin-right:6px;
	white-space:nowrap;
}
.ae-logout-link{
	color:#E7B3AC !important;
}
.ae-logout-link:hover{
	background:rgba(179,66,58,0.25) !important;
	color:#fff !important;
}
</style>

<nav class="navbar navbar-expand-lg navbar-dark ae-navbar">
  <div class="container-fluid">

    <a class="navbar-brand"
       href="<%= (role!=null && role.equals("owner")) ? "/AC/owner/owner_home.jsp"
              : (role!=null && role.equals("admin")) ? "/AC/admin/admin_home.jsp"
              : (role!=null && role.equals("user"))  ? "/AC/user/user_home.jsp"
              : "/AC/jsp/home.jsp" %>">
        <img src="/AC/images/ChatGPT Image Sep 23, 2026, 10_47_42 PM.png" alt="AccomEase" style="width:32px; height:32px;"> AccomEase
    </a>

    <button class="navbar-toggler" type="button"
            data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent">
      <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse" id="navbarSupportedContent">

      <%
      	// ============ CASE 1: NOBODY LOGGED IN ============
      	if (sessionEmail == null) {
      %>
      <ul class="navbar-nav d-flex flex-row mx-auto">
        <li class="nav-item"><a class="nav-link active" href="/AC/jsp/home.jsp">Home</a></li>
        <li class="nav-item"><a class="nav-link" href="/AC/jsp/about_us.jsp">About Us</a></li>
        <li class="nav-item"><a class="nav-link" href="/AC/jsp/contactus.jsp">Contact Us</a></li>

        <li class="nav-item dropdown">
          <a class="nav-link btn-login-dropdown dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">
            Register
          </a>
          <ul class="dropdown-menu dropdown-menu-end">
            <li><a class="dropdown-item" href="/AC/user/user_registration.jsp"><i class="fa-regular fa-user"></i>&nbsp; User Registration</a></li>
            <li><a class="dropdown-item" href="/AC/owner/owner_registration.jsp"><i class="fa-solid fa-house-chimney"></i>&nbsp; Owner Registration</a></li>
          </ul>
        </li>

        <li class="nav-item dropdown">
          <a class="nav-link btn-login-dropdown dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">
            Login
          </a>
          <ul class="dropdown-menu dropdown-menu-end">
            <li><a class="dropdown-item" href="/AC/user/user_login.jsp"><i class="fa-regular fa-user"></i>&nbsp; User Login</a></li>
            <li><a class="dropdown-item" href="/AC/owner/owner_login.jsp"><i class="fa-solid fa-house-chimney"></i>&nbsp; Owner Login</a></li>
            <li><a class="dropdown-item" href="/AC/admin/admin_login.jsp"><i class="fa-solid fa-user-shield"></i>&nbsp; Admin Login</a></li>
          </ul>
        </li>
      </ul>

      <%
      	// ============ CASE 2: USER LOGGED IN ============
      	} else if (role.equals("user")) {
      %>
      <ul class="navbar-nav d-flex flex-row mx-auto">
        <li class="nav-item"><a class="nav-link" href="/AC/user/user_home.jsp">Home</a></li>
        <li class="nav-item"><a class="nav-link" href="/AC/user/search.jsp">Search Accommodation</a></li>
        <li class="nav-item"><a class="nav-link" href="/AC/user/user_feedback.jsp">Feedback</a></li>
        <li class="nav-item"><a class="nav-link" href="/AC/user/user_edit_profile.jsp">Edit Profile</a></li>
      </ul>
      <span class="ae-user-chip"><i class="fa-regular fa-circle-user"></i> <%=sessionEmail%></span>
      <a class="nav-link ae-logout-link" href="/AC/UserLogout"><i class="fa-solid fa-right-from-bracket"></i> Logout</a>

      <%
      	// ============ CASE 3: OWNER LOGGED IN ============
      	} else if (role.equals("owner")) {
      %>
      <ul class="navbar-nav d-flex flex-row mx-auto">
        <li class="nav-item"><a class="nav-link" href="/AC/owner/owner_home.jsp">Home</a></li>
        <li class="nav-item"><a class="nav-link" href="/AC/owner/view_accomdation.jsp">View Accommodations</a></li>
        <li class="nav-item"><a class="nav-link" href="/AC/owner/hostel_pg.jsp">Add Accommodation</a></li>
        <li class="nav-item"><a class="nav-link" href="/AC/owner/owner_edit_profile.jsp">Edit Profile</a></li>
      </ul>
      <span class="ae-user-chip"><i class="fa-regular fa-circle-user"></i> <%=sessionEmail%></span>
      <a class="nav-link ae-logout-link" href="/AC/OwnerLogout"><i class="fa-solid fa-right-from-bracket"></i> Logout</a>

      <%
      	// ============ CASE 4: ADMIN LOGGED IN ============
      	} else if (role.equals("admin")) {
      %>
      <ul class="navbar-nav d-flex flex-row mx-auto">
        <li class="nav-item"><a class="nav-link" href="/AC/admin/admin_home.jsp">Home</a></li>
        <li class="nav-item"><a class="nav-link" href="/AC/admin/allContacts.jsp">Contacts</a></li>
        <li class="nav-item"><a class="nav-link" href="/AC/admin/allFeedbacks.jsp">Feedbacks</a></li>
        <li class="nav-item"><a class="nav-link" href="/AC/admin/allOwners.jsp">Owners</a></li>
        <li class="nav-item"><a class="nav-link" href="/AC/admin/allUsers.jsp">Users</a></li>
      </ul>
      <span class="ae-user-chip"><i class="fa-solid fa-user-shield"></i> <%=sessionEmail%></span>
      <a class="nav-link ae-logout-link" href="/AC/AdminLogout"><i class="fa-solid fa-right-from-bracket"></i> Logout</a>
      <% } %>

    </div>
  </div>
</nav>