package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class ViewProductDAO
{
ArrayList<ProductBean> al=new ArrayList<ProductBean>();

public ArrayList<ProductBean>reteriveProducts()
{
	try
	{
	Connection con=DBConnect.getCon();
	PreparedStatement pstmt=con.prepareStatement("SELECT*FROM PRODUCT");
    ResultSet rs=pstmt.executeQuery();
    while(rs.next())
    {
   ProductBean pb=new ProductBean();
   pb.setP_code(rs.getString(1));
   pb.setP_name(rs.getString(2));
   pb.setP_company(rs.getString(3));
   pb.setP_price(rs.getString(4));
   pb.setP_qty(rs.getString(5));
   al.add(pb);
    }
	}
	catch(Exception e)
	{
		e.printStackTrace();
	}
	return al;
}
public ProductBean getProductByCode(String productCode) {
    ProductBean pb = null;
    try {
        Connection con = DBConnect.getCon();
        PreparedStatement pstmt = con.prepareStatement("SELECT * FROM PRODUCT WHERE p_code = ?");
        pstmt.setString(1, productCode);
        ResultSet rs = pstmt.executeQuery();
        if(rs.next()) {
            pb = new ProductBean();
            pb.setP_code(rs.getString(1));
            pb.setP_name(rs.getString(2));
            pb.setP_company(rs.getString(3));
            pb.setP_price(rs.getString(4));
            pb.setP_qty(rs.getString(5));
        }
    } catch(Exception e) {
        e.printStackTrace();
    }
    return pb;
}

}
