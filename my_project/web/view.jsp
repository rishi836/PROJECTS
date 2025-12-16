<%@page import="com.entity.User"%>
<%@page import="com.entity.ProductDtls"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.DAO.ProdDAOImpl"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" rel="stylesheet">
        <script src="https://kit.fontawesome.com/yourcode.js" crossorigin="anonymous"></script>
        <title>Product Details</title>
        <%@include file="all_files/navbar.jsp" %>

        <style>
            * {
                padding: 0;
                margin: 0;
                box-sizing: border-box;
            }

            body {
                background-image: url('img/demojpg.jpg');
                background-size: cover;
                background-position: center;
                background-repeat: no-repeat;
            }


            .wrapper {
                position: relative;
                display: flex;
            }

            .bg {
                width: 100%;
                min-height: 630px;
                background: transparent;
            }

            .about-container {
                width: 75%;
                min-height: 75vh;
                position: absolute;
                display: flex;
                align-items: center;
                margin-top: 60px;
                margin-left: 175px;
                background: transparent;
                backdrop-filter: blur(3px); 
                border: 3px solid black;
                padding: 20px;
                border-radius: 10px;
                justify-content: space-between;
                box-shadow: 24px 24px 30px #6d8dad;
            }

            .image-container {
                flex: 1;
                max-width: 550px;
                height: 400px;
                align-items: center;
            }

            .image-container img {
                border: 2px solid black;
                border-bottom-left-radius: 50px;
                border-top-right-radius: 50px;
                margin-left: 30px;
                width: 100%;
                height: 100%;
                object-fit: cover;

            }



            .text-container {
                flex: 1;
                border: 2ox solid rebeccapurple;
                display: flex;
                margin-left: 50px;
                margin-right: 50px;
                margin-bottom: 10px;
                flex-direction: column;
                text-align: center;
            }





            .text-container a {
                color: black;
                text-decoration: none;
                padding: 12px;
                margin-top: 30px;
                border: 2px solid rebeccapurple;
                border-radius: 5px;
                font-size: 1.1em;
                transition: .3s all ease-in-out;
            }

            .text-container a:hover {
                text-decoration: underline;

            }
        


        </style>
    </head>

    <body>


        <%
            User us = (User) session.getAttribute("userobj");
        %>


        <%
            int pid = Integer.parseInt(request.getParameter("pid"));
            ProdDAOImpl dao = new ProdDAOImpl(DBConnect.getConn());
            ProductDtls pd = dao.getProdById(pid);
        %>

        <!--sdfgsd-->
        <div class="wrapper">
            <div class="bg">
                <!-- Background section, can add additional content here if needed -->
            </div>
            <div class="about-container">
                <div class="image-container">
                    <img src="veg_imgs/<%=pd.getPhoto()%>" alt="Product Image" />
                </div>

                <div class="text-container">
                    <h1 style="text-align: center; margin-bottom: 20px; font-size: 30px"><%=pd.getPname()%></h1>
                    <h3 style="text-align: center; margin-bottom: 20px;">Rs <%=pd.getPrice()%> -/Kg</h3>
                    <h4  style="text-align: center; margin-bottom: 20px;">Category : <%=pd.getCategory()%></h4>

                    <div class="icon">
                        <i class='fas fa-money-bill-wave' style="margin-right: 5px;"></i> Cash on Delivery
                        <i class='fas fa-truck' style="margin-right: 5px; margin-left: 10px;"></i> Free Delivery
                    </div>

                    <div class="text-container">
                        <%
                            if (us == null) {%>
                        <a href="login.jsp"><i class="fa-solid fa-cart-shopping"></i> Add Cart</a
                        <%} else {%>
                        <a href="cart?pid=<%=pd.getPid()%>&uid=<%=us.getUid()%>"><i class="fa-solid fa-cart-shopping"></i> Add Cart</a>
                        <%}
                        %>
                    </div>

                    <div class="text-container">
                        <a href="index.jsp"><i class="fa fa-list-alt"></i> Continue Shopping</a>
                    </div>
                </div>

            </div>
        </div>
    </div>
    <!--sdfgsd-->


</body>
</html>
