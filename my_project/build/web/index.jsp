<%-- 
    Document   : index
    Created on : Dec 24, 2024, 7:33:06 PM
    Author     :Mahi
--%>
<%@page import="com.entity.User"%>
<%@page import="java.util.List"%>
<%@page import="com.entity.ProductDtls"%>
<%@page import="com.DAO.ProdDAOImpl"%>
<%@page import="java.sql.Connection"%>
<%@page import="com.DB.DBConnect"%>


<!DOCTYPE html>
<html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Vegetable: My Project</title>
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" rel="stylesheet">
        <%@include file="all_files/navbar.jsp" %>
        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
                font-family: 'Arial', sans-serif;
            }


            body {
                overflow-x: hidden;
                margin: 0;
                padding: 0;
                height: 100vh;
                width: 100vw;
                /*                background: whitesmoke;*/
                background-image: linear-gradient(to top, #fff1eb 0%, #ace0f9 100%);
                background-color: white;
                background-attachment: fixed;
                background-repeat: no-repeat;
                background-size: cover;
            }

            .hero {
                width: 100%;
                height: 700px;
                background: url('img/backimg1.jpg') no-repeat center center/cover;
                color: black;
                text-align: center;
                padding: 50px 0;
                margin-bottom: 20px;
            }

            .hero h2 {
                font-size: 36px;
                margin-bottom: 10px;
            }

            .hero h5 {
                font-size: 20px;
                margin-bottom: 20px;
            }

            .search-box {
                display: flex;
                align-items: center;
                border: 1px solid #ccc;
                border-radius: 5px;
                overflow: hidden;
                width: 300px;
                margin: 0 auto;
            }

            .input {
                flex-grow: 1;
                padding: 10px;
                border: none;
                outline: none;
                font-size: 16px;
            }

            .button {
                background-color: #4CAF50;
                border: none;
                color: white;
                padding: 10px 15px;
                text-align: center;
                text-decoration: none;
                display: inline-block;
                font-size: 16px;
                cursor: pointer;
                border-left: 3px solid #ccc;
                border-radius: 0;
            }

            .button:hover {
                background-color: #45a049;
            }

            /* card*/

            .vegetable {
                padding: 50px 0;
            }

            .vegetable h2 {
                text-align: center;
                margin-bottom: 30px;
                font-size: 30px;
            }


            .vegetable-section {
                margin-left:30px;
                display: flex;
                flex-wrap: wrap;
                /*                justify-content: center;*/
                gap: 30px;
                padding: 20px 0 50px ;
            }



            .vegetable-card {
                width: 330px;
                justify-content: center;
                background: #fff;
                /*                margin: 30px 10px ;*/
                margin-bottom: 15px;
                /*                margin-left: 5px;*/
                margin-right: 15px;
                margin-top: 15px;
                border-radius: 10px;
                border: 1px solid #ccc;
                overflow: hidden;
                box-shadow: 0 5px 8px rgba(0, 0, 0, 0.1);
                background: transparent;
            }

            .vegetable-card img {
                width: 100%;
                height: 200px;
                object-fit: cover;

            }


            .vegetable-card h2 {
                font-size: 22px;
                padding: 10px;
                margin: 0;
                font-weight: bold;
            }
            .vegetable-card h5 {
                text-align: center;
                font-size: 14px;
                padding-bottom: 10px;
                padding-left: 10px;
                padding-right: 10px;
                padding-top: 10px;
                margin-left: 10px;
                margin-right: 10px;
                border: 1px solid black;
                border-radius: 5px;
            }

            .vegetable-card-a {
                display: flex;
                justify-content: center;
                gap: 40px;
                padding: 10px;
                border-radius: 8px;
            }

            .vegetable-card-a a {
                display: inline-flex;
                align-items: center;
                justify-content: center;
                padding: 10px 20px 10px;
                background-image: linear-gradient(to top, #0fd850 0%, #f9f047 100%);
                color: black;
                text-decoration: none;
                font-size: 16px;
                gap: 15px;
                border-radius: 5px;
                transition: transform 0.2s, background-color 0.3s ease;
            }

            .vegetable-card-a a:hover {
                background-color: rgba(255, 255, 255, 0.3);
                transform: scale(1.05);
            }



            /*            .vegetable-card-a a {
                            width: 120px;
                            display: inline-flex;
                            align-items: center;
                            justify-content: center;
                            text-align: center;
                            text-decoration: none;
                            background-image: linear-gradient(to top, #0fd850 0%, #f9f047 100%);
                            color: black;
                            padding-bottom: 10px;
                            padding-top: 10px;
                            pad
                            cursor: pointer;
                            border-radius: 5px;
                            margin-left: 7px;
                            margin-right: 7px;
                            font-size: 16px;
            
                            transition: background 0.3s ease, transform 0.2s ease;
                        }*/



            .vegetable-card-m a {
                display: inline-flex;
                align-items: center;
                justify-content: center;
                white-space: nowrap; 
                text-align: center;
                text-decoration: none;
                background-image: linear-gradient(to top, #e8198b 0%, #c7eafd 100%);
                color: black;
                padding: 10px 125px 10px 130px; /* Corrected shorthand padding */
                cursor: pointer;
                border-radius: 5px;
                margin: 10px; /* Fixed invalid syntax for margin-right */
                font-size: 20px;
                font-weight: bold;
                transition: background 0.3s ease;
            }


            .vegetable-card-m-f a {
                width: 310px;
                display: inline-flex;
                align-items: center;
                justify-content: center;
                white-space: nowrap; 
                text-align: center;
                text-decoration: none;
                background-image: linear-gradient(to top, #e8198b 0%, #c7eafd 100%);
                color: black;
                padding: 10px 0px 10px 0; /* Corrected shorthand padding */
                cursor: pointer;
                border-radius: 5px;
                margin-left: 10px;
                margin-right: 10px;
                margin-bottom: 10px;/* Fixed invalid syntax for margin-right */
                font-size: 20px;
                font-weight: bold;
                transition: background 0.3s ease;
            }




            .vegetable-card a:hover {
                background-image: linear-gradient(to top, #b224ef 0%, #7579ff 100%);
                transform: scale(1.05);
                text-decoration: none;
            }

            .vegetable-card-m a:hover {
                background-image: linear-gradient(to top, #0fd850 0%, #f9f047 100%);
                text-decoration: none;
            }

            .vegetable-card-m-f a:hover {
                background-image: linear-gradient(to top, #0fd850 0%, #f9f047 100%);
                text-decoration: none;
            } 

            .viewveg {
                text-align: center;
                margin: 20px 0;
            }

            .btn-info{
                background-image: linear-gradient(to top, #37ecba 0%, #72afd3 100%);
                border: none;
                color: black;
                padding: 10px 20px;
                font-size: 16px;
                font-weight: bold;
                border-radius: 8px;
                cursor: pointer;
                text-decoration: none;
                box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
                transition: transform 0.2s, box-shadow 0.2s;
            }

            .btn-info:hover {
                transform: scale(1.05);
                box-shadow: 0 6px 8px rgba(0, 0, 0, 0.2);
            }

            .btn-info:active {
                transform: scale(0.98);
                box-shadow: 0 3px 5px rgba(0, 0, 0, 0.2);
            }




            /*
                        .btn-info {
                            display: inline-block;
                            padding: 12px 60px;
                            font-size: 16px;
                            font-weight: bold;
                            background-image: linear-gradient(to top, #50cc7f 0%, #f5d100 100%);
                            color: black;
                            text-decoration: none;
                            border-radius: 5px;
                            transition: background-color 0.3s ease, transform 0.3s ease;
                        }
            
                        .btn-info:hover {
                            background-color: #0056b3;
                            transform: scale(1.05);
                        }*/

            hr {
                border: none;
                height: 2px;
                background-color: black;
            }


        </style>
    </head>

    <body>

        <%
            User us = (User) session.getAttribute("userobj");
        %>

        <!-- Hero Section -->
        <section class="hero">
            <div class="hero-section">
                <h2>Welcome to our Vegetable Store!</h2>
                <h5>Vegetables are the building blocks of a healthy life</h5>

            </div>
        </section>
<!-- card -->

        <!-- Leafy Greens-->
        <section class="vegetable" >
    <!--            <h2>Recent vegetables</h2>
                <hr>-->
            <div class="vegetable-section">
                <%
                    ProdDAOImpl dao = new ProdDAOImpl(DBConnect.getConn());
                    List<ProductDtls> RecentProduct = dao.getRecentProduct();
                    for (ProductDtls pd : RecentProduct) {
                %>  
                <div class="vegetable-card">
                    <img src="veg_imgs/<%= pd.getPhoto()%> " alt="">
                    <h2><%= pd.getPname()%></h2>
                    <h5 style="margin-bottom: 10px;">Category : <%= pd.getCategory()%></h5>
                    <h5>Quantity : <%=pd.getQuan()%></h5>
                    <div class="vegetable-card-a">

                        <%

                            if (us == null) {%>
                        <a href="login.jsp"><i class="fa-solid fa-cart-shopping"></i> Add Cart</a>
                        <%} else {%>
                        <a href="cart?pid=<%=pd.getPid()%>&&uid=<%=us.getUid()%>"><i class="fa-solid fa-cart-shopping"></i> Add Cart</a>
                        <%}

                        %>

                        <a href="view.jsp?pid=<%=pd.getPid()%>"><i class="fa fa-list-alt"></i> Details</a>
                    </div>

                    <div class="vegetable-card-m">
                        <a href="#">Rs <%= pd.getPrice()%></a>
                    </div>
                </div>
                <%
                    }
                %>
            </div>
            <!--            <div class="viewveg">
                            <a href="all_Recent_Vegetables.jsp" class="btn-info">View All Recent Vegetables</a>
                        </div>-->
        </section>
        <hr>

        <!-- Leafy Greens-->
        <section class="vegetable" >
            <h2>Leafy Greens</h2>

            <div class="vegetable-section">
                <%
                    List<ProductDtls> leafyGreensList = dao.getLeafyGreens();
                    for (ProductDtls pd : leafyGreensList) {
                %>  
                <div class="vegetable-card">
                    <img src="veg_imgs/<%= pd.getPhoto()%> " alt="">
                    <h2><%= pd.getPname()%></h2>
                    <h5 style="margin-bottom: 10px;">Category : <%= pd.getCategory()%></h5>
                    <h5>Quantity : <%=pd.getQuan()%></h5>
                    <div class="vegetable-card-a">

                        <%

                            if (us == null) {%>
                        <a href="login.jsp"><i class="fa-solid fa-cart-shopping"></i> Add Cart</a>
                        <%} else {%>
                        <a href="cart?pid=<%=pd.getPid()%>&&uid=<%=us.getUid()%>"><i class="fa-solid fa-cart-shopping"></i> Add Cart</a>
                        <%}

                        %>

                        <a href="view.jsp?pid=<%=pd.getPid()%>"><i class="fa fa-list-alt"></i> Details</a>
                    </div>

                    <div class="vegetable-card-m">
                        <a href="#">Rs <%= pd.getPrice()%></a>
                    </div>
                </div>
                <%
                    }
                %>
            </div>
            <div class="viewveg">
                <a href="all_Leafy_Greens.jsp" class="btn-info">View All Leafy Greens</a>
            </div>
        </section>
        <hr>

        <!-- Fruiting Vegetables start-->

        <section class="vegetable">
            <h2>Fruiting Vegetables</h2>

            <div class="vegetable-section">
                <%
                    List<ProductDtls> FruitingVegetables = dao.getFruitingVegetables();
                    for (ProductDtls pd : FruitingVegetables) {
                %> 
                <div class="vegetable-card">
                    <img src="veg_imgs/<%= pd.getPhoto()%> " alt="">
                    <h2><%= pd.getPname()%></h2>
                    <h5 style="margin-bottom: 10px;">Category : <%= pd.getCategory()%></h5>
                    <h5 style="margin-bottom: 10px;">Quantity : <%=pd.getQuan()%></h5>
                    <div class="vegetable-card-a">
                        <%

                            if (us == null) {%>
                        <a href="login.jsp"><i class="fa-solid fa-cart-shopping"></i> Add Cart</a>
                        <%} else {%>
                        <a href="cart?pid=<%=pd.getPid()%>&&uid=<%=us.getUid()%>"><i class="fa-solid fa-cart-shopping"></i> Add Cart</a>
                        <%}

                        %>
                        <a href="view.jsp?pid=<%=pd.getPid()%>"><i class="fa fa-list-alt"></i> Details</a>
                    </div>

                    <div class="vegetable-card-m-f">
                        <a href="#">Rs <%= pd.getPrice()%> </a>
                    </div>
                </div>
                <%
                    }
                %>
            </div>
            <div class="viewveg">
                <a href="all_Fruiting_Vegetables.jsp" class="btn-info">View All Fruiting Vegetables</a>
            </div>
        </section>
        <hr>

        <!-- Root Vegetables -->
        <section class="vegetable">
            <h2>Root Vegetables</h2>

            <div class="vegetable-section">
                <%
                    List<ProductDtls> rootVegetablesList = dao.getRootVegetables();
                    for (ProductDtls pd : rootVegetablesList) {
                %> 
                <div class="vegetable-card">
                    <img src="veg_imgs/<%= pd.getPhoto()%> " alt="">
                    <h2><%= pd.getPname()%></h2>
                    <h5 style="margin-bottom: 10px;">Category : <%= pd.getCategory()%></h5>
                    <h5>Quantity : <%=pd.getQuan()%></h5>
                    <div class="vegetable-card-a">
                        <%

                            if (us == null) {%>
                        <a href="login.jsp"><i class="fa-solid fa-cart-shopping"></i> Add Cart</a>
                        <%} else {%>
                        <a href="cart?pid=<%=pd.getPid()%>&&uid=<%=us.getUid()%>"><i class="fa-solid fa-cart-shopping"></i> Add Cart</a>
                        <%}

                        %>
                        <a href="view.jsp?pid=<%=pd.getPid()%>"><i class="fa fa-list-alt"></i> Details</a>
                    </div>

                    <div class="vegetable-card-m-f">
                        <a href="#">Rs <%= pd.getPrice()%></a>
                    </div>
                </div>
                <%
                    }
                %>
            </div>
            <div class="viewveg">
                <a href="all_Root_Vegetables.jsp" class="btn-info">View All Root Vegetables</a>
            </div>
        </section>
        <hr>
        <!-- Fruts start-->

        <section class="vegetable">
            <h2>Fruits</h2>

            <div class="vegetable-section">
                <%
                    List<ProductDtls> FruitsList = dao.getFruits();
                    for (ProductDtls pd : FruitsList) {
                %> 
                <div class="vegetable-card">
                    <img src="veg_imgs/<%= pd.getPhoto()%> " alt="">
                    <h2><%= pd.getPname()%></h2>
                    <h5 style="margin-bottom: 10px;">Category : <%= pd.getCategory()%></h5>
                    <h5>Quantity : <%=pd.getQuan()%></h5>
                    <div class="vegetable-card-a">
                        <%

                            if (us == null) {%>
                        <a href="login.jsp"><i class="fa-solid fa-cart-shopping"></i> Add Cart</a>
                        <%} else {%>
                        <a href="cart?pid=<%=pd.getPid()%>&&uid=<%=us.getUid()%>"><i class="fa-solid fa-cart-shopping"></i> Add Cart</a>
                        <%}

                        %>
                        <a href="view.jsp?pid=<%=pd.getPid()%>"><i class="fa fa-list-alt"></i> Details</a>
                    </div>

                    <div class="vegetable-card-m-f">
                        <a href="#">Rs <%= pd.getPrice()%></a>
                    </div>
                </div>
                <%
                    }
                %>
            </div>

            <div class="viewveg">
                <a href="all_Fruits.jsp" class="btn-info">View All Fruits</a>
            </div>
        </section>

        <%@include file="all_files/footer.jsp" %>
    </body>
</html>