<%@page import="java.util.Iterator"%>
<%@page import="com.pack1.ProductBean"%>
<%@page import="com.pack1.AdminBean"%>
<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Product Details</title>
<link rel="stylesheet" type="text/css" href="./style.css">
</head>
<body>
  <div class="product-box">
    <h1>
      <%
        AdminBean abean = (AdminBean)session.getAttribute("abean");
        ArrayList<ProductBean> al = (ArrayList<ProductBean>)session.getAttribute("productList");

        if(al == null || al.size() == 0) {
          out.println("Products are NOT available in the Inventory");
        } else {
          out.println("Hello Mr. " + abean.getA_fname() + ", these are your Product Details");
        }
      %>
    </h1>

    <%
      if(al != null && al.size() > 0) {
    %>
    <table>
      <tr>
        <th>Code</th>
        <th>Name</th>
        <th>Company</th>
        <th>Price</th>
        <th>Quantity</th>
        <th>Actions</th>
      </tr>
      <%
        Iterator<ProductBean> i = al.iterator();
        while(i.hasNext()) {
          ProductBean pb = i.next();
      %>
      <tr>
        <td><%=pb.getP_code()%></td>
        <td><%=pb.getP_name()%></td>
        <td><%=pb.getP_company()%></td>
        <td><%=pb.getP_price()%></td>
        <td><%=pb.getP_qty()%></td>
        <td>
          <a href="edit?pcode=<%=pb.getP_code()%>" class="action">Edit</a>
          <a href="delete?pcode=<%=pb.getP_code()%>" class="action delete">Delete</a>
          <a href="buy?pcode=<%=pb.getP_code()%>" class="action">BUY</a>
        </td>
      </tr>
      <%
        }
      %>
    </table>
    <% } %>

    <div class="nav-links">
      <a href="AddProduct.html">Add Products</a>
      <a href="Logout">Logout</a>
    </div>
  </div>
</body>
</html>
