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
        <!-- For Font Awesome 6 -->
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">

    </head>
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

        .account {
            background-color: #fff000;
            border-radius: 12px;
            color: #000;
            cursor: pointer;
            font-weight: bold;
            padding: 10px 15px;
            text-align: center;
            transition: 200ms;
            width: 100%;
            box-sizing: border-box;
            border: 0;
            font-size: 16px;
            user-select: none;
            -webkit-user-select: none;
            touch-action: manipulation;
        }

        .account:not(:disabled):hover,
        .account:not(:disabled):focus {
            outline: 0;
            background: #a19910;
            box-shadow: 0 0 0 2px rgba(0, 0, 0, .2), 0 3px 8px 0 rgba(0, 0, 0, .15);
        }

        .account:disabled {
            filter: saturate(0.2) opacity(0.5);
            -webkit-filter: saturate(0.2) opacity(0.5);
            cursor: not-allowed;
        }



        .account:hover {
            background-color: #0056b3;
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
            font-size: 16px;
            font-weight: bold;
            transition: color 0.3s ease;
        }

        nav ul li a:hover {
            color: rgb(234, 228, 236);
        }

        .button-group {
            display: flex;
            gap: 10px;
            justify-content: flex-start;
            margin: 10px 0;
        }

        .custom-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            padding: 10px 20px;
            font-size: 14px; /* Adjust font size for better fit */
            font-weight: bold;
            color: #fff;
            text-decoration: none;
            border-radius: 5px;
            transition: all 0.3s ease;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            max-width: 150px; /* Limit the maximum width to avoid overflow */
            text-overflow: ellipsis; /* Add ellipsis for overflow text */
            white-space: nowrap; /* Prevent text from wrapping */
            overflow: hidden; /* Hide the overflowed text */
        }

        /* You can also adjust the padding of the user button to accommodate long usernames */
        .custom-btn.btn-success {
            padding: 10px 15px; /* Slightly adjust padding for better visual balance */
        }

        .custom-btn i {
            margin-right: 8px;
        }

        .btn-success {
            background-color: #28a745;
        }

        .btn-success:hover {
            background-color: #218838;
        }

        .btn-primary {
            background-color: #007bff;
        }

        .btn-primary:hover {
            background-color: #0056b3;
        }

        /* Dropdown Base Styles */
        .dropdown {
            position: relative;
            display: inline-block;
        }

        .dropdown-toggle {
            text-decoration: none;
            color: black;
            padding: 10px;
            transition: color 0.5s ease;

        }

        .dropdown-toggle:hover {
            /*                color: #007bff;*/
            color: rgb(234, 228, 236);
        }


        .dropdown-menu {
            display: none;
            position: absolute;
            top: 100%;
            left: 0;
            /*                background: transparent;*/
            /*                background-image: linear-gradient(to top, #88d3ce 0%, #6e45e2 100%);*/
            background-image: linear-gradient(to top, #37ecba 0%, #72afd3 100%);
            box-shadow: 0 10px 15px  black;
            list-style: none;
            padding: 10px 0;
            margin: 0;
            min-width: 150px;
            z-index: 1000;
            border-radius: 5px;
        }


        .dropdown-menu li {
            padding: 0;
        }

        .dropdown-menu li a {
            width: 230px;
            display: block;
            text-decoration: none;
            color: black;              
            padding: 7px 15px;
            transition: background-color 0.3s ease, color 0.3s ease;
        }

        .dropdown-menu li a:hover {
            background-color: #f0f0f0;
            color: #007bff;
        }


        .dropdown:hover .dropdown-menu {
            display: block;
        }

        .search-box {
            display: flex;
            align-items: center;
            border: 1px solid black;
            border-radius: 5px;
            overflow: hidden;
            width: 260px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }

        .search-box .input {
            flex-grow: 1;
            padding: 10px;
            border: none;
            outline: none;
            font-size: 16px;
        }

        .search-box button {
            background-color: #4CAF50;
            border: none;
            color: white;
            font-size: 18px;
            padding: 10px 15px;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 5px;
            transition: all 0.3s ease;
        }

        .search-box button:hover {
            background-color: #45a049;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
            transform: scale(1.05);
        }

        .search-box button i {
            font-size: 20px;
            margin-right: 8px;
        }

        .search-box button:focus {
            outline: none;
            box-shadow: 0 0 0 3px rgba(0, 123, 255, 0.5);
        }

    </style>

    <body>


        <header>
            <div class="container">
                <h2 class="logo"><i class="fas fa-seedling"></i> Online Vegetable Store</h2>

                <form action="search.jsp" method="post" class="search-box">
                    <input type="search" class="input" placeholder="Search Vegetables" name="ch">
                    <button type="submit"><i class="fa fa-search"></i></button>
                </form>

                <nav>
                    <ul class="nav-list">
                        <li><a href="index.jsp"><i class="fa fa-home"></i> Home</a></li>

                        <!--Drop Down List Start-->
                        <li class="dropdown">
                            <a href="#" class="dropdown-toggle"><i class="fa fa-list-alt"></i> Category</a>
                            <ul class="dropdown-menu">
                                <li><a href="/my_project/all_Leafy_Greens.jsp">Leafy Greens</a></li>
                                <li><a href="/my_project/all_Fruiting_Vegetables.jsp">Fruiting Vegetables</a></li>
                                <li><a href=" /my_project/all_Root_Vegetables.jsp">Root Vegetables</a></li>
                                <li><a href="/my_project/all_Fruits.jsp">Fruits</a></li>

                            </ul>
                        </li>
                        <!--Drop Down List End-->


                        <li><a href="about.jsp"><i class="fa-solid fa-bars"></i> About</a></li>
                        <li><a href="settings.jsp"><i class="fa-solid fa-gear"></i> Settings</a></li>  
                        <li><a  href="cart.jsp"><i class="fa-solid fa-cart-shopping"  style='font-size:20px'></i> Cart</a></li>

                        <li>
                            <c:if test="${not empty userobj}">
                                <a href="#" class="custom-btn btn-success">
                                    <i class="fa-solid fa-user"></i> ${userobj.uname}
                                </a>

                                <a href="logout" class="custom-btn btn-primary" >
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
                        </li>

                    </ul>
                </nav>
            </div>
        </header>

    </body>

</html>
