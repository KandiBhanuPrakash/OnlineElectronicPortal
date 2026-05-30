<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Update Success</title>
<link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
  <div class="success-box">
    <h1>
      <%
        AdminBean abean = (AdminBean)session.getAttribute("abean");
        String data = (String)request.getAttribute("msg");
        out.println("Hello " + abean.getA_fname());
        out.println("<br><br>" + data);
      %>
    </h1>

    <a href="AddProduct.html">Add Products</a>
    <a href="view1">View Products</a>
    <a href="Logout">Logout</a>
  </div>
</body>
</html>
