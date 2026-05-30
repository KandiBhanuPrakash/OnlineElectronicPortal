<%@page import="com.pack1.ProductBean"%>
<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Edit Product</title>
<link rel="stylesheet" type="text/css" href="./style.css">
</head>
<body>
  <div class="edit-box">
    <h1>
      <%
        AdminBean abean = (AdminBean)session.getAttribute("abean");
        ProductBean pb = (ProductBean)request.getAttribute("p_bean");
        out.println("Hello " + abean.getA_fname() + ", below is the data available to EDIT");
      %>
    </h1>
    <form action="update" method="post">
      <input type="hidden" name="pcode" value="<%=pb.getP_code()%>">

      <label for="price">Product Price</label>
      <input type="text" id="price" name="pprice" value="<%=pb.getP_price()%>">

      <label for="qty">Product Quantity</label>
      <input type="text" id="qty" name="pqty" value="<%=pb.getP_qty()%>">

      <button type="submit">Update</button>
    </form>
  </div>
</body>
</html>
