/**
 *
 * @author Mahi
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

@WebServlet("/update_profile")
public class UpdateProfileServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        try {

            int uid = Integer.parseInt(req.getParameter("uid"));
            String uname = req.getParameter("fname");
            String email = req.getParameter("email");
            String phone = req.getParameter("phone");
            String pass = req.getParameter("password");

            User us = new User();
            us.setUid(uid);
            us.setUname(uname);
            us.setEmail(email);
            us.setPhone(phone);

            HttpSession session = req.getSession();

            UserDAOImpl dao = new UserDAOImpl(DBConnect.getConn());

            boolean f = dao.checkPassword(uid, pass);
            if (f) {

                boolean f2 = dao.updateProfile(us);
                if (f2) {
                    session.setAttribute("succMsg", "Profile Update Successfully");
                    resp.sendRedirect("edit_profile.jsp");

                } else {
                    session.setAttribute("failedMsg", "Profile Update not Successfully");
                    resp.sendRedirect("edit_profile.jsp");

                }

            } else {
                session.setAttribute("failedMsg", "Password is Incorrect");
                resp.sendRedirect("edit_profile.jsp");

            }
        } catch (Exception e) {
            e.printStackTrace();
        }

    }
}
