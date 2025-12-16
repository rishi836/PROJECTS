package com.user.servlet;

import com.DAO.CartDAOImpl;
import com.DAO.OrderDAOImpl;
import com.DB.DBConnect;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/remove_order")
public class RemoveOrderServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        int id = Integer.parseInt(req.getParameter("id"));
  
        OrderDAOImpl dao = new OrderDAOImpl(DBConnect.getConn());
        boolean f = dao.deleteOrder(id);  

        HttpSession session = req.getSession();

        if (f) {
            // Success message
            session.setAttribute("succMsg", "Product Removed From Order");
            resp.sendRedirect("order.jsp");

        } else {

            session.setAttribute("failedMsg", "Failed to Remove Product From Order");
            resp.sendRedirect("order.jsp");
        }
    }
}
