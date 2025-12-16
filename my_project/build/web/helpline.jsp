<%-- 
    Document   : helpline
    Created on : Jan 22, 2025, 11:36:16 PM
    Author     : barak
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Helpline</title>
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
                border: 2px solid rebeccapurple;
                border-bottom-right-radius: 30px;
                border-top-left-radius: 30px;
                margin-left: 80px;
                margin-right: 30px;
                width: 80%;
                height: 400px;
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
        <c:if test="${empty userobj}">
            <c:redirect url="/login.jsp"></c:redirect>
        </c:if>
        <div class="wrapper">
            <div class="bg">
                <!-- Background section, can add additional content here if needed -->
            </div>
            <div class="about-container">
                <div class="image-container">
                    <img src="img/helpline.png" alt="Fresh Vegetables">
                </div>

                <div class="text-container">
                    <h1>24*7 Service</h1>
                    <h4><i class="fa-solid fa-phone" style="font-size: 24px;"></i> +91 9356831302 / 9834350848</h4>
                    <h4><i class="fa-solid fa-envelope" style="font-size: 24px; margin-top: 10px; margin-right: 5px;"></i>  mbarakade2@gmail.com  / vk@gmail.com</h4>

                </div>
            </div>
        </div>
    </body>
    <%@include file="all_files/footer.jsp" %>
</html>
