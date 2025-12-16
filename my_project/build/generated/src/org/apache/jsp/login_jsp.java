package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;

public final class login_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

  static {
    _jspx_dependants = new java.util.ArrayList<String>(2);
    _jspx_dependants.add("/all_files/navbar.jsp");
    _jspx_dependants.add("/all_files/footer.jsp");
  }

  private org.apache.jasper.runtime.TagHandlerPool _jspx_tagPool_c_remove_var_scope_nobody;
  private org.apache.jasper.runtime.TagHandlerPool _jspx_tagPool_c_if_test;

  private org.glassfish.jsp.api.ResourceInjector _jspx_resourceInjector;

  public java.util.List<String> getDependants() {
    return _jspx_dependants;
  }

  public void _jspInit() {
    _jspx_tagPool_c_remove_var_scope_nobody = org.apache.jasper.runtime.TagHandlerPool.getTagHandlerPool(getServletConfig());
    _jspx_tagPool_c_if_test = org.apache.jasper.runtime.TagHandlerPool.getTagHandlerPool(getServletConfig());
  }

  public void _jspDestroy() {
    _jspx_tagPool_c_remove_var_scope_nobody.release();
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

      out.write('\n');
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("<!DOCTYPE html>\n");
      out.write("<html>\n");
      out.write("\n");
      out.write("    <head>\n");
      out.write("        <title>Login Page</title>\n");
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
      out.write("        <!-- For Font Awesome 6 -->\n");
      out.write("        <link href=\"https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css\" rel=\"stylesheet\">\n");
      out.write("\n");
      out.write("    </head>\n");
      out.write("    <style>\n");
      out.write("        * {\n");
      out.write("            margin: 0;\n");
      out.write("            padding: 0;\n");
      out.write("            box-sizing: border-box;\n");
      out.write("            font-family: 'Arial', sans-serif;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        header {\n");
      out.write("            height: 70px;\n");
      out.write("            width: 100%;\n");
      out.write("            background-image: linear-gradient(to top, #0fd850 0%, #f9f047 100%);\n");
      out.write("            display: flex;\n");
      out.write("            align-items: center;\n");
      out.write("            justify-content: space-between;\n");
      out.write("            padding: 0 20px;\n");
      out.write("            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .account {\n");
      out.write("            background-color: #fff000;\n");
      out.write("            border-radius: 12px;\n");
      out.write("            color: #000;\n");
      out.write("            cursor: pointer;\n");
      out.write("            font-weight: bold;\n");
      out.write("            padding: 10px 15px;\n");
      out.write("            text-align: center;\n");
      out.write("            transition: 200ms;\n");
      out.write("            width: 100%;\n");
      out.write("            box-sizing: border-box;\n");
      out.write("            border: 0;\n");
      out.write("            font-size: 16px;\n");
      out.write("            user-select: none;\n");
      out.write("            -webkit-user-select: none;\n");
      out.write("            touch-action: manipulation;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .account:not(:disabled):hover,\n");
      out.write("        .account:not(:disabled):focus {\n");
      out.write("            outline: 0;\n");
      out.write("            background: #a19910;\n");
      out.write("            box-shadow: 0 0 0 2px rgba(0, 0, 0, .2), 0 3px 8px 0 rgba(0, 0, 0, .15);\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .account:disabled {\n");
      out.write("            filter: saturate(0.2) opacity(0.5);\n");
      out.write("            -webkit-filter: saturate(0.2) opacity(0.5);\n");
      out.write("            cursor: not-allowed;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("        .account:hover {\n");
      out.write("            background-color: #0056b3;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .container {\n");
      out.write("            width: 100%;\n");
      out.write("            display: flex;\n");
      out.write("            align-items: center;\n");
      out.write("            justify-content: space-between;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .logo {\n");
      out.write("            font-size: 28px;\n");
      out.write("            font-weight: bold;\n");
      out.write("            color: rgb(14, 10, 10);\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        nav ul {\n");
      out.write("            list-style: none;\n");
      out.write("            display: flex;\n");
      out.write("            align-items: center;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        nav ul li {\n");
      out.write("            margin-right: 30px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        nav ul li a {\n");
      out.write("            text-decoration: none;\n");
      out.write("            color: rgb(14, 10, 10);\n");
      out.write("            font-size: 16px;\n");
      out.write("            font-weight: bold;\n");
      out.write("            transition: color 0.3s ease;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        nav ul li a:hover {\n");
      out.write("            color: rgb(234, 228, 236);\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .button-group {\n");
      out.write("            display: flex;\n");
      out.write("            gap: 10px;\n");
      out.write("            justify-content: flex-start;\n");
      out.write("            margin: 10px 0;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .custom-btn {\n");
      out.write("            display: inline-flex;\n");
      out.write("            align-items: center;\n");
      out.write("            justify-content: center;\n");
      out.write("            padding: 10px 20px;\n");
      out.write("            font-size: 14px; /* Adjust font size for better fit */\n");
      out.write("            font-weight: bold;\n");
      out.write("            color: #fff;\n");
      out.write("            text-decoration: none;\n");
      out.write("            border-radius: 5px;\n");
      out.write("            transition: all 0.3s ease;\n");
      out.write("            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);\n");
      out.write("            max-width: 150px; /* Limit the maximum width to avoid overflow */\n");
      out.write("            text-overflow: ellipsis; /* Add ellipsis for overflow text */\n");
      out.write("            white-space: nowrap; /* Prevent text from wrapping */\n");
      out.write("            overflow: hidden; /* Hide the overflowed text */\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        /* You can also adjust the padding of the user button to accommodate long usernames */\n");
      out.write("        .custom-btn.btn-success {\n");
      out.write("            padding: 10px 15px; /* Slightly adjust padding for better visual balance */\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .custom-btn i {\n");
      out.write("            margin-right: 8px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .btn-success {\n");
      out.write("            background-color: #28a745;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .btn-success:hover {\n");
      out.write("            background-color: #218838;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .btn-primary {\n");
      out.write("            background-color: #007bff;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .btn-primary:hover {\n");
      out.write("            background-color: #0056b3;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        /* Dropdown Base Styles */\n");
      out.write("        .dropdown {\n");
      out.write("            position: relative;\n");
      out.write("            display: inline-block;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .dropdown-toggle {\n");
      out.write("            text-decoration: none;\n");
      out.write("            color: black;\n");
      out.write("            padding: 10px;\n");
      out.write("            transition: color 0.5s ease;\n");
      out.write("\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .dropdown-toggle:hover {\n");
      out.write("            /*                color: #007bff;*/\n");
      out.write("            color: rgb(234, 228, 236);\n");
      out.write("        }\n");
      out.write("\n");
      out.write("\n");
      out.write("        .dropdown-menu {\n");
      out.write("            display: none;\n");
      out.write("            position: absolute;\n");
      out.write("            top: 100%;\n");
      out.write("            left: 0;\n");
      out.write("            /*                background: transparent;*/\n");
      out.write("            /*                background-image: linear-gradient(to top, #88d3ce 0%, #6e45e2 100%);*/\n");
      out.write("            background-image: linear-gradient(to top, #37ecba 0%, #72afd3 100%);\n");
      out.write("            box-shadow: 0 10px 15px  black;\n");
      out.write("            list-style: none;\n");
      out.write("            padding: 10px 0;\n");
      out.write("            margin: 0;\n");
      out.write("            min-width: 150px;\n");
      out.write("            z-index: 1000;\n");
      out.write("            border-radius: 5px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("\n");
      out.write("        .dropdown-menu li {\n");
      out.write("            padding: 0;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .dropdown-menu li a {\n");
      out.write("            width: 230px;\n");
      out.write("            display: block;\n");
      out.write("            text-decoration: none;\n");
      out.write("            color: black;              \n");
      out.write("            padding: 7px 15px;\n");
      out.write("            transition: background-color 0.3s ease, color 0.3s ease;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .dropdown-menu li a:hover {\n");
      out.write("            background-color: #f0f0f0;\n");
      out.write("            color: #007bff;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("\n");
      out.write("        .dropdown:hover .dropdown-menu {\n");
      out.write("            display: block;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .search-box {\n");
      out.write("            display: flex;\n");
      out.write("            align-items: center;\n");
      out.write("            border: 1px solid black;\n");
      out.write("            border-radius: 5px;\n");
      out.write("            overflow: hidden;\n");
      out.write("            width: 260px;\n");
      out.write("            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .search-box .input {\n");
      out.write("            flex-grow: 1;\n");
      out.write("            padding: 10px;\n");
      out.write("            border: none;\n");
      out.write("            outline: none;\n");
      out.write("            font-size: 16px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .search-box button {\n");
      out.write("            background-color: #4CAF50;\n");
      out.write("            border: none;\n");
      out.write("            color: white;\n");
      out.write("            font-size: 18px;\n");
      out.write("            padding: 10px 15px;\n");
      out.write("            cursor: pointer;\n");
      out.write("            display: flex;\n");
      out.write("            align-items: center;\n");
      out.write("            justify-content: center;\n");
      out.write("            border-radius: 5px;\n");
      out.write("            transition: all 0.3s ease;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .search-box button:hover {\n");
      out.write("            background-color: #45a049;\n");
      out.write("            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);\n");
      out.write("            transform: scale(1.05);\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .search-box button i {\n");
      out.write("            font-size: 20px;\n");
      out.write("            margin-right: 8px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .search-box button:focus {\n");
      out.write("            outline: none;\n");
      out.write("            box-shadow: 0 0 0 3px rgba(0, 123, 255, 0.5);\n");
      out.write("        }\n");
      out.write("\n");
      out.write("    </style>\n");
      out.write("\n");
      out.write("    <body>\n");
      out.write("\n");
      out.write("\n");
      out.write("        <header>\n");
      out.write("            <div class=\"container\">\n");
      out.write("                <h2 class=\"logo\"><i class=\"fas fa-seedling\"></i> Online Vegetable Store</h2>\n");
      out.write("\n");
      out.write("                <form action=\"search.jsp\" method=\"post\" class=\"search-box\">\n");
      out.write("                    <input type=\"search\" class=\"input\" placeholder=\"Search Vegetables\" name=\"ch\">\n");
      out.write("                    <button type=\"submit\"><i class=\"fa fa-search\"></i></button>\n");
      out.write("                </form>\n");
      out.write("\n");
      out.write("                <nav>\n");
      out.write("                    <ul class=\"nav-list\">\n");
      out.write("                        <li><a href=\"index.jsp\"><i class=\"fa fa-home\"></i> Home</a></li>\n");
      out.write("\n");
      out.write("                        <!--Drop Down List Start-->\n");
      out.write("                        <li class=\"dropdown\">\n");
      out.write("                            <a href=\"#\" class=\"dropdown-toggle\"><i class=\"fa fa-list-alt\"></i> Category</a>\n");
      out.write("                            <ul class=\"dropdown-menu\">\n");
      out.write("                                <li><a href=\"/my_project/all_Leafy_Greens.jsp\">Leafy Greens</a></li>\n");
      out.write("                                <li><a href=\"/my_project/all_Fruiting_Vegetables.jsp\">Fruiting Vegetables</a></li>\n");
      out.write("                                <li><a href=\" /my_project/all_Root_Vegetables.jsp\">Root Vegetables</a></li>\n");
      out.write("                                <li><a href=\"/my_project/all_Fruits.jsp\">Fruits</a></li>\n");
      out.write("\n");
      out.write("                            </ul>\n");
      out.write("                        </li>\n");
      out.write("                        <!--Drop Down List End-->\n");
      out.write("\n");
      out.write("\n");
      out.write("                        <li><a href=\"about.jsp\"><i class=\"fa-solid fa-bars\"></i> About</a></li>\n");
      out.write("                        <li><a href=\"settings.jsp\"><i class=\"fa-solid fa-gear\"></i> Settings</a></li>  \n");
      out.write("                        <li><a  href=\"cart.jsp\"><i class=\"fa-solid fa-cart-shopping\"  style='font-size:20px'></i> Cart</a></li>\n");
      out.write("\n");
      out.write("                        <li>\n");
      out.write("                            ");
      if (_jspx_meth_c_if_0(_jspx_page_context))
        return;
      out.write("\n");
      out.write("\n");
      out.write("                            ");
      if (_jspx_meth_c_if_1(_jspx_page_context))
        return;
      out.write("\n");
      out.write("                        </li>\n");
      out.write("\n");
      out.write("                    </ul>\n");
      out.write("                </nav>\n");
      out.write("            </div>\n");
      out.write("        </header>\n");
      out.write("\n");
      out.write("    </body>\n");
      out.write("\n");
      out.write("</html>\n");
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
      out.write("                background: url(\"img/regback1.png\") no-repeat;\n");
      out.write("                background-position: center;\n");
      out.write("                background-size: cover;\n");
      out.write("                animation: moveBackground 20s linear infinite; /* animation name, duration, and loop */\n");
      out.write("            }\n");
      out.write("            /*\n");
      out.write("                        @keyframes moveBackground {\n");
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
      out.write("            .form-box {\n");
      out.write("                position: relative;\n");
      out.write("                width: 400px;\n");
      out.write("                height: 450px;\n");
      out.write("                /* background-image: linear-gradient(to top, #0fd850 0%, #f9f047 100%); */\n");
      out.write("                background: transparent;\n");
      out.write("                border: 3px solid rgba(255,255,255,0.5);\n");
      out.write("                border-radius: 20px;\n");
      out.write("                backdrop-filter: blur(10px);\n");
      out.write("                display: flex;\n");
      out.write("                justify-content: center;\n");
      out.write("                align-items: center;\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            h2 {\n");
      out.write("                font-size: 2em;\n");
      out.write("                color: black;\n");
      out.write("                text-align: center;\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            .failedMsg {\n");
      out.write("                padding: 20px;\n");
      out.write("                color: black;             \n");
      out.write("                text-align: center;\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            .inputbox {\n");
      out.write("                position: relative;\n");
      out.write("                margin: 30px 0;\n");
      out.write("                width: 350px;\n");
      out.write("                border-bottom: 2px solid white;\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            .inputbox label {\n");
      out.write("                position: absolute;\n");
      out.write("                top: 50%;\n");
      out.write("                left: 15px;\n");
      out.write("                transform: translateY(-50%);\n");
      out.write("                color: black;\n");
      out.write("                font-size: 1em;\n");
      out.write("                pointer-events: none;\n");
      out.write("                transition: 0.5s ease;\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            .inputbox input {\n");
      out.write("                width: 100%;\n");
      out.write("                height: 50px;\n");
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
      out.write("            .inputbox input:focus~label,\n");
      out.write("            .inputbox input:valid~label {\n");
      out.write("                top: -10px;\n");
      out.write("                left: 5px;\n");
      out.write("                font-size: 1em;\n");
      out.write("\n");
      out.write("            }\n");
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
      out.write("            button {\n");
      out.write("                width: 100%;\n");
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
      out.write("            \n");
      out.write("            \n");
      out.write("            \n");
      out.write("            .succMsg, .failedMsg {\n");
      out.write("                text-align: center;\n");
      out.write("\n");
      out.write("\n");
      out.write("                margin: 20px 0; \n");
      out.write("            }\n");
      out.write("\n");
      out.write("            .succMsg {\n");
      out.write("                color: black; \n");
      out.write("                font-weight: bold;\n");
      out.write("\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            .failedMsg {\n");
      out.write("                color: black; \n");
      out.write("                font-weight: bold;\n");
      out.write("            }\n");
      out.write("\n");
      out.write("        </style>\n");
      out.write("    </head>\n");
      out.write("\n");
      out.write("\n");
      out.write("    <body>\n");
      out.write("        <section>\n");
      out.write("            <div class=\"form-box\">\n");
      out.write("                <form method=\"post\" action=\"login\">\n");
      out.write("                    <h2>Login</h2>\n");
      out.write("\n");
      out.write("                        ");
      if (_jspx_meth_c_if_2(_jspx_page_context))
        return;
      out.write("\n");
      out.write("                        \n");
      out.write("                    ");
      if (_jspx_meth_c_if_3(_jspx_page_context))
        return;
      out.write("\n");
      out.write("\n");
      out.write("                    <div class=\"inputbox\">\n");
      out.write("                      \n");
      out.write("                        <input name=\"email\" type=\"email\" required>\n");
      out.write("                        <label>Email</label>\n");
      out.write("                    </div>\n");
      out.write("\n");
      out.write("                    <div class=\"inputbox\">\n");
      out.write("                      \n");
      out.write("                        <input name=\"password\" type=\"password\" required>\n");
      out.write("                        <label>Password</label>\n");
      out.write("                    </div>\n");
      out.write("\n");
      out.write("                    <button type=\"submit\">Login</button>\n");
      out.write("                    <div class=\"register\">\n");
      out.write("                        <p>Don't have an account? <a href=\"register.jsp\">Register</a></p>\n");
      out.write("                    </div>\n");
      out.write("                </form>\n");
      out.write("            </div>\n");
      out.write("        </section>\n");
      out.write("\n");
      out.write("        <script type=\"module\" src=\"https://unpkg.com/ionicons@7.1.0/dist/ionicons/ionicons.esm.js\"></script>\n");
      out.write("        <script nomodule src=\"https://unpkg.com/ionicons@7.1.0/dist/ionicons/ionicons.js\"></script>\n");
      out.write("       \n");
      out.write("    </body>\n");
      out.write("\n");
      out.write("\n");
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
        out.write("                                <a href=\"logout\" class=\"custom-btn btn-primary\" >\n");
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
    _jspx_th_c_if_2.setTest(((java.lang.Boolean) org.apache.jasper.runtime.PageContextImpl.evaluateExpression("${not empty succMsg}", java.lang.Boolean.class, (PageContext)_jspx_page_context, null)).booleanValue());
    int _jspx_eval_c_if_2 = _jspx_th_c_if_2.doStartTag();
    if (_jspx_eval_c_if_2 != javax.servlet.jsp.tagext.Tag.SKIP_BODY) {
      do {
        out.write("\n");
        out.write("                        <p class=\"succMsg\">");
        out.write((java.lang.String) org.apache.jasper.runtime.PageContextImpl.evaluateExpression("${succMsg}", java.lang.String.class, (PageContext)_jspx_page_context, null));
        out.write("</p>\n");
        out.write("                        ");
        if (_jspx_meth_c_remove_0((javax.servlet.jsp.tagext.JspTag) _jspx_th_c_if_2, _jspx_page_context))
          return true;
        out.write("\n");
        out.write("                    ");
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

  private boolean _jspx_meth_c_remove_0(javax.servlet.jsp.tagext.JspTag _jspx_th_c_if_2, PageContext _jspx_page_context)
          throws Throwable {
    PageContext pageContext = _jspx_page_context;
    JspWriter out = _jspx_page_context.getOut();
    //  c:remove
    org.apache.taglibs.standard.tag.common.core.RemoveTag _jspx_th_c_remove_0 = (org.apache.taglibs.standard.tag.common.core.RemoveTag) _jspx_tagPool_c_remove_var_scope_nobody.get(org.apache.taglibs.standard.tag.common.core.RemoveTag.class);
    _jspx_th_c_remove_0.setPageContext(_jspx_page_context);
    _jspx_th_c_remove_0.setParent((javax.servlet.jsp.tagext.Tag) _jspx_th_c_if_2);
    _jspx_th_c_remove_0.setVar("succMsg");
    _jspx_th_c_remove_0.setScope("session");
    int _jspx_eval_c_remove_0 = _jspx_th_c_remove_0.doStartTag();
    if (_jspx_th_c_remove_0.doEndTag() == javax.servlet.jsp.tagext.Tag.SKIP_PAGE) {
      _jspx_tagPool_c_remove_var_scope_nobody.reuse(_jspx_th_c_remove_0);
      return true;
    }
    _jspx_tagPool_c_remove_var_scope_nobody.reuse(_jspx_th_c_remove_0);
    return false;
  }

  private boolean _jspx_meth_c_if_3(PageContext _jspx_page_context)
          throws Throwable {
    PageContext pageContext = _jspx_page_context;
    JspWriter out = _jspx_page_context.getOut();
    //  c:if
    org.apache.taglibs.standard.tag.rt.core.IfTag _jspx_th_c_if_3 = (org.apache.taglibs.standard.tag.rt.core.IfTag) _jspx_tagPool_c_if_test.get(org.apache.taglibs.standard.tag.rt.core.IfTag.class);
    _jspx_th_c_if_3.setPageContext(_jspx_page_context);
    _jspx_th_c_if_3.setParent(null);
    _jspx_th_c_if_3.setTest(((java.lang.Boolean) org.apache.jasper.runtime.PageContextImpl.evaluateExpression("${not empty failedMsg}", java.lang.Boolean.class, (PageContext)_jspx_page_context, null)).booleanValue());
    int _jspx_eval_c_if_3 = _jspx_th_c_if_3.doStartTag();
    if (_jspx_eval_c_if_3 != javax.servlet.jsp.tagext.Tag.SKIP_BODY) {
      do {
        out.write("\n");
        out.write("                        <p class=\"failedMsg\">");
        out.write((java.lang.String) org.apache.jasper.runtime.PageContextImpl.evaluateExpression("${failedMsg}", java.lang.String.class, (PageContext)_jspx_page_context, null));
        out.write("</p>\n");
        out.write("                        ");
        if (_jspx_meth_c_remove_1((javax.servlet.jsp.tagext.JspTag) _jspx_th_c_if_3, _jspx_page_context))
          return true;
        out.write("\n");
        out.write("                    ");
        int evalDoAfterBody = _jspx_th_c_if_3.doAfterBody();
        if (evalDoAfterBody != javax.servlet.jsp.tagext.BodyTag.EVAL_BODY_AGAIN)
          break;
      } while (true);
    }
    if (_jspx_th_c_if_3.doEndTag() == javax.servlet.jsp.tagext.Tag.SKIP_PAGE) {
      _jspx_tagPool_c_if_test.reuse(_jspx_th_c_if_3);
      return true;
    }
    _jspx_tagPool_c_if_test.reuse(_jspx_th_c_if_3);
    return false;
  }

  private boolean _jspx_meth_c_remove_1(javax.servlet.jsp.tagext.JspTag _jspx_th_c_if_3, PageContext _jspx_page_context)
          throws Throwable {
    PageContext pageContext = _jspx_page_context;
    JspWriter out = _jspx_page_context.getOut();
    //  c:remove
    org.apache.taglibs.standard.tag.common.core.RemoveTag _jspx_th_c_remove_1 = (org.apache.taglibs.standard.tag.common.core.RemoveTag) _jspx_tagPool_c_remove_var_scope_nobody.get(org.apache.taglibs.standard.tag.common.core.RemoveTag.class);
    _jspx_th_c_remove_1.setPageContext(_jspx_page_context);
    _jspx_th_c_remove_1.setParent((javax.servlet.jsp.tagext.Tag) _jspx_th_c_if_3);
    _jspx_th_c_remove_1.setVar("failedMsg");
    _jspx_th_c_remove_1.setScope("session");
    int _jspx_eval_c_remove_1 = _jspx_th_c_remove_1.doStartTag();
    if (_jspx_th_c_remove_1.doEndTag() == javax.servlet.jsp.tagext.Tag.SKIP_PAGE) {
      _jspx_tagPool_c_remove_var_scope_nobody.reuse(_jspx_th_c_remove_1);
      return true;
    }
    _jspx_tagPool_c_remove_var_scope_nobody.reuse(_jspx_th_c_remove_1);
    return false;
  }
}
