package com.pack1;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/UpdateBuyProductServlet")
public class UpdateBuyProductServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null) throw new RuntimeException("Session Expired");

        String pcode = req.getParameter("pcode");
        int reqQty = Integer.parseInt(req.getParameter("reqQty"));
        double price = Double.parseDouble(req.getParameter("price"));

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

            if (reqQty <= availableQty) {
                int newQty = availableQty - reqQty;
                pb.setP_qty(String.valueOf(newQty));

                int rowCount = new UpdateProductDAO().updateProduct(pb);

                if (rowCount > 0) {
                    double total = price * reqQty;
                    int newQty1=availableQty-reqQty;

                    // ✅ Pass values to JSP
                    req.setAttribute("total", total);
                    req.setAttribute("newQty", newQty1);
                    req.setAttribute("msg", (newQty1 == 0) ? "Out of Stock!" : "Order placed successfully!");

                    req.getRequestDispatcher("OrderConfirmed.jsp").forward(req, res);
                } else {
                    req.setAttribute("msg", "Order failed. Try again.");
                    req.getRequestDispatcher("BuyProduct.jsp").forward(req, res);
                }
            } else {
                req.setAttribute("msg", "Requested quantity exceeds available stock!");
                req.getRequestDispatcher("BuyProduct.jsp").forward(req, res);
            }
        }
    }
}
