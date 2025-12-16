<%-- 
    Document   : navbar
    Created on : Dec 24, 2024, 10:41:46 PM
    Author     : Mahi
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@page isELIgnored="false" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Navbar</title>
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" rel="stylesheet">
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    </head>
    <body>
        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
                font-family: 'Arial', sans-serif;
            }

            header {
                height: 70px;
                width: 100%;
                background-image: linear-gradient(to top, #0fd850 0%, #f9f047 100%);
                display: flex;
                align-items: center;
                justify-content: space-between;
                padding: 0 20px;
                box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            }

            .container {
                width: 100%;
                display: flex;
                align-items: center;
                justify-content: space-between;
            }

            .logo {
                font-size: 28px;
                font-weight: bold;
                color: rgb(14, 10, 10);
            }

            nav ul {
                list-style: none;
                display: flex;
                align-items: center;
            }

            nav ul li {
                margin-right: 30px;
            }

            nav ul li a {
                text-decoration: none;
                color: rgb(14, 10, 10);
                font-size: 18px;
                font-weight: bold;
                transition: color 0.3s ease;
            }

            nav ul li a:hover {
                color: rgb(234, 228, 236);
            }

            .custom-btn {
                display: inline-flex;
                align-items: center;
                justify-content: center;
                padding: 10px 20px;
                font-size: 16px;
                font-weight: bold;
                color: #fff;
                text-decoration: none;
                border-radius: 5px;
                transition: all 0.3s ease;
                box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            }

            .custom-btn i {
                margin-right: 8px;
            }

            .btn-success {
                background-color: #28a745;
                color: black;
            }

            .btn-success:hover {
                background-color: #218838;
            }

            .btn-primary {
                background-color: #007bff;
                color: black;
            }

            .btn-primary:hover {
                background-color: #0056b3;
            }

            </style>

        <header>
            <div class="container">
                <h2 class="logo"><i class="fas fa-seedling"></i> Online Vegetable Store</h2>

                <nav>
                    <ul class="nav-list">
                        <li><a href="home.jsp"><i class="fa fa-home"></i> Home</a></li>

                        <div class="loginbtn">
                            <c:if test="${not empty userobj}">
                                <a href="#" class="custom-btn btn-success">
                                    <i class="fa-solid fa-user"></i> ${userobj.uname}
                                </a>

                                 <a href="../logout" class="custom-btn btn-primary" >
                                    <i class="fa-solid fa-right-to-bracket"></i> Logout
                                </a>
                            </c:if>

                            <c:if test="${empty userobj}">
                                <a href="/my_project/login.jsp" class="custom-btn btn-success">
                                    <i class="fa-solid fa-right-to-bracket"></i> Login
                                </a>

                                <a href="/my_project/register.jsp" class="custom-btn btn-primary">
                                    <i class="fa-solid fa-user-plus"></i> Register
                                </a>
                            </c:if>
                        </div>
                    </ul>
                </nav>
            </div>
        </header>

       
    </body>
</html>
