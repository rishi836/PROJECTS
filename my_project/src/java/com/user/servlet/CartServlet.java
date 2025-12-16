/**
 *
 * @authorMahi
 */
package com.user.servlet;

import com.DAO.CartDAOImpl;
import com.DAO.ProdDAOImpl;
import com.DB.DBConnect;
import com.entity.Cart;
import com.entity.ProductDtls;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        try {

            int pid = Integer.parseInt(req.getParameter("pid"));
            int uid = Integer.parseInt(req.getParameter("uid"));

            ProdDAOImpl dao = new ProdDAOImpl(DBConnect.getConn());
            ProductDtls pd = dao.getProdById(pid);


            Cart c = new Cart();
            c.setPid(pid);
            c.setUid(uid);
            c.setPname(pd.getPname());
            c.setCategory(pd.getCategory());
            c.setQuantity(pd.getQuan());
            c.setPrice(Double.parseDouble(pd.getPrice()));
            c.setTotalPrice(Double.parseDouble(pd.getPrice()));
            c.setPhoto(pd.getPhoto());

            CartDAOImpl dao2 = new CartDAOImpl(DBConnect.getConn());
            boolean f = dao2.addCart(c);

            HttpSession session = req.getSession();

            if (f) {
                session.setAttribute("succMsg", "Product added to cart");
                System.out.println("Product added Successfully..");
                resp.sendRedirect("cart.jsp");

            } else {
                session.setAttribute("failedMsg", "Product  not added successfully");
                System.out.println("Not Added");
                resp.sendRedirect("cart.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

    }

}
