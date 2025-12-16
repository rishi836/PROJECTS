package com.admin.servlet;

import com.DAO.OrderDAOImpl;
import com.DB.DBConnect;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/del")
public class DeleteOrderServlet extends HttpServlet{

  
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        int id = Integer.parseInt(req.getParameter("id"));
  
        OrderDAOImpl dao = new OrderDAOImpl(DBConnect.getConn());
        boolean f = dao.deleteOrder(id);  

        HttpSession session = req.getSession();

        if (f) {
            // Success message
            session.setAttribute("succMsg", "Product Removed From Order");
            resp.sendRedirect("admin/orders.jsp");

                System.out.println("delete");
        } else {

            session.setAttribute("failedMsg", "Failed to Remove Product From Order");
           resp.sendRedirect("orders.jsp");
             System.out.println("delete not delete");
        }
    }
    
    
    
}

