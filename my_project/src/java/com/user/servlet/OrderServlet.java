package com.user.servlet;

import com.DAO.CartDAOImpl;
import com.DAO.OrderDAOImpl;
import com.DB.DBConnect;
import com.entity.Cart;
import com.entity.Order;
import com.entity.ProductDtls;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/order")
public class OrderServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        try {

            int uid = Integer.parseInt(req.getParameter("uid"));

            String uname = req.getParameter("uname");
            String email = req.getParameter("email");
            String phone = req.getParameter("phone");
            String addr = req.getParameter("addr");
            String landmark = req.getParameter("landmark");
            String city = req.getParameter("city");
            String state = req.getParameter("state");
            String pincode = req.getParameter("pincode");
            String payment = req.getParameter("payment");

            String fulladdr = addr + "," + landmark + "," + city + "," + state + "," + pincode;

            HttpSession session = req.getSession();

            CartDAOImpl dao = new CartDAOImpl(DBConnect.getConn());

            List<Cart> list = dao.getProductByUser(uid);
//add item
            if (list.isEmpty()) {
                resp.sendRedirect("cart.jsp");
                session.setAttribute("failedMsg", "Please add Product");

            } else {

                OrderDAOImpl dao2 = new OrderDAOImpl(DBConnect.getConn());

                Order o = null;

                ArrayList<Order> orderlist = new ArrayList<Order>();

                Random r = new Random();

                for (Cart c : list) {
                    o = new Order();
                    o.setOrder_id("9356831302" + r.nextInt(1000));
                    o.setUname(uname);
                    o.setEmail(email);
                    o.setPhone(phone);
                    o.setFulladdr(fulladdr);
                    o.setPname(c.getPname());
                    o.setQuantity(c.getQuantity());
                    o.setPrice(c.getPrice() + "");
                    o.setPayment(payment);
                    orderlist.add(o);
                }
// payment method
                if ("no_select".equals(payment)) {
                    session.setAttribute("failedMsg", "Please Select Payment Method");
                    resp.sendRedirect("cart.jsp");
                } else {
                    boolean f = dao2.saveOrder(orderlist);
                    if (f) {
                        resp.sendRedirect("OrderSuccess.jsp");
                        System.out.println("Order Success");
                    } else {
                        session.setAttribute("failedMsg", "Your Order Failed");
                        resp.sendRedirect("cart.jsp");
                        System.out.println("Failed Order");
                    }
                }

            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
