package com.pack1;
import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/cr")
public class CustomerRegisterServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        CustomerBean cb = new CustomerBean();
        cb.setC_uname(req.getParameter("cname"));
        cb.setC_pwd(req.getParameter("cpwd"));
        cb.setC_fname(req.getParameter("cfname"));
        cb.setC_lname(req.getParameter("clname"));
        cb.setC_addr(req.getParameter("caddr"));
        cb.setC_mid(req.getParameter("cmail"));
        cb.setC_phno(req.getParameter("cmbl"));

        int rowCount = new CustomerRegisterDAO().insertCustomer(cb);

        if (rowCount > 0) {
            HttpSession session = req.getSession();
            session.setAttribute("cbean", cb);
            req.setAttribute("msg", "Customer registered successfully!");
            req.getRequestDispatcher("CustomerHome.jsp").forward(req, res);
        } else {
            req.setAttribute("msg", "Customer registration failed!");
            req.getRequestDispatcher("CustomerRegister.html").forward(req, res);
        }
    }
}