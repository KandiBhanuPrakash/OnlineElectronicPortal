package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class ViewCustomerDAO {
    private Connection con;

    public ViewCustomerDAO(Connection con) {
        this.con = con;
    }

    // Retrieve all customers
    public ArrayList<CustomerBean> reteriveCustomers() {
        ArrayList<CustomerBean> al = new ArrayList<>();
        try {
            PreparedStatement pstmt = con.prepareStatement("SELECT * FROM CUSTOMER");
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                CustomerBean cb = new CustomerBean();
                cb.setC_uname(rs.getString("UNAME"));
                cb.setC_pwd(rs.getString("PWORD"));
                cb.setC_fname(rs.getString("FNAME"));
                cb.setC_lname(rs.getString("LNAME"));
                cb.setC_addr(rs.getString("ADDR"));
                cb.setC_mid(rs.getString("MID"));
                cb.setC_phno(rs.getString("PHNO"));

                // Map order columns
                cb.setLastProductCode(rs.getString("LAST_PRODUCT_CODE"));
                cb.setLastProductName(rs.getString("LAST_PRODUCT_NAME"));
                cb.setLastCompany(rs.getString("LAST_COMPANY"));
                cb.setLastPrice(rs.getInt("LAST_PRICE"));
                cb.setLastQuantity(rs.getInt("LAST_QUANTITY"));
                cb.setLastTotalCost(rs.getInt("LAST_TOTAL_COST"));
                cb.setLastOrderDate(rs.getDate("LAST_ORDER_DATE"));

                al.add(cb);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return al;
    }

    // Update customer with latest order
    public boolean updateCustomerOrder(String uname, ProductBean pb, int qty,
                                       String city, int age, String gender, String card) {
        try {
            String sql = "UPDATE CUSTOMER SET LAST_PRODUCT_CODE=?, LAST_PRODUCT_NAME=?, " +
                         "LAST_COMPANY=?, LAST_PRICE=?, LAST_QUANTITY=?, LAST_TOTAL_COST=?, " +
                         "LAST_ORDER_DATE=SYSDATE, ADDR=?, PHNO=?, MID=? WHERE UNAME=?";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, pb.getP_code());
            ps.setString(2, pb.getP_name());
            ps.setString(3, pb.getP_company());
            ps.setInt(4, Integer.parseInt(pb.getP_price()));
            ps.setInt(5, qty);
            ps.setInt(6, Integer.parseInt(pb.getP_price()) * qty);
            ps.setString(7, city);
            ps.setString(8, String.valueOf(age));       // demo mapping
            ps.setString(9, gender + " / " + card);    // demo mapping
            ps.setString(10, uname);

            int rows = ps.executeUpdate();
            con.commit(); // ✅ commit if auto-commit is off
            return rows > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
