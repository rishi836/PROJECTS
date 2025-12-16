/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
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

/**
 *
 * @author Mahi
 */
@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        try {
            String uname = req.getParameter("fname");
            String email = req.getParameter("email");
            String phone = req.getParameter("phone");
            String pass = req.getParameter("password");
            String check = req.getParameter("checkbox");

            //  System.out.println(uname+" "+email+" "+phone+" "+pass+" "+check);
            User us = new User();
            us.setUname(uname);
            us.setEmail(email);
            us.setPhone(phone);
            us.setPass(pass);

            HttpSession session = req.getSession();

            if (check != null) {
                UserDAOImpl dao = new UserDAOImpl(DBConnect.getConn());
                boolean f = dao.userRegister(us);
                if (f) {
                    session.setAttribute("succMsg", "Registeration Successfully");
                    resp.sendRedirect("register.jsp");
                    // System.out.println("Register Successfully");
                } else {
                    session.setAttribute("failedMsg", "Email already Exist try Different email address");
                    resp.sendRedirect("register.jsp");
                    //System.out.println("Register unsuccessfully");
                }
            } else {
                session.setAttribute("failedMsg", "please check agree & terms Conditions");
                resp.sendRedirect("register.jsp");
                // System.out.println("please check agree & terms Conditions");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

    }

}
