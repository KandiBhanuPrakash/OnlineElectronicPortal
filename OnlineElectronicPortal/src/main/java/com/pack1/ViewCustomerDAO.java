package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class ViewCustomerDAO 
{
    ArrayList<CustomerBean> al = new ArrayList<CustomerBean>();

    public ArrayList<CustomerBean> reteriveCustomers()
    {
        try
        {
            Connection con = DBConnect.getCon();
            PreparedStatement pstmt = con.prepareStatement("SELECT * FROM CUSTOMER");
            ResultSet rs = pstmt.executeQuery();
            while(rs.next())
            {
                CustomerBean Cb = new CustomerBean();
                Cb.setC_uname(rs.getString(1));
                Cb.setC_pwd(rs.getString(2));
                Cb.setC_fname(rs.getString(3));
                Cb.setC_lname(rs.getString(4));
                Cb.setC_addr(rs.getString(5));
                Cb.setC_mid(rs.getString(6));
                Cb.setC_phno(rs.getString(7));

                al.add(Cb);
            }
        }
        catch(Exception e)
        {
            e.printStackTrace();
        }
        return al;
    }
}
