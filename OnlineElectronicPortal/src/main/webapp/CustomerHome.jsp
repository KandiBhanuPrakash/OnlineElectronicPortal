<%@page import="com.pack1.CustomerBean"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Customer </title>
<link rel="stylesheet" type="text/css" href="./style.css">
</head>
<body>
  <div class="dashboard">
    <h1>
      <%
        CustomerBean cbean = (CustomerBean)session.getAttribute("cbean");
        String data = (String)request.getAttribute("msg");
        if(data != null) {
            out.println(data + " Mr. " + cbean.getC_fname());
        } else {
            out.println("Welcome Mr. " + cbean.getC_fname());
        }
      %>
    </h1>
    <a href="CustomerRegister.html">Add Customer</a>
    <a href="cview">View Customers</a>
    <a href="Logout">Logout</a>
  </div>
</body>
</html>
