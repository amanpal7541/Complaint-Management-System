<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ include file="auth.jsp" %>

<%
    // 🔐 SECURITY CHECK (IMPORTANT)
    String role = (String) session.getAttribute("role");

    if (role == null || !"admin".equals(role)) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="style.css">
</head>

<body>

<%@ include file="navbar.jsp" %>

<h1>Admin Dashboard</h1>

<table border="1" cellpadding="10" style="width:100%; text-align:center;">

<tr style="background:#333; color:white;">
    <th>ID</th>
    <th>Category</th>
    <th>Description</th>
    <th>Status</th>
    <th>Resolve</th>
    <th>Delete</th>
</tr>

<%
Connection con = null;

try {

    Class.forName("com.mysql.cj.jdbc.Driver");

    con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/complaint_system",
        "root",
        "Aman@8960"
    );

    Statement st = con.createStatement();

    ResultSet rs = st.executeQuery("SELECT * FROM complaints");

    while(rs.next()) {
%>

<tr>

    <td><%= rs.getInt("complaint_id") %></td>

    <td><%= rs.getString("category") %></td>

    <td><%= rs.getString("description") %></td>

    <td>
        <%
            String status = rs.getString("status");

            if ("Resolved".equalsIgnoreCase(status)) {
        %>
            <span style="color:green; font-weight:bold;"><%= status %></span>
        <%
            } else {
        %>
            <span style="color:red; font-weight:bold;"><%= status %></span>
        <%
            }
        %>
    </td>

    <td>
        <a href="updateStatus.jsp?id=<%= rs.getInt("complaint_id") %>">
            Resolve
        </a>
    </td>

    <td>
        <a href="deleteComplaint.jsp?id=<%= rs.getInt("complaint_id") %>"
           onclick="return confirm('Are you sure you want to delete this complaint?')">
            Delete
        </a>
    </td>

</tr>

<%
    }

} catch(Exception e) {
    out.println("Error: " + e.getMessage());
} finally {
    if (con != null) con.close();
}
%>

</table>

<br><br>

<a href="dashboard.jsp">Back to Dashboard</a>

</body>
</html>