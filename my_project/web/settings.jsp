<%-- 
    Document   : settings
    Created on : Jan 21, 2025, 6:02:58 PM
    Author     : barak
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" rel="stylesheet">
        <!-- For Font Awesome 6 -->
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>User Setting Page</title>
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

            .container-box {
                background: transparent;
                backdrop-filter: blur(3px);
                padding: 15px 9px;
                width: 80%;
                min-height: 75vh;
                border: 3px solid black;
                border-radius: 10px;
                margin-top: 50px;
                margin-left: 150px;
                box-shadow: 24px 24px 30px #6d8dad;
            }

            .container-box h1 {
                text-align: center;
                padding-bottom: 15px;
                font-size: 35px;
                margin-top: 15px;
            }

            .container-box a{
                text-decoration: none;
            }

            .container-box h3 {
                text-align: center;
                padding-bottom: 10px;
                font-size: 25px;
                margin-top: 15px;
            }

            .container-box p{
                font-size: 13px;
                font-weight: bold;
            }

            .box-container {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
                gap: 20px;
                margin-bottom: 40px;
                margin-left: 40px;
                margin-right: 40px;
                margin-top: 40px;
            }
            
             .box-container1 {
                display: grid;
                width:550px;
/*                grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));*/
                gap: 20px;
                margin-bottom: 40px;
                margin-left: 325px;
                margin-right: 40px;
                margin-top: 40px;
            }

            .box {
                width: 70%;
                margin-left: 80px;
                margin-bottom: 15px;
                background: white;
                border: 2px solid black;
                padding: 20px;
                border-radius: 8px;
                box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
                text-align: center;
            }



            .box h3 {
                margin-top: 10px;
                font-size: 20px;
                color: #333;
                margin-bottom: 5px;
            }

            .btn {
                display: inline-block;
                padding: 10px 20px;
                background-color: #007bff;
                color: white;
                border-radius: 5px;
                font-size: 16px;
                cursor: pointer;
                text-align: center;
                transition: background-color 0.3s ease;
            }

            .btn:hover {
                background-color: #0056b3;
            }
        </style>

    </head>
    <body>
        <c:if test="${empty userobj}">
            <c:redirect url="/login.jsp"></c:redirect>
        </c:if>

        <div class="container-box">

                <h1>Hello - ${userobj.uname}</h1>

                <hr style="height: 2px; background-color: black;">
            <div class="box-container1">
                <div class="box">
                    <a href="edit_profile.jsp">
                        <h3><i class="fa-solid fa-user-pen" style="padding-bottom: 5px; font-size: 30px;"></i> <br>
                            Login & Security (Edit Profile)
                        </h3>
                    </a>
                </div>
<!--                <div class="box">
                    <a href="user_address.jsp">
                        <h3><i class="fa-solid fa-location-dot"  style="padding-bottom: 5px; font-size: 30px;"></i><br>
                            Address
                        </h3>
                    </a>
                    <p>Edit Address</p>
                </div>-->

            </div>

            <div class="box-container">
                <div class="box">
                    <a href="order.jsp">
                        <h3> <i class="fas fa-box-open"  style="padding-bottom: 5px; font-size: 30px;"></i><br>
                            My Order
                        </h3>
                    </a>
                    <p>Track My Order</p>
                </div>
                <div class="box">
                    <a href="helpline.jsp">
                        <h3><i class="fa-solid fa-circle-user" style="padding-bottom: 5px; font-size: 30px;"></i><br>
                            Help Center
                        </h3>
                    </a>
                    <p>24*7 Service</p>
                </div>

            </div>

        </div>

    </body>

</html>
