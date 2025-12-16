<%-- 
    Document   : about
    Created on : Jan 21, 2025, 5:56:28 PM
    Author     : barak
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>About Page</title>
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
                justify-content: center;
                align-items: center;
                flex-direction: column;
            }

            .text-container h1 {

                font-size: 30px;
                margin-bottom: 20px;
            }

            .text-container p {
                margin-left: 100px;
                margin-left: 100px;
                font-size: 17px;
                margin-bottom: 15px;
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
        <div class="wrapper">
            <div class="bg">
                <!-- Background section, can add additional content here if needed -->
            </div>
            <div class="about-container">
                <div class="image-container">
                    <img src="img/demo.png" alt="Fresh Vegetables">
                </div>

                <div class="text-container">
                    <h1>About Us</h1>
                    <p>Welcome to Online Vegetable Store, your go-to online destination for fresh, high-quality vegetables!
                        We’re
                        passionate about delivering farm-fresh produce directly to your door, making healthy eating
                        convenient and easy.</p>
                    <a href="about1.jsp">Read More</a>
                  
<!--                    <p style="border: 2px solid black; border-radius: 5px; margin-top: 40px; padding: 10px;">
                        <b>Note : </b>  If you are purchasing in bulk or need a large quantity, 
                        please contact the dealer directly for special pricing and bulk order details
                        <h4><i class="fa-solid fa-phone" style="font-size: 24px;"></i> +91 9356831302 / 9834350848</h4>
                    </p>-->

                </div>
            </div>
        </div>
    </body>
</html>
