package com.user.servlet;

import com.DAO.UserDAOImpl;
import com.DB.DBConnect;
import com.entity.User;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet({"/login"})
public class LoginServlet extends HttpServlet {
   protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
      try {
         UserDAOImpl dao = new UserDAOImpl(DBConnect.getConn());
         HttpSession session = req.getSession();
         String email = req.getParameter("email");
         String password = req.getParameter("password");
         User us;
         if ("admin@gmail.com".equals(email) && "admin@123".equals(password)) {
            us = new User();
            us.setUname("admin");
            session.setAttribute("userobj", us);
            resp.sendRedirect("admin/home.jsp");
         } else {
            us = dao.login(email, password);
            if (us != null) {
               session.setAttribute("userobj", us);
            resp.sendRedirect("index.jsp");
            } else {
               session.setAttribute("failedMsg", "Email & Password Invalid");
               resp.sendRedirect("login.jsp");
          
            }
            
         }

    
         resp.sendRedirect("index.jsp");
      } catch (Exception var8) {
         var8.printStackTrace();
      }

   }
}