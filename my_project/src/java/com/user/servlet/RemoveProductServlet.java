package com.user.servlet;

import com.DAO.CartDAOImpl;
import com.DB.DBConnect;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/remove_product")
public class RemoveProductServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        int pid = Integer.parseInt(req.getParameter("pid"));
        int uid = Integer.parseInt(req.getParameter("uid"));
        int cid = Integer.parseInt(req.getParameter("cid"));

        CartDAOImpl dao = new CartDAOImpl(DBConnect.getConn());
        boolean f = dao.deleteProduct(pid, uid, cid);

        HttpSession session = req.getSession();

        if (f) {
            session.setAttribute("succMsg", "Product Removed From Cart");
            resp.sendRedirect("cart.jsp");

        } else {
            session.setAttribute("failedMsg", "Product Removed From Cart");
            resp.sendRedirect("cart.jsp");
        }

    }

}
