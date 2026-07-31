<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="auth.jsp" %>

<%
String user = (String) session.getAttribute("user");
Integer userId = (Integer) session.getAttribute("user_id");

// 🔐 SAFETY CHECK (VERY IMPORTANT)
if (user == null || userId == null) {
    response.sendRedirect("login.jsp");
    return;
}

Connection con = null;
ResultSet rs = null;
PreparedStatement ps = null;

try {

    Class.forName("com.mysql.cj.jdbc.Driver");

    con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/complaint_system",
        "root",
        "Aman@8960"
    );

    ps = con.prepareStatement(
        "SELECT * FROM complaints WHERE user_id=?"
    );

    ps.setInt(1, userId);

    rs = ps.executeQuery();

%>

<html>
<head>
    <title>My Complaints</title>
    <link rel="stylesheet" href="style.css">
</head>

<body>

<%@ include file="navbar.jsp" %>

<div class="container">

<h2>My Complaints</h2>

<table border="1">

<tr>
    <th>ID</th>
    <th>Category</th>
    <th>Description</th>
    <th>Status</th>
</tr>

<%
while(rs.next()){
%>

<tr>
    <td><%= rs.getInt("complaint_id") %></td>
    <td><%= rs.getString("category") %></td>
    <td><%= rs.getString("description") %></td>
    <td><%= rs.getString("status") %></td>
</tr>

<%
}
%>

</table>

</div>

</body>
</html>

<%
} catch(Exception e) {
    out.println("Error: " + e.getMessage());
} finally {
    if (rs != null) rs.close();
    if (ps != null) ps.close();
    if (con != null) con.close();
}
%>