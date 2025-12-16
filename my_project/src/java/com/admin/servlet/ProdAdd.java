package com.admin.servlet;

import com.DAO.ProdDAOImpl;
import com.DB.DBConnect;
import com.entity.ProductDtls;
import java.io.File;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

@WebServlet("/add_prods")
@MultipartConfig
public class ProdAdd extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            String pname = req.getParameter("pname");
            String category = req.getParameter("category");
            String quan=req.getParameter("quan");
            String price = req.getParameter("price");
            String status = req.getParameter("status");
            Part part = req.getPart("pimg");
            String fileName = part.getSubmittedFileName();

            ProductDtls pd = new ProductDtls(pname, category,quan, price, status, fileName);

            ProdDAOImpl dao = new ProdDAOImpl(DBConnect.getConn());

            boolean f = dao.addProds(pd);

            HttpSession session = req.getSession();
            if (f) {

                String path = getServletContext().getRealPath("") + "veg_imgs";
                File fl = new File(path);

                part.write(path + File.separator + fileName);

                session.setAttribute("succMsg", "Product added Successfully");
                resp.sendRedirect("admin/allProduct.jsp");
            } else {
                session.setAttribute("failedMsg", "Product already exist");
                resp.sendRedirect("admin/allProduct.jsp");
            }

        } catch (Exception e) {
            
            e.printStackTrace();
        }
        
    }

}
