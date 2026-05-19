package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class CustomerRegisterDAO
{
	public int insertCustomer(CustomerBean cb )
	   {
		  int rowCount=0;
		  try
		  {
			 Connection con=DBConnect.getCon();
			 PreparedStatement pstmt=con.prepareStatement("INSERT INTO CUSTOMER VALUES(?,?,?,?,?,?,?)");
			 
			pstmt.setString(1, cb.getC_uname());
			pstmt.setString(2, cb.getC_pwd());
			pstmt.setString(3, cb.getC_fname());
			pstmt.setString(4, cb.getC_lname());
			pstmt.setString(5,cb.getC_addr());
			pstmt.setString(6, cb.getC_mid());
			pstmt.setString(7, cb.getC_phno());
			 
			 rowCount=pstmt.executeUpdate();
		  }
		  catch(Exception e)
		  {
			  e.printStackTrace();
		  }
		  return rowCount;
	   }
}
