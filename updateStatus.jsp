<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ include file="auth.jsp" %>

<%
String id=request.getParameter("id");

try{

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con=DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/complaint_system",
    "root",
    "Aman@8960");

    PreparedStatement ps=con.prepareStatement(
    "update complaints set status='Resolved' where complaint_id=?");

    ps.setInt(1,Integer.parseInt(id));

    ps.executeUpdate();

    response.sendRedirect("admin.jsp");

}catch(Exception e){

    out.println(e);

}
%>