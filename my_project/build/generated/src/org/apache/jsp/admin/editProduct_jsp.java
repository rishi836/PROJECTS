package org.apache.jsp.admin;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import com.entity.ProductDtls;
import com.DB.DBConnect;
import com.DAO.ProdDAOImpl;

public final class editProduct_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

  static {
    _jspx_dependants = new java.util.ArrayList<String>(2);
    _jspx_dependants.add("/admin/navbar.jsp");
    _jspx_dependants.add("/admin/footer.jsp");
  }

  private org.apache.jasper.runtime.TagHandlerPool _jspx_tagPool_c_redirect_url_nobody;
  private org.apache.jasper.runtime.TagHandlerPool _jspx_tagPool_c_if_test;

  private org.glassfish.jsp.api.ResourceInjector _jspx_resourceInjector;

  public java.util.List<String> getDependants() {
    return _jspx_dependants;
  }

  public void _jspInit() {
    _jspx_tagPool_c_redirect_url_nobody = org.apache.jasper.runtime.TagHandlerPool.getTagHandlerPool(getServletConfig());
    _jspx_tagPool_c_if_test = org.apache.jasper.runtime.TagHandlerPool.getTagHandlerPool(getServletConfig());
  }

  public void _jspDestroy() {
    _jspx_tagPool_c_redirect_url_nobody.release();
    _jspx_tagPool_c_if_test.release();
  }

  public void _jspService(HttpServletRequest request, HttpServletResponse response)
        throws java.io.IOException, ServletException {

    PageContext pageContext = null;
    HttpSession session = null;
    ServletContext application = null;
    ServletConfig config = null;
    JspWriter out = null;
    Object page = this;
    JspWriter _jspx_out = null;
    PageContext _jspx_page_context = null;

    try {
      response.setContentType("text/html;charset=UTF-8");
      pageContext = _jspxFactory.getPageContext(this, request, response,
      			null, true, 8192, true);
      _jspx_page_context = pageContext;
      application = pageContext.getServletContext();
      config = pageContext.getServletConfig();
      session = pageContext.getSession();
      out = pageContext.getOut();
      _jspx_out = out;
      _jspx_resourceInjector = (org.glassfish.jsp.api.ResourceInjector) application.getAttribute("com.sun.appserv.jsp.resource.injector");

      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("<!DOCTYPE html>\n");
      out.write("<html>\n");
      out.write("\n");
      out.write("    <head>\n");
      out.write("        <title> edit Product</title>\n");
      out.write("        ");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("<!DOCTYPE html>\n");
      out.write("<html>\n");
      out.write("    <head>\n");
      out.write("        <meta http-equiv=\"Content-Type\" content=\"text/html; charset=UTF-8\">\n");
      out.write("        <title>Navbar</title>\n");
      out.write("        <link href=\"https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css\" rel=\"stylesheet\">\n");
      out.write("        <link href=\"https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css\" rel=\"stylesheet\">\n");
      out.write("    </head>\n");
      out.write("    <body>\n");
      out.write("        <style>\n");
      out.write("            * {\n");
      out.write("                margin: 0;\n");
      out.write("                padding: 0;\n");
      out.write("                box-sizing: border-box;\n");
      out.write("                font-family: 'Arial', sans-serif;\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            header {\n");
      out.write("                height: 70px;\n");
      out.write("                width: 100%;\n");
      out.write("                background-image: linear-gradient(to top, #0fd850 0%, #f9f047 100%);\n");
      out.write("                display: flex;\n");
      out.write("                align-items: center;\n");
      out.write("                justify-content: space-between;\n");
      out.write("                padding: 0 20px;\n");
      out.write("                box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            .container {\n");
      out.write("                width: 100%;\n");
      out.write("                display: flex;\n");
      out.write("                align-items: center;\n");
      out.write("                justify-content: space-between;\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            .logo {\n");
      out.write("                font-size: 28px;\n");
      out.write("                font-weight: bold;\n");
      out.write("                color: rgb(14, 10, 10);\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            nav ul {\n");
      out.write("                list-style: none;\n");
      out.write("                display: flex;\n");
      out.write("                align-items: center;\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            nav ul li {\n");
      out.write("                margin-right: 30px;\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            nav ul li a {\n");
      out.write("                text-decoration: none;\n");
      out.write("                color: rgb(14, 10, 10);\n");
      out.write("                font-size: 18px;\n");
      out.write("                font-weight: bold;\n");
      out.write("                transition: color 0.3s ease;\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            nav ul li a:hover {\n");
      out.write("                color: rgb(234, 228, 236);\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            .custom-btn {\n");
      out.write("                display: inline-flex;\n");
      out.write("                align-items: center;\n");
      out.write("                justify-content: center;\n");
      out.write("                padding: 10px 20px;\n");
      out.write("                font-size: 16px;\n");
      out.write("                font-weight: bold;\n");
      out.write("                color: #fff;\n");
      out.write("                text-decoration: none;\n");
      out.write("                border-radius: 5px;\n");
      out.write("                transition: all 0.3s ease;\n");
      out.write("                box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            .custom-btn i {\n");
      out.write("                margin-right: 8px;\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            .btn-success {\n");
      out.write("                background-color: #28a745;\n");
      out.write("                color: black;\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            .btn-success:hover {\n");
      out.write("                background-color: #218838;\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            .btn-primary {\n");
      out.write("                background-color: #007bff;\n");
      out.write("                color: black;\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            .btn-primary:hover {\n");
      out.write("                background-color: #0056b3;\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            </style>\n");
      out.write("\n");
      out.write("        <header>\n");
      out.write("            <div class=\"container\">\n");
      out.write("                <h2 class=\"logo\"><i class=\"fas fa-seedling\"></i> Online Vegetable Store</h2>\n");
      out.write("\n");
      out.write("                <nav>\n");
      out.write("                    <ul class=\"nav-list\">\n");
      out.write("                        <li><a href=\"home.jsp\"><i class=\"fa fa-home\"></i> Home</a></li>\n");
      out.write("\n");
      out.write("                        <div class=\"loginbtn\">\n");
      out.write("                            ");
      if (_jspx_meth_c_if_0(_jspx_page_context))
        return;
      out.write("\n");
      out.write("\n");
      out.write("                            ");
      if (_jspx_meth_c_if_1(_jspx_page_context))
        return;
      out.write("\n");
      out.write("                        </div>\n");
      out.write("                    </ul>\n");
      out.write("                </nav>\n");
      out.write("            </div>\n");
      out.write("        </header>\n");
      out.write("\n");
      out.write("       \n");
      out.write("    </body>\n");
      out.write("</html>\n");
      out.write("\n");
      out.write("        ");
      if (_jspx_meth_c_if_2(_jspx_page_context))
        return;
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("        <style>\n");
      out.write("            * {\n");
      out.write("                margin: 0;\n");
      out.write("                padding: 0;\n");
      out.write("                font-family: 'Arial', sans-serif;\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            section {\n");
      out.write("                display: flex;\n");
      out.write("                justify-content: center;\n");
      out.write("                align-items: center;\n");
      out.write("                min-height: 100vh;\n");
      out.write("                width: 100%;\n");
      out.write("                background: url(\"images/3667922.jpg\") no-repeat;\n");
      out.write("                background-position: center;\n");
      out.write("                background-size: cover;\n");
      out.write("                animation: moveBackground 20s linear infinite; /* animation name, duration, and loop */\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            /*            @keyframes moveBackground {\n");
      out.write("                            0% {\n");
      out.write("                                background-position: center center;\n");
      out.write("                            }\n");
      out.write("                            50% {\n");
      out.write("                                background-position: left top;\n");
      out.write("                            }\n");
      out.write("                            100% {\n");
      out.write("                                background-position: center center;\n");
      out.write("                            }\n");
      out.write("                        }*/\n");
      out.write("\n");
      out.write("\n");
      out.write("            /*            .form-box {\n");
      out.write("                            padding-top: 20px;\n");
      out.write("                            width: 100%;\n");
      out.write("                            max-width: 500px;\n");
      out.write("                            height: auto;\n");
      out.write("                            background: transparent;\n");
      out.write("                            border: 3px solid black;\n");
      out.write("                            border-radius: 20px;\n");
      out.write("                            backdrop-filter: blur(10px);\n");
      out.write("                        }*/\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("            .form-box {\n");
      out.write("                padding-top: 30px;\n");
      out.write("                padding-bottom: 30px;\n");
      out.write("                padding-left: 10px;\n");
      out.write("                padding-right: 10px;\n");
      out.write("                position: relative;\n");
      out.write("                width: auto;\n");
      out.write("                height: auto;\n");
      out.write("                /* background-image: linear-gradient(to top, #0fd850 0%, #f9f047 100%); */\n");
      out.write("                background: transparent;\n");
      out.write("                border: 3px solid black;\n");
      out.write("                border-radius: 20px;\n");
      out.write("                backdrop-filter: blur(10px);\n");
      out.write("\n");
      out.write("                justify-content: center;\n");
      out.write("                align-items: center;\n");
      out.write("            }\n");
      out.write("\n");
      out.write("\n");
      out.write("            h2 {\n");
      out.write("                padding-top: 10px;\n");
      out.write("                font-size: 2em;\n");
      out.write("                color: black;\n");
      out.write("                text-align: center;\n");
      out.write("            }\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("            .inputbox {\n");
      out.write("                position: relative;\n");
      out.write("                margin: 30px 0 ;\n");
      out.write("                width: 350px;\n");
      out.write("                border-bottom: 1px solid black;\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            .inputbox label {\n");
      out.write("                position: absolute;\n");
      out.write("                /*                top: 50%;*/\n");
      out.write("                padding-top: 50px;\n");
      out.write("                left: 8px;\n");
      out.write("                transform: translateY(-50%);\n");
      out.write("                color: black;\n");
      out.write("                font-size: 1.2em;\n");
      out.write("                pointer-events: none;\n");
      out.write("                transition: 0.5s ease;\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            .inputbox input {\n");
      out.write("                width: 100%;\n");
      out.write("                height: 40px;\n");
      out.write("                background: transparent;\n");
      out.write("                border: none;\n");
      out.write("                outline: none;\n");
      out.write("                font-size: 1em;\n");
      out.write("                padding: 0 35px 0 5px;\n");
      out.write("                color: black;\n");
      out.write("            }\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("            /*            .inputbox input:focus~label,\n");
      out.write("                        .inputbox input:valid~label {\n");
      out.write("                            top: -10px;\n");
      out.write("                            left: 5px;\n");
      out.write("                            font-size: 1em;\n");
      out.write("            \n");
      out.write("                        }*/\n");
      out.write("\n");
      out.write("\n");
      out.write("            .inputbox ion-icon {\n");
      out.write("                position: absolute;\n");
      out.write("                right: 8px;\n");
      out.write("                color: black;\n");
      out.write("                font-size: 1.2em;\n");
      out.write("                top: 20px;\n");
      out.write("            }\n");
      out.write("\n");
      out.write("\n");
      out.write("            .form-group {\n");
      out.write("                margin-bottom: 15px;\n");
      out.write("            }\n");
      out.write("            button {\n");
      out.write("                padding-left: 10px;\n");
      out.write("                /*                justify-content: center;*/\n");
      out.write("                width: 350px;\n");
      out.write("                height: 40px;\n");
      out.write("                border-radius: 40px;\n");
      out.write("                background-image: linear-gradient(-20deg, #b721ff 0%, #21d4fd 100%);\n");
      out.write("                border: none;\n");
      out.write("                outline: none;\n");
      out.write("                cursor: pointer;\n");
      out.write("                font-size: 1em;\n");
      out.write("                font-weight: 600;\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            .register {\n");
      out.write("                font-size: 0.9em;\n");
      out.write("                color: black;\n");
      out.write("                text-align: center;\n");
      out.write("                margin: 25px 0 10px;\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            .register p a {\n");
      out.write("                text-decoration: none;\n");
      out.write("                color: #000;\n");
      out.write("                font-weight: 600;\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            .register p a:hover {\n");
      out.write("                text-decoration: underline;\n");
      out.write("\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            .succMsg, .failedMsg {\n");
      out.write("                text-align: center;\n");
      out.write("\n");
      out.write("\n");
      out.write("                margin: 20px 0; \n");
      out.write("            }\n");
      out.write("\n");
      out.write("            .succMsg {\n");
      out.write("                color: black; \n");
      out.write("            }\n");
      out.write("\n");
      out.write("            .failedMsg {\n");
      out.write("                color: black; \n");
      out.write("            }\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("        </style>\n");
      out.write("    </head>\n");
      out.write("\n");
      out.write("\n");
      out.write("    ");

        int id = Integer.parseInt(request.getParameter("id"));
        ProdDAOImpl dao = new ProdDAOImpl(DBConnect.getConn());
        ProductDtls pd = dao.getProdById(id);

    
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("    <form action=\"../edit_prods\" method=\"post\">\n");
      out.write("\n");
      out.write("        <body>\n");
      out.write("            <section>\n");
      out.write("                <div class=\"form-box\">\n");
      out.write("                    <div class=\"form-value\">\n");
      out.write("\n");
      out.write("                        <h2> Update Product</h2>\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("                        <!-- Product Id -->\n");
      out.write("\n");
      out.write("\n");
      out.write("                        <input type=\"hidden\" name=\"id\" required value=\"");
      out.print(pd.getPid());
      out.write("\">\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("                        <!-- Product Name -->\n");
      out.write("                        <div class=\"inputbox\">\n");
      out.write("                            <label for=\"pname\">Product Name</label><br><br>\n");
      out.write("                            <input type=\"text\" name=\"pname\" required value=\"");
      out.print(pd.getPname());
      out.write("\">\n");
      out.write("\n");
      out.write("                        </div>\n");
      out.write("\n");
      out.write("                        <!-- Category -->\n");
      out.write("                        <div class=\"inputbox\">\n");
      out.write("                            <label for=\"category\">Category</label><br><br><br>\n");
      out.write("\n");
      out.write("                            <select id=\"category\" name=\"category\" required style=\"width: 250px; height: 30px; font-size: 16px;\n");
      out.write("                                    border-radius: 5px; background: transparent;\">\n");
      out.write("                                <option value=\"\">Select Category</option>\n");
      out.write("                                <option value=\"Leafy Greens\" ");
      out.print( "Leafy Greens".equals(pd.getCategory()) ? "selected" : "");
      out.write(">Leafy Greens</option>\n");
      out.write("                                <option value=\"Fruiting Vegetables\" ");
      out.print( "Fruiting Vegetables".equals(pd.getCategory()) ? "selected" : "");
      out.write(">Fruiting Vegetables</option>\n");
      out.write("                                <option value=\"Root Vegetables\" ");
      out.print( "Root Vegetables".equals(pd.getCategory()) ? "selected" : "");
      out.write(">Root Vegetables</option>\n");
      out.write("                                <option value=\"Fruits\" ");
      out.print( "Fruits".equals(pd.getCategory()) ? "selected" : "");
      out.write(">Fruits</option>\n");
      out.write("\n");
      out.write("                            </select>\n");
      out.write("\n");
      out.write("                            <!--                            <select id=\"category\" name=\"category\" required style=\"width: 250px; height: 30px; font-size: 16px;\n");
      out.write("                                                                border-radius: 5px;  background: transparent;\" >\n");
      out.write("                                                            <option value=\"\">Select Category</option>\n");
      out.write("                                                            <option value=\"Leafy Greens\">Leafy Greens</option>\n");
      out.write("                                                            <option value=\"Root Vegetables\">Root Vegetables</option>\n");
      out.write("                                                            <option value=\"Fruiting Vegetables\">Fruiting Vegetables</option>\n");
      out.write("                                                            <option value=\"Cruciferous Vegetables\">Cruciferous Vegetables</option>\n");
      out.write("                                                            <option value=\"Allium Vegetables\">Allium Vegetables</option>\n");
      out.write("                                                            <option value=\"Exotic/Seasonal Vegetables\">Exotic/Seasonal Vegetables</option>\n");
      out.write("                                                            <option value=\"Herbs\">Herbs</option>\n");
      out.write("                                                            <option value=\"Fresh Cut Vegetables\">Fresh Cut Vegetables</option>\n");
      out.write("                                                            <option value=\"Organic Vegetables\">Organic Vegetables</option>\n");
      out.write("                                                            <option value=\"Frozen Vegetables\">Frozen Vegetables</option>\n");
      out.write("                                                            <option value=\"Pickled & Preserved Vegetables\">Pickled & Preserved Vegetables</option>\n");
      out.write("                                                        </select>-->\n");
      out.write("                        </div>\n");
      out.write("\n");
      out.write("                                <div class=\"inputbox\">\n");
      out.write("                                    <label for=\"quan\">Quantity</label><br><br><br>\n");
      out.write("                                    <select id=\"quan\" name=\"quan\" required style=\"width: 250px; height: 30px; font-size: 16px;\n");
      out.write("                                            border-radius: 5px; background: transparent;\">\n");
      out.write("                                        <option value=\"1 piece\" ");
      out.print( "1 piece".equals(pd.getQuan()) ? "selected" : "");
      out.write(">1 piece</option>\n");
      out.write("                                        <option value=2 piece\"");
      out.print( "2 piece".equals(pd.getQuan()) ? "selected" : "");
      out.write(">2 piece</option>\n");
      out.write("                                        <option value=\"3 piece\"");
      out.print( "3 piece".equals(pd.getQuan()) ? "selected" : "");
      out.write(">3 piece</option>\n");
      out.write("                                         <option value=\"1 dozen\" ");
      out.print( "1 dozen".equals(pd.getQuan()) ? "selected" : "");
      out.write(">1 dozen</option>\n");
      out.write("                                        <option value=\"2 dozen\"");
      out.print( "2 dozen".equals(pd.getQuan()) ? "selected" : "");
      out.write(">2 dozen</option>\n");
      out.write("                                        <option value=\"3 dozen\"");
      out.print( "3 dozen".equals(pd.getQuan()) ? "selected" : "");
      out.write(">3 dozen</option>\n");
      out.write("                                         <option value=\"1 kg\" ");
      out.print( "1 kg".equals(pd.getQuan()) ? "selected" : "");
      out.write(">1 kg</option>\n");
      out.write("                                        <option value=\"2 kg\"");
      out.print( "2 kg".equals(pd.getQuan()) ? "selected" : "");
      out.write(">2 kg</option>\n");
      out.write("                                        <option value=\"3 kg\"");
      out.print( "3 kg".equals(pd.getQuan()) ? "selected" : "");
      out.write(">3 kg</option>\n");
      out.write("                                    </select>\n");
      out.write("                                    \n");
      out.write("                                </div>\n");
      out.write("\n");
      out.write("                        <!-- Price -->\n");
      out.write("                        <div class=\"inputbox\">\n");
      out.write("                            <label for=\"price\">Price </label><br><br>\n");
      out.write("                            <input type=\"number\" id=\"price\" name=\"price\" step=\"1\" required   value=\"");
      out.print(pd.getPrice());
      out.write("\">\n");
      out.write("                        </div>\n");
      out.write("\n");
      out.write("\n");
      out.write("                        <!-- Status -->\n");
      out.write("                        <div class=\"inputbox\">\n");
      out.write("                            <label for=\"status\">Status</label><br><br><br>\n");
      out.write("                            <select name=\"status\" id=\"status\" required \n");
      out.write("                                    style=\"width: 150px; height: 30px; font-size: 16px; border-radius: 5px; background: transparent;\">\n");
      out.write("                                ");

                                    // Determine which option should be selected
                                    String status = pd.getStatus();
                                
      out.write("\n");
      out.write("                                <option value=\"Active\" ");
      out.print( "Active".equals(status) ? "selected" : "");
      out.write(">Active</option>\n");
      out.write("                                <option value=\"Inactive\" ");
      out.print( "Inactive".equals(status) ? "selected" : "");
      out.write(">Inactive</option>\n");
      out.write("                            </select>\n");
      out.write("                        </div>\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("                        </select>\n");
      out.write("                    </div>\n");
      out.write("\n");
      out.write("\n");
      out.write("                    <!-- Image Upload -->\n");
      out.write("                    <!--\n");
      out.write("                                    <div class=\"inputbox\">\n");
      out.write("                                            <label for=\"productImage\">Upload Image</label><br><br>\n");
      out.write("                                            <img src=\"/my_project/veg_imgs/");
      out.print(pd.getPhoto());
      out.write("\" alt=\"Current Product Image\" \n");
      out.write("                                                 style=\"width: 100px; height: 85px; margin-bottom: 10px; margin-left: 10px;\">\n");
      out.write("                                            <input type=\"file\" id=\"productImage\" name=\"pimg\" accept=\"image/*\"\n");
      out.write("                                                   style=\"width: 100%; height: 40px; font-size: 16px; border-radius: 5px; background: transparent;\">\n");
      out.write("                                        </div>\n");
      out.write("                    -->\n");
      out.write("\n");
      out.write("                    <!--\n");
      out.write("                                            <div class=\"inputbox\">\n");
      out.write("                                                <label for=\"productImage\">Upload Image</label><br><br><br>\n");
      out.write("                                                <input type=\"file\" id=\"productImage\" name=\"pimg\" accept=\"image/*\" required   \n");
      out.write("                                                       style=\"width: 100%; height: 40px; font-size: 16px; border-radius: 5px; \n");
      out.write("                                                       background: transparent; \">\n");
      out.write("                                            </div>-->\n");
      out.write("\n");
      out.write("                    <button type=\"submit\">Edit Product</button>\n");
      out.write("\n");
      out.write("\n");
      out.write("                </div>\n");
      out.write("            </section>\n");
      out.write("        </body>\n");
      out.write("    </form>\n");
      out.write("    ");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("<!DOCTYPE html>\n");
      out.write("<html>\n");
      out.write("    <head>\n");
      out.write("        <meta http-equiv=\"Content-Type\" content=\"text/html; charset=UTF-8\">\n");
      out.write("        <title>JSP Page</title>\n");
      out.write("    </head>\n");
      out.write("    <body>\n");
      out.write("        <style>\n");
      out.write("\n");
      out.write("            * {\n");
      out.write("                margin: 0;\n");
      out.write("                padding: 0;\n");
      out.write("                box-sizing: border-box;\n");
      out.write("                font-family: 'Arial', sans-serif;\n");
      out.write("            }\n");
      out.write("            \n");
      out.write("            footer {\n");
      out.write("                background-image: linear-gradient(to top, #0fd850 0%, #f9f047 100%);\n");
      out.write("                color: black;\n");
      out.write("                text-align: center;\n");
      out.write("                padding: 20px 0;\n");
      out.write("                position: relative;\n");
      out.write("                bottom: 0;\n");
      out.write("                width: 100%;\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            footer h4 {\n");
      out.write("                font-size: 18px;\n");
      out.write("                margin: 0;\n");
      out.write("                font-weight: normal;\n");
      out.write("            }\n");
      out.write("        </style>\n");
      out.write("        <footer>\n");
      out.write("\n");
      out.write("            <h4>© 2025 Copyright : Design and Developed by Mallinath and Vinayak</h4>\n");
      out.write("        </footer>\n");
      out.write("    </body>\n");
      out.write("</html>\n");
      out.write("\n");
      out.write("</html>\n");
      out.write("\n");
      out.write("\n");
    } catch (Throwable t) {
      if (!(t instanceof SkipPageException)){
        out = _jspx_out;
        if (out != null && out.getBufferSize() != 0)
          out.clearBuffer();
        if (_jspx_page_context != null) _jspx_page_context.handlePageException(t);
        else throw new ServletException(t);
      }
    } finally {
      _jspxFactory.releasePageContext(_jspx_page_context);
    }
  }

  private boolean _jspx_meth_c_if_0(PageContext _jspx_page_context)
          throws Throwable {
    PageContext pageContext = _jspx_page_context;
    JspWriter out = _jspx_page_context.getOut();
    //  c:if
    org.apache.taglibs.standard.tag.rt.core.IfTag _jspx_th_c_if_0 = (org.apache.taglibs.standard.tag.rt.core.IfTag) _jspx_tagPool_c_if_test.get(org.apache.taglibs.standard.tag.rt.core.IfTag.class);
    _jspx_th_c_if_0.setPageContext(_jspx_page_context);
    _jspx_th_c_if_0.setParent(null);
    _jspx_th_c_if_0.setTest(((java.lang.Boolean) org.apache.jasper.runtime.PageContextImpl.evaluateExpression("${not empty userobj}", java.lang.Boolean.class, (PageContext)_jspx_page_context, null)).booleanValue());
    int _jspx_eval_c_if_0 = _jspx_th_c_if_0.doStartTag();
    if (_jspx_eval_c_if_0 != javax.servlet.jsp.tagext.Tag.SKIP_BODY) {
      do {
        out.write("\n");
        out.write("                                <a href=\"#\" class=\"custom-btn btn-success\">\n");
        out.write("                                    <i class=\"fa-solid fa-user\"></i> ");
        out.write((java.lang.String) org.apache.jasper.runtime.PageContextImpl.evaluateExpression("${userobj.uname}", java.lang.String.class, (PageContext)_jspx_page_context, null));
        out.write("\n");
        out.write("                                </a>\n");
        out.write("\n");
        out.write("                                 <a href=\"../logout\" class=\"custom-btn btn-primary\" >\n");
        out.write("                                    <i class=\"fa-solid fa-right-to-bracket\"></i> Logout\n");
        out.write("                                </a>\n");
        out.write("                            ");
        int evalDoAfterBody = _jspx_th_c_if_0.doAfterBody();
        if (evalDoAfterBody != javax.servlet.jsp.tagext.BodyTag.EVAL_BODY_AGAIN)
          break;
      } while (true);
    }
    if (_jspx_th_c_if_0.doEndTag() == javax.servlet.jsp.tagext.Tag.SKIP_PAGE) {
      _jspx_tagPool_c_if_test.reuse(_jspx_th_c_if_0);
      return true;
    }
    _jspx_tagPool_c_if_test.reuse(_jspx_th_c_if_0);
    return false;
  }

  private boolean _jspx_meth_c_if_1(PageContext _jspx_page_context)
          throws Throwable {
    PageContext pageContext = _jspx_page_context;
    JspWriter out = _jspx_page_context.getOut();
    //  c:if
    org.apache.taglibs.standard.tag.rt.core.IfTag _jspx_th_c_if_1 = (org.apache.taglibs.standard.tag.rt.core.IfTag) _jspx_tagPool_c_if_test.get(org.apache.taglibs.standard.tag.rt.core.IfTag.class);
    _jspx_th_c_if_1.setPageContext(_jspx_page_context);
    _jspx_th_c_if_1.setParent(null);
    _jspx_th_c_if_1.setTest(((java.lang.Boolean) org.apache.jasper.runtime.PageContextImpl.evaluateExpression("${empty userobj}", java.lang.Boolean.class, (PageContext)_jspx_page_context, null)).booleanValue());
    int _jspx_eval_c_if_1 = _jspx_th_c_if_1.doStartTag();
    if (_jspx_eval_c_if_1 != javax.servlet.jsp.tagext.Tag.SKIP_BODY) {
      do {
        out.write("\n");
        out.write("                                <a href=\"/my_project/login.jsp\" class=\"custom-btn btn-success\">\n");
        out.write("                                    <i class=\"fa-solid fa-right-to-bracket\"></i> Login\n");
        out.write("                                </a>\n");
        out.write("\n");
        out.write("                                <a href=\"/my_project/register.jsp\" class=\"custom-btn btn-primary\">\n");
        out.write("                                    <i class=\"fa-solid fa-user-plus\"></i> Register\n");
        out.write("                                </a>\n");
        out.write("                            ");
        int evalDoAfterBody = _jspx_th_c_if_1.doAfterBody();
        if (evalDoAfterBody != javax.servlet.jsp.tagext.BodyTag.EVAL_BODY_AGAIN)
          break;
      } while (true);
    }
    if (_jspx_th_c_if_1.doEndTag() == javax.servlet.jsp.tagext.Tag.SKIP_PAGE) {
      _jspx_tagPool_c_if_test.reuse(_jspx_th_c_if_1);
      return true;
    }
    _jspx_tagPool_c_if_test.reuse(_jspx_th_c_if_1);
    return false;
  }

  private boolean _jspx_meth_c_if_2(PageContext _jspx_page_context)
          throws Throwable {
    PageContext pageContext = _jspx_page_context;
    JspWriter out = _jspx_page_context.getOut();
    //  c:if
    org.apache.taglibs.standard.tag.rt.core.IfTag _jspx_th_c_if_2 = (org.apache.taglibs.standard.tag.rt.core.IfTag) _jspx_tagPool_c_if_test.get(org.apache.taglibs.standard.tag.rt.core.IfTag.class);
    _jspx_th_c_if_2.setPageContext(_jspx_page_context);
    _jspx_th_c_if_2.setParent(null);
    _jspx_th_c_if_2.setTest(((java.lang.Boolean) org.apache.jasper.runtime.PageContextImpl.evaluateExpression("${empty userobj}", java.lang.Boolean.class, (PageContext)_jspx_page_context, null)).booleanValue());
    int _jspx_eval_c_if_2 = _jspx_th_c_if_2.doStartTag();
    if (_jspx_eval_c_if_2 != javax.servlet.jsp.tagext.Tag.SKIP_BODY) {
      do {
        out.write("\n");
        out.write("            ");
        if (_jspx_meth_c_redirect_0((javax.servlet.jsp.tagext.JspTag) _jspx_th_c_if_2, _jspx_page_context))
          return true;
        out.write("\n");
        out.write("        ");
        int evalDoAfterBody = _jspx_th_c_if_2.doAfterBody();
        if (evalDoAfterBody != javax.servlet.jsp.tagext.BodyTag.EVAL_BODY_AGAIN)
          break;
      } while (true);
    }
    if (_jspx_th_c_if_2.doEndTag() == javax.servlet.jsp.tagext.Tag.SKIP_PAGE) {
      _jspx_tagPool_c_if_test.reuse(_jspx_th_c_if_2);
      return true;
    }
    _jspx_tagPool_c_if_test.reuse(_jspx_th_c_if_2);
    return false;
  }

  private boolean _jspx_meth_c_redirect_0(javax.servlet.jsp.tagext.JspTag _jspx_th_c_if_2, PageContext _jspx_page_context)
          throws Throwable {
    PageContext pageContext = _jspx_page_context;
    JspWriter out = _jspx_page_context.getOut();
    //  c:redirect
    org.apache.taglibs.standard.tag.rt.core.RedirectTag _jspx_th_c_redirect_0 = (org.apache.taglibs.standard.tag.rt.core.RedirectTag) _jspx_tagPool_c_redirect_url_nobody.get(org.apache.taglibs.standard.tag.rt.core.RedirectTag.class);
    _jspx_th_c_redirect_0.setPageContext(_jspx_page_context);
    _jspx_th_c_redirect_0.setParent((javax.servlet.jsp.tagext.Tag) _jspx_th_c_if_2);
    _jspx_th_c_redirect_0.setUrl("/login.jsp");
    int _jspx_eval_c_redirect_0 = _jspx_th_c_redirect_0.doStartTag();
    if (_jspx_th_c_redirect_0.doEndTag() == javax.servlet.jsp.tagext.Tag.SKIP_PAGE) {
      _jspx_tagPool_c_redirect_url_nobody.reuse(_jspx_th_c_redirect_0);
      return true;
    }
    _jspx_tagPool_c_redirect_url_nobody.reuse(_jspx_th_c_redirect_0);
    return false;
  }
}
