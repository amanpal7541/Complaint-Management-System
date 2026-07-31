<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>

<%
String message = "";

if("POST".equalsIgnoreCase(request.getMethod())) {

    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String password = request.getParameter("password");

    out.println("<h3>Debug Output</h3>");
    out.println("Name = " + name + "<br>");
    out.println("Email = " + email + "<br>");
    out.println("Password = " + password + "<br><hr>");

    try {

        Class.forName("com.mysql.jdbc.Driver");

        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/complaint_system",
            "root",
            "Aman@8960"     // Replace with your MySQL password if different
        );

        out.println("Database Connected<br>");

        PreparedStatement ps = con.prepareStatement(
            "INSERT INTO users(name,email,password) VALUES(?,?,?)"
        );

        ps.setString(1, name);
        ps.setString(2, email);
        ps.setString(3, password);

        out.println("Before Insert<br>");

        int i = ps.executeUpdate();

        out.println("After Insert<br>");

        if(i > 0) {
            message = "Registration Successful";
        } else {
            message = "Registration Failed";
        }

        con.close();

    } catch(Exception e) {

        out.println("<h2>ERROR:</h2>");
        e.printStackTrace(new java.io.PrintWriter(out));

    }
}
%>

<html>
<head>
    <meta charset="UTF-8">
    <title>User Registration</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
<%@ include file="navbar.jsp" %>
<h2>User Registration</h2>

<h3><%= message %></h3>

<form method="post">

    Name:
    <input type="text" name="name" required>
    <br><br>

    Email:
    <input type="email" name="email" required>
    <br><br>

    Password:
    <input type="password" name="password" required>
    <br><br>

    <input type="submit" value="Register">

</form>

</body>
</html>