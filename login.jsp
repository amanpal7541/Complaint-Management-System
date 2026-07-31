<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>

<%
String message = "";

// 🔐 If already logged in → redirect
if (session.getAttribute("user") != null) {
    response.sendRedirect("dashboard.jsp");
    return;
}

if ("POST".equalsIgnoreCase(request.getMethod())) {

    String email = request.getParameter("email");
    String password = request.getParameter("password");

    Connection con = null;

    try {

        Class.forName("com.mysql.cj.jdbc.Driver");

        con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/complaint_system",
            "root",
            "Aman@8960"
        );

        PreparedStatement ps = con.prepareStatement(
            "SELECT * FROM users WHERE email=? AND password=?"
        );

        ps.setString(1, email);
        ps.setString(2, password);

        ResultSet rs = ps.executeQuery();

        if (rs.next()) {

            String name = rs.getString("name");

            // 🔥 SAFE ROLE HANDLING (NO ERROR EVEN IF COLUMN MISSING)
            String role = "user";
            try {
                role = rs.getString("role");
                if (role == null) role = "user";
            } catch (Exception e) {
                role = "user";
            }

            // 🔐 SESSION START
            session.setAttribute("user", name);
            session.setAttribute("role", role);
            session.setAttribute("user_id", rs.getInt("id"));

            response.sendRedirect("dashboard.jsp");

        } else {
            message = "Invalid Email or Password";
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
    <title>Login</title>
    <link rel="stylesheet" href="style.css">
</head>

<body>

<%@ include file="navbar.jsp" %>

<div class="container">

<h2>User Login</h2>

<h3 style="color:red;"><%= message %></h3>

<form method="post">

    Email:
    <input type="email" name="email" required>

    Password:
    <input type="password" name="password" required>

    <input type="submit" value="Login">

</form>

</div>

</body>
</html>