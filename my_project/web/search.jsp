<%-- 
    Document   : all_Fruiting_Vegetables
    Created on : Jan 14, 2025, 11:07:31 PM
    Author     : barak
--%>

<%@page import="com.entity.User"%>
<%@page import="com.DAO.ProdDAOImpl"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="java.util.List"%>
<%@page import="com.entity.ProductDtls"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>search</title>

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
                background-attachment: fixed;
                background-repeat: no-repeat;
                background-size: cover;
            }

            .search {
                display: flex;
                justify-content: center; /* Centers the search box horizontally */
                align-items: center; /* Centers the search box vertically */
                margin: 20px 0; /* Adds vertical spacing */
            }

            .search-box {
                display: flex;
                align-items: center;
                border: 1px solid #ccc; /* Light gray border */
                border-radius: 5px; /* Rounded corners */
                overflow: hidden;
                width: 300px; /* Width of the search box */
                box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1); /* Subtle shadow for depth */
            }

            .search-box .input {
                flex-grow: 1; /* Allows the input to take up available space */
                padding: 10px; /* Padding inside the input */
                border: none; /* Removes border */
                outline: none; /* Removes focus outline */
                font-size: 16px; /* Text size */
            }

            .search-box .button {
                background-color: #4CAF50; /* Green background */
                border: none; /* Removes border */
                color: white; /* White text */
                padding: 10px 15px; /* Padding for button */
                text-align: center;
                font-size: 16px; /* Text size */
                cursor: pointer; /* Pointer cursor */
                border-left: 1px solid #ccc; /* Border separating the input and button */
                transition: background-color 0.3s ease, transform 0.2s ease; /* Smooth hover effect */
            }

            .search-box .button:hover {
                background-color: #45a049; /* Darker green on hover */
                transform: scale(1.05); /* Slightly enlarges button on hover */
            }



            .vegetable {
                padding: 10px 0;
            }

            .vegetable h2 {
                text-align: center;
                margin-bottom: 10px;
                font-size: 30px;
            }


            .vegetable-section {
                margin-left:30px;
                display: flex;
                flex-wrap: wrap;
                /*                justify-content: center;*/
                gap: 25px;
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
                padding: 10px 128px 10px 130px; /* Corrected shorthand padding */
                cursor: pointer;
                border-radius: 5px;
                margin: 10px; /* Fixed invalid syntax for margin-right */
                font-size: 20px;
                font-weight: bold;
                transition: background 0.3s ease;
            }


            .vegetable-card-m-f a {
                display: inline-flex;
                align-items: center;
                justify-content: center;
                white-space: nowrap; 
                text-align: center;
                text-decoration: none;
                background-image: linear-gradient(to top, #e8198b 0%, #c7eafd 100%);
                color: black;
                padding: 10px 145px 10px 110px; /* Corrected shorthand padding */
                cursor: pointer;
                border-radius: 5px;
                margin: 10px; /* Fixed invalid syntax for margin-right */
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



            hr {
                border: none;
                height: 1px;
                background-color: black;
            }

            .succMsg {
                margin-left: 550px;
                padding-bottom: 20px;
                text-align: center;
                width: 30%;
                color: black;
                border: 1px solid green;
                padding: 10px; 
                font-weight: bold;
                font-size: 16px;
                border-radius: 5px;
            }

        </style>


    </head>
    <body>

        <%
            User us = (User) session.getAttribute("userobj");
        %>

        <%@include file="all_files/navbar.jsp" %>

        <section class="vegetable">


            <div class="vegetable-section">
                <%
                    String ch = request.getParameter("ch");
                    ProdDAOImpl dao = new ProdDAOImpl(DBConnect.getConn());
                    List<ProductDtls> RecentProduct = dao.getProdBySearch(ch);
                    for (ProductDtls pd : RecentProduct) {
                %>  
                <div class="vegetable-card">
                    <img src="veg_imgs/<%= pd.getPhoto()%> " alt="">
                    <h2><%= pd.getPname()%></h2>
                    <h5>Category : <%= pd.getCategory()%></h5>
                    <h5 style="margin-top: 10px;">Quantity : <%=pd.getQuan()%></h5>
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
                <a href="index.jsp" class="btn-info">Go to Home</a>
            </div>
        </section>


    </body>
</html>
