package com.admin.servlet;

import com.DAO.ProdDAOImpl;
import com.DB.DBConnect;
import com.entity.ProductDtls;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/edit_prods")
public class EditProdsServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        try {

             int id = Integer.parseInt(req.getParameter("id"));
            String pname = req.getParameter("pname");
            String category = req.getParameter("category");
            String quan=req.getParameter("quan");
            String price = req.getParameter("price");
            String status = req.getParameter("status");
            
            ProductDtls pd=new ProductDtls();
            pd.setPid(id);
            pd.setPname(pname);
            pd.setCategory(category);
            pd.setQuan(quan);
            pd.setPrice(price);
            pd.setStatus(status);
            
            ProdDAOImpl dao=new ProdDAOImpl(DBConnect.getConn());
       
            boolean f=dao.updateEditProd(pd);
            
            HttpSession session = req.getSession();
            if (f) {

                session.setAttribute("succMsg", "Product Update Successfully");
                resp.sendRedirect("admin/allProduct.jsp");
            } else {
                session.setAttribute("failedMsg", "Product not Update Successfully");
                resp.sendRedirect("admin/allProduct.jsp");
            }
            
            

        } catch (Exception e) {
            e.printStackTrace();
        }

    }

}
