package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class UpdateProductDAO 
{
public int updateProduct(ProductBean pb)
{
	int rowCount=0;
	try
	{
	Connection con=DBConnect.getCon();	
	PreparedStatement pstmt=con.prepareStatement("UPDATE PRODUCT SET PPRICE=?,PQTY=? WHERE PCODE=? ");
	pstmt.setString(1, pb.getP_price());
	pstmt.setString(2,pb.getP_qty());
	pstmt.setString(3, pb.getP_code());
	rowCount=pstmt.executeUpdate();
	
	}
	catch(Exception e)
	{
		e.printStackTrace();;
	}
	return rowCount;
}
public int reduceQuantity(String pcode, int qtyToBuy) {
    int rowCount = 0;
    try {
        Connection con = DBConnect.getCon();
        PreparedStatement pstmt = con.prepareStatement(
            "UPDATE PRODUCT SET PQTY = PQTY - ? WHERE PCODE=? AND PQTY >= ?"
        );
        pstmt.setInt(1, qtyToBuy);
        pstmt.setString(2, pcode);
        pstmt.setInt(3, qtyToBuy); // ensure enough stock
        rowCount = pstmt.executeUpdate();
    } catch (Exception e) {
        e.printStackTrace();
    }
    return rowCount;
}
}

