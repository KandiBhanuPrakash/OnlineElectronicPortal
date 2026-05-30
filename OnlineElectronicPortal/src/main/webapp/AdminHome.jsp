<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Admin Dashboard</title>
<link rel="stylesheet" type="text/css" href="./style.css">
</head>
<body>
  <div class="dashboard">
    <h1>
      <%
        AdminBean abean = (AdminBean)session.getAttribute("abean");
        out.println("Welcome " + abean.getA_fname());
      %>
    </h1>
    <a href="AddProduct.html">Add Products</a>
    <a href="view1">View Products</a>
    <a href="Logout">Logout</a>
  </div>
</body>
</html>
