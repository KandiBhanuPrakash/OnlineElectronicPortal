<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="./style.css">

</head>
<body>
<center>
<div class="delete-box">
<h1>
<%
AdminBean abean=(AdminBean)session.getAttribute("abean");
String data=(String)request.getAttribute("msg");
out.println("Hello "+abean.getA_fname()+"<br><br>");
out.println(data +"<br><br>");


%>
 <a href="AddProduct.html">Add Products</a><br><br>
 <a href="view1">View Products</a><br><br>
 <a href="Logout">Logout</a><br><br>
</h1>
</div>
</body>
</html>