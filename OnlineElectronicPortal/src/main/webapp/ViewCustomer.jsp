<%@page import="java.util.Iterator"%>
<%@page import="java.util.ArrayList"%>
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
CustomerBean cbean=(CustomerBean)session.getAttribute("cbean");
ArrayList<CustomerBean>al=(ArrayList<CustomerBean>)session.getAttribute("customerList");

if(al.size()==0)
{
	out.println("Customers are NOT available in the Inventory");
}
else
{
	out.println("Hello Mr"+ cbean.getC_fname()+"<br><br>");
	
	Iterator<CustomerBean> i=al.iterator();
	while(i.hasNext())
	{
		CustomerBean cb=i.next();
	out.println(cb.getC_uname()+" "+cb.getC_pwd()+" "+cb.getC_fname()+" "+cb.getC_lname()+" "+cb.getC_addr()+" "+cb.getC_mid()+" "+cb.getC_phno() +" "+ 
			
	"<a href='buy?C_uname="+cb.getC_uname()+"'>BUY</a>"+" "+"<br><br>");
}
}
%>
<a href="CustomerRegister.html">Add Customers</a><br><br>
 
 <a href="Logout">Logout</a><br><br>
</h1>

</body>
</html>