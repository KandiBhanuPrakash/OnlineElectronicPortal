package com.pack1;

import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/UpdateBuyProductServlet")
public class UpdateBuyProductServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null) throw new RuntimeException("Session Expired");

        String pcode = req.getParameter("pcode");
        int qty = Integer.parseInt(req.getParameter("qty"));

        ArrayList<ProductBean> al = (ArrayList<ProductBean>) session.getAttribute("productList");
        ProductBean pb = null;
        for (ProductBean prod : al) {
            if (pcode.equals(prod.getP_code())) {
                pb = prod;
                break;
            }
        }

        if (pb != null) {
            int availableQty = Integer.parseInt(pb.getP_qty());
            double price = Double.parseDouble(pb.getP_price());

            if (qty <= availableQty) {
                // Update product bean in session
                int newQty = availableQty - qty;
                pb.setP_qty(String.valueOf(newQty));

                // Update DB
                int rowCount = new UpdateProductDAO().reduceQuantity(pcode, qty);

                if (rowCount > 0) {
                    double total = price * qty;
                    req.setAttribute("msg", "Purchase successful! Total cost = " + total);
                    req.getRequestDispatcher("OrderConfirmed.jsp").forward(req, res);
                } else {
                    req.setAttribute("msg", "Purchase failed. Try again.");
                    req.getRequestDispatcher("BuyProduct.jsp").forward(req, res);
                }
            } else {
                req.setAttribute("msg", "Not enough stock available!");
                req.getRequestDispatcher("BuyProduct.jsp").forward(req, res);
            }
        }
    }
}
