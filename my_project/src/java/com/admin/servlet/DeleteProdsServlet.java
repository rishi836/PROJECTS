package com.admin.servlet;

import com.DAO.ProdDAOImpl;
import com.DB.DBConnect;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/delete")
public class DeleteProdsServlet extends HttpServlet{

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
      
        try {
            
            int id=Integer.parseInt(req.getParameter("id"));
            
            ProdDAOImpl dao=new ProdDAOImpl(DBConnect.getConn());
            boolean f=dao.deleteProd(id);
            
                
            HttpSession session = req.getSession();
            if (f) {

                session.setAttribute("succMsg", "Product Delete Successfully");
                resp.sendRedirect("admin/allProduct.jsp");
            } else {
                session.setAttribute("failedMsg", "Product not Delete Successfully");
                resp.sendRedirect("admin/allProduct.jsp");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
    }
    
    
    
}
