package com.pack1;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/buy")
public class BuyProductServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null) {
            throw new RuntimeException("Session Expired");
        } else {
            String pcode = req.getParameter("pcode");
            ArrayList<ProductBean> al = (ArrayList<ProductBean>) session.getAttribute("productList");
            Iterator<ProductBean> i = al.iterator();
            ProductBean pb = null;

            while (i.hasNext()) {
                pb = i.next();
                if (pcode.equals(pb.getP_code())) {
                    break;
                }
            }

            // Pass product bean to BuyProduct.jsp for confirmation/payment
            req.setAttribute("p_bean", pb);
            req.getRequestDispatcher("BuyProduct.jsp").forward(req, res);
        }
    }
}
