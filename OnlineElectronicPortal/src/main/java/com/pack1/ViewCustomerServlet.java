package com.pack1;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/cview")
public class ViewCustomerServlet extends HttpServlet
{
	@Override
	protected void doGet(HttpServletRequest req,HttpServletResponse res)throws ServletException,IOException
 {
		HttpSession session=req.getSession(false);
		   if(session==null)
		   {
			   throw new RuntimeException("Session Expired");
			   
		   }
		   else
		   {
			   ArrayList<CustomerBean>al=new ViewCustomerDAO().reteriveCustomers();
			   session.setAttribute("customerList", al);
			   req.getRequestDispatcher("ViewCustomer.jsp").forward(req, res);
		   }
 }
}
