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
<title>Insert title here</title>
</head>
<body>
<center>
<h1>
<%
AdminBean abean=(AdminBean)session.getAttribute("abean");
ArrayList<ProductBean>al=(ArrayList<ProductBean>)session.getAttribute("productList");

if(al.size()==0)
{
	out.println("Products are NOT available in the Inventory");
}
else
{
	out.println("Hello Mr"+ abean.getA_fname()+"these are your Product Details<br><br>");
	
	Iterator<ProductBean> i=al.iterator();
	while(i.hasNext())
	{
	ProductBean	pb=i.next();
	out.println(pb.getP_code()+" "+pb.getP_name()+" "+pb.getP_company()+" "+pb.getP_price()+" "+pb.getP_qty()+" "
			
	+"<a href='edit?pcode="+pb.getP_code()+"'>Edit</a>"+" "
	+"<a href='delete?pcode="+pb.getP_code()+"'>Delete</a>"+"<br><br>");
	}
}
%>
<a href="AddProduct.html">Add Products</a><br><br>
 <a href="Logout">Logout</a><br><br>
</h1>

</body>
</html>