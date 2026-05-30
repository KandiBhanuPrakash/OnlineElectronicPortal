<%@page import="java.util.Iterator"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.pack1.CustomerBean"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Customer Details</title>
<link rel="stylesheet" type="text/css" href="./style.css">
</head>
<body>
  <div class="customer-box">
    <h1>
      <%
        CustomerBean cbean = (CustomerBean)session.getAttribute("cbean");
        ArrayList<CustomerBean> al = (ArrayList<CustomerBean>)session.getAttribute("customerList");

        if(al == null || al.size() == 0) {
          out.println("Customers are NOT available in the Inventory");
        } else {
          out.println("Hello Mr. " + cbean.getC_fname() + ", here are your Customer Details");
        }
      %>
    </h1>

    <%
      if(al != null && al.size() > 0) {
    %>
    <table>
      <tr>
        <th>UserName</th>
        <th>Password</th>
        <th>FirstName</th>
        <th>LastName</th>
        <th>Address</th>
        <th>Mail ID</th>
        <th>Mobile</th>
      </tr>
      <%
        Iterator<CustomerBean> i = al.iterator();
        while(i.hasNext()) {
          CustomerBean cb = i.next();
      %>
      <tr>
        <td><%=cb.getC_uname()%></td>
        <td><%=cb.getC_pwd()%></td>
        <td><%=cb.getC_fname()%></td>
        <td><%=cb.getC_lname()%></td>
        <td><%=cb.getC_addr()%></td>
        <td><%=cb.getC_mid()%></td>
        <td><%=cb.getC_phno()%></td>
       
        </td>
      </tr>
      <%
        }
      %>
    </table>
    <% } %>

    <div class="nav-links">
      <a href="CustomerRegister.html">Add Customers</a>
      <a href="Logout">Logout</a>
    </div>
  </div>
</body>
</html>
