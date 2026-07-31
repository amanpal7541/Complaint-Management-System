<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>

<%@ include file="auth.jsp" %>

<%
String user = (String) session.getAttribute("user");
String role = (String) session.getAttribute("role");

if (user == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>

<html>
<head>
    <meta charset="UTF-8">
    <title>Dashboard</title>
    <link rel="stylesheet" href="style.css">
</head>

<body>

<%@ include file="navbar.jsp" %>

<div class="container">

    <h1>Citizen Dashboard</h1>
    <h3>Welcome, <%= user %> 👋</h3>

    <div class="card-container">

        <!-- REGISTER COMPLAINT -->
        <div class="card">
            <h2>📢 Register Complaint</h2>
            <p>Submit your issue to authorities</p>
            <a href="complaint.jsp" class="btn">Go</a>
        </div>

        <!-- MY COMPLAINTS -->
        <div class="card">
            <h2>📄 My Complaints</h2>
            <p>Track your complaint status</p>
            <a href="myComplaints.jsp" class="btn">View</a>
        </div>

        <!-- ADMIN PANEL (ONLY FOR ADMIN) -->
        <%
            if ("admin".equals(role)) {
        %>
        <div class="card">
            <h2>⚙ Admin Panel</h2>
            <p>Manage all complaints</p>
            <a href="admin.jsp" class="btn">Open</a>
        </div>
        <%
            }
        %>

        <!-- LOGOUT -->
        <div class="card">
            <h2>🚪 Logout</h2>
            <p>Exit from system</p>
            <a href="logout.jsp" class="btn">Logout</a>
        </div>

    </div>

</div>

</body>
</html>