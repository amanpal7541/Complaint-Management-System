<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ include file="auth.jsp" %>

<%
String message = "";

// 🔐 SESSION CHECK (IMPORTANT)
String user = (String) session.getAttribute("user");
Integer userId = (Integer) session.getAttribute("user_id");

if (user == null || userId == null) {
    response.sendRedirect("login.jsp");
    return;
}

// FORM SUBMIT
if ("POST".equalsIgnoreCase(request.getMethod())) {

    String category = request.getParameter("category");
    String description = request.getParameter("description");

    Connection con = null;

    try {

        Class.forName("com.mysql.cj.jdbc.Driver");

        con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/complaint_system",
            "root",
            "Aman@8960"
        );

        PreparedStatement ps = con.prepareStatement(
            "INSERT INTO complaints(user_id, category, description) VALUES(?,?,?)"
        );

        ps.setInt(1, userId);   // 🔥 FIXED (no more hardcoded 1)
        ps.setString(2, category);
        ps.setString(3, description);

        int i = ps.executeUpdate();

        if (i > 0) {
            // 🔥 redirect after success (professional flow)
            response.sendRedirect("dashboard.jsp");
            return;
        }

    } catch (Exception e) {
        message = "Error: " + e.getMessage();
    } finally {
        if (con != null) con.close();
    }
}
%>

<html>
<head>
    <meta charset="UTF-8">
    <title>Register Complaint</title>
    <link rel="stylesheet" href="style.css">
</head>

<body>

<%@ include file="navbar.jsp" %>

<div class="container">

<h2>Register Complaint</h2>

<h3 style="color:green;"><%= message %></h3>

<form method="post">

    Category:

    <select name="category" required>
        <option>Street Light</option>
        <option>Water Pipe Leakage</option>
        <option>Rain Water Drainage</option>
        <option>Road Damage</option>
    </select>

    Description:

    <textarea name="description" rows="5" required></textarea>

    <input type="submit" value="Submit Complaint">

</form>

</div>

</body>
</html>