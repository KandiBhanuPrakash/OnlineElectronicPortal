<%@page import="com.pack1.ProductBean"%>
<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Buy Product</title>
<link rel="stylesheet" type="text/css" href="style.css">
<script>
  function validateForm() {
    var card = document.getElementById("card").value.trim();
    var uname = document.getElementById("uname").value.trim();
    var city = document.getElementById("city").value.trim();
    var age = document.getElementById("age").value.trim();
    var gender = document.getElementById("gender").value;

    if (uname === "" || city === "" || age === "" || gender === "") {
      alert("Please fill in all customer details (Name, City, Age, Gender).");
      return false;
    }
    if (card === "") {
      alert("Please enter your Card Number.");
      return false;
    }
    return true;
  }
</script>
</head>
<body>
  <div class="buy-box">
    <h1>
      <%
        AdminBean abean = (AdminBean)session.getAttribute("abean");
        ProductBean pb = (ProductBean)request.getAttribute("p_bean");
        out.println("Hello " + abean.getA_fname() + ", please confirm your purchase below");
      %>
    </h1>

    <form action="UpdateBuyProductServlet" method="post" onsubmit="return validateForm()" style="
  width:500px;
  height:800px;
  margin:0 auto;
  padding:40px;
  marigin-top:20px;
  background:#fff;
  border-radius:12px;
  box-shadow:0 8px 20px rgba(0,0,0,0.2);
  font-family:Arial, sans-serif;
  font-size:16px;
">

  <input type="hidden" name="pcode" value="<%=pb.getP_code()%>">

  <p><strong>Product:</strong> <%=pb.getP_name()%></p>
  <p><strong>Company:</strong> <%=pb.getP_company()%></p>
  <p><strong>Price (per unit):</strong> <%=pb.getP_price()%></p>
  <p><strong>Available Quantity:</strong> <%=pb.getP_qty()%></p>

  <label for="qty" style="display:block; margin-top:20px; font-weight:bold;">Enter Quantity to Buy</label>
  <input type="number" id="qty" name="qty" min="1" max="<%=pb.getP_qty()%>" required
         style="width:100%; padding:16px; font-size:18px; margin-top:8px; border:1px solid #ccc; border-radius:6px;">

  <label for="uname" style="display:block; margin-top:20px; font-weight:bold;">Your Name</label>
  <input type="text" id="uname" name="uname" required
         style="width:100%; padding:16px; font-size:18px; margin-top:8px; border:1px solid #ccc; border-radius:6px;"
         placeholder="Enter your name">

  <label for="city" style="display:block; margin-top:20px; font-weight:bold;">City</label>
  <input type="text" id="city" name="city" required
         style="width:100%; padding:16px; font-size:18px; margin-top:8px; border:1px solid #ccc; border-radius:6px;"
         placeholder="Enter your city">

  <label for="age" style="display:block; margin-top:20px; font-weight:bold;">Age</label>
  <input type="number" id="age" name="age" min="1" required
         style="width:100%; padding:16px; font-size:18px; margin-top:8px; border:1px solid #ccc; border-radius:6px;"
         placeholder="Enter your age">

  <label for="gender" style="display:block; margin-top:20px; font-weight:bold;">Gender</label>
  <select id="gender" name="gender" required
          style="width:100%; padding:16px; font-size:18px; margin-top:8px; border:1px solid #ccc; border-radius:6px;">
    <option value="">--Select--</option>
    <option value="Male">Male</option>
    <option value="Female">Female</option>
    <option value="Other">Other</option>
  </select>

  <label for="card" style="display:block; margin-top:20px; font-weight:bold;">Card Number</label>
  <input type="text" id="card" name="card" placeholder="XXXX-XXXX-XXXX-XXXX" required
         style="width:100%; padding:16px; font-size:18px; margin-top:8px; border:1px solid #ccc; border-radius:6px;">

  <button type="submit" style="
    margin-top:20px;
    width:100%;
    padding:18px;
    font-size:20px;
    background-color:#0066cc;
    color:#fff;
    border:none;
    border-radius:8px;
    cursor:pointer;
  ">Confirm Order</button>
</form>
    
  </div>
</body>
</html>
