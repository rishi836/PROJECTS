package com.admin.servlet;

import com.DAO.OrderDAOImpl;
import com.DB.DBConnect;
import com.entity.Order;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
@WebServlet("/bill")
public class BillServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            OrderDAOImpl dao = new OrderDAOImpl(DBConnect.getConn());

            HttpSession session = req.getSession();
            String email = req.getParameter("email");

            List<Order> orderList = (List<Order>) dao.bill(email);
            if (!orderList.isEmpty()) {
                session.setAttribute("orderList", orderList);
                resp.sendRedirect("admin/bill1.jsp");
            } else {
                session.setAttribute("failedMsg", "This Email has not placed any orders.");
                resp.sendRedirect("admin/bill.jsp");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
