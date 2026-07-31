<%
    String navUser = (String) session.getAttribute("user");
    String navRole = (String) session.getAttribute("role");
%>

<div class="navbar">

    <h2 class="logo">Complaint System</h2>

    <div class="nav-links">

        <a href="index.jsp">Home</a>

        <%
            if (navUser == null) {
        %>
                <a href="register.jsp">Register</a>
                <a href="login.jsp">Login</a>
        <%
            } else {
        %>
                <a href="dashboard.jsp">Dashboard</a>
                <a href="complaint.jsp">Complaint</a>

                <%
                    if ("admin".equals(navRole)) {
                %>
                        <a href="admin.jsp">Admin Panel</a>
                <%
                    }
                %>

                <a href="logout.jsp">Logout</a>
        <%
            }
        %>

    </div>

    <div class="user-info">
        <%
            if (navUser != null) {
        %>
            Welcome, <b><%= navUser %></b>
        <%
            }
        %>
    </div>

</div>