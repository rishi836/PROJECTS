<%-- 
    Document: home
    Created on: Dec 16, 2024
    Author: Mahi 
--%>

<!DOCTYPE html>
<html lang="en">

    <head>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
        <script src='https://kit.fontawesome.com/a076d05399.js' crossorigin='anonymous'></script>


        <meta charset="UTF-8">
        <title>Admin Dashboard</title>
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css" rel="stylesheet">
        <%@include file="navbar.jsp" %>

        <c:if test="${empty userobj}">
            <c:redirect url="/login.jsp"></c:redirect>
        </c:if>



        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
                font-family: 'Arial', sans-serif;

            }

            section1 {

                display: flex;
                justify-content: center;
                /*                align-items: center;*/
                margin-left: 230px;
                min-height: 75vh;
                width: 91.3%;
                background: url("images/admin_back1.jpg") no-repeat;
                background-position: center;
                background-size: cover;

            }

            body {
                overflow-x: hidden;
                width: 100%;
                height: 100%;
                margin: 0;
                background-image: linear-gradient(-225deg, #5271C4 0%, #B19FFF 48%, #ECA1FE 100%);
                background-repeat: no-repeat; 
                background-size: cover;
                background-image: linear-gradient(90deg, #00DBDE 0%, #FC00FF 100%);

            }

            hr {
                border: none;
                height: 2px;
                background-color: black;
            }

            #menu {
                /*                background: url("logo/adimg.png") no-repeat center center;*/
                background-color: #00DBDE;
                background-image: linear-gradient(90deg, #00DBDE 0%, #FC00FF 100%);
                background-size: cover; 
                width: 400px;
                height: 100%;
                position: fixed;
                overflow: hidden;


            }

            .logo {

                display: flex;
                align-items: center;
                justify-content: center;  /* Centers the content horizontally */
                color: black;
                padding: 15px;


            }

            /*
                        #menu .items {
                            margin-top: 10px;
                        }*/

            #menu .items li {
                list-style: none;
                padding: 47px 0;
                text-align: center;
                font-size: 25px;
                font-weight: 600;
                transition: 0.5s ease;
            }

            #menu .items li:hover {
                /*                background-image: linear-gradient(to top, #50cc7f 0%, #f5d100 100%);*/
                /*                background: white;*/
                background-color: #52ACFF;
                background-image: linear-gradient(180deg, #52ACFF 25%, #FFE32C 100%);

                cursor: pointer;
            }

            #menu .items li:nth-child(1) {
                border-left: 4px white;
            }

            #menu .items li:hover a {
                transition: 0.5s ease;
                color: black;
            }

            #menu .items li a {
                text-decoration: none;
                color: black;
            }

            footer {
                width: 100%;
                background-image: linear-gradient(to top, #0fd850 0%, #f9f047 100%);
                color: black;
                text-align: center;
                padding: 20px 0;
                position: fixed;
                bottom: 0;
                left: 0;
            }

            .footer-content h4 {
                margin: 0;
                font-size: 16px;
            }
        </style>
    </head>

    <body>
        <div class="logo">
            <h2>Admin Dashboard</h2>
        </div>  <hr>
        <section id="menu">


            <ul class="items">
                <li><a href="addProduct.jsp"><i class="bi bi-bag-plus-fill"></i> Add Product</a></li><hr>
                <li><a href="allProduct.jsp"><i class='fas fa-leaf'></i> All Products</a></li><hr>
                <li><a href="orders.jsp">  <i class="fas fa-box-open"></i> Orders</a></li><hr>
                <li><a href="bill.jsp"><i class='fas fa-file-invoice'></i> Invoice</a></li>
            </ul>
        </section>

    <section1 class="hero">
        <div class="hero-section">

        </div>
    </section1>
    <footer>
        <h4>© 2025 Copyright : Design and Developed by Mallinath and Vinayak</h4>
    </footer>
</body>

</html>


