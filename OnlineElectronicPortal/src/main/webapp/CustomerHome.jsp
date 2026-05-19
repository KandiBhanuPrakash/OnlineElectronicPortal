<%@page import="com.pack1.CustomerBean"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<center>
<h1>
 <%
 
 CustomerBean cbean = (CustomerBean)session.getAttribute("cbean");
 String data = (String)request.getAttribute("msg");
 if(data != null) {
     out.println(data + " Mr. " + cbean.getC_fname() + "<br><br>");
 } else {
     out.println("Welcome Mr. " + cbean.getC_fname() + "<br><br>");
 }

 
 
 %>
 <a href="CustomerRegister.html">Add Customer</a><br><br>
 <a href="cview">View Customers</a><br><br>
 <a href="Logout">Logout</a>

</body>
</html>