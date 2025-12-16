<%-- 
    Document   : edit_profile
    Created on : Jan 21, 2025, 11:19:22 PM
    Author     : barak
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@page isELIgnored="false" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit Profile</title>
        <%@include file="all_files/navbar.jsp" %>

        <style>
            * {
                margin: 0;
                padding: 0;
                font-family: 'Arial', sans-serif;
            }

            section {
                display: flex;
                justify-content: center;
                align-items: center;
                min-height: 85vh;
                width: 100%;
                background: url("img/demojpg.jpg") no-repeat;
                background-position: center;
                background-size: cover;
                animation: moveBackground 20s linear infinite; /* animation name, duration, and loop */
            }

            /*            @keyframes moveBackground {
                            0% {
                                background-position: center center;
                            }
                            50% {
                                background-position: left top;
                            }
                            100% {
                                background-position: center center;
                            }
                        }*/


            .form-box {
                position: relative;
                width: 400px;
                min-height: 500px;
                /* background-image: linear-gradient(to top, #0fd850 0%, #f9f047 100%); */
                background: transparent;
                border: 3px solid black;
                border-radius: 20px;
                backdrop-filter: blur(15px);
                display: flex;
                justify-content: center;
                align-items: center;
            }

            h2 {
                font-size: 2em;
                color: black;
                text-align: center;
            }





            .inputbox {
                position: relative;
                margin: 30px 0;
                width: 350px;
                border-bottom: 2px solid black;
            }

            .inputbox label {
                position: absolute;
                top: 50%;
                left: 15px;
                transform: translateY(-50%);
                color: black;
                font-size: 1em;
                pointer-events: none;
                transition: 0.5s ease;
            }

            .inputbox input {
                width: 100%;
                height: 50px;
                background: transparent;
                border: none;
                outline: none;
                font-size: 1em;
                padding: 0 35px 0 5px;
                color: black;
            }



            .inputbox input:focus~label,
            .inputbox input:valid~label {
                top: -10px;
                left: 5px;
                font-size: 1em;

            }


            .inputbox ion-icon {
                position: absolute;
                right: 8px;
                color: black;
                font-size: 1.2em;
                top: 20px;
            }


            .form-group {
                margin-bottom: 15px;
            }
            button {
                width: 100%;
                height: 40px;
                border-radius: 40px;
                background-image: linear-gradient(-20deg, #b721ff 0%, #21d4fd 100%);
                border: none;
                outline: none;
                cursor: pointer;
                font-size: 1em;
                font-weight: 600;
            }

            .register {
                font-size: 0.9em;
                color: white;
                text-align: center;
                margin: 25px 0 10px;
            }

            .register p a {
                text-decoration: none;
                color: #000;
                font-weight: 600;
            }

            .register p a:hover {
                text-decoration: underline;

            }

            .succMsg, .failedMsg {
                text-align: center;


                margin: 20px 0; 
            }

            .succMsg {
                color: black; 
            }

            .failedMsg {
                color: black; 
            }




        </style>

    </head>
    <body>
        <form action="update_profile" method="post">

            <c:if test="${empty userobj}">
                <c:redirect url="/login.jsp"></c:redirect>
            </c:if>

           
            <section>
                <div class="form-box">
                    <div class="form-value">
                        <form action="#">
                            <h2> Edit Profile</h2>

                            <c:if test="${not empty succMsg}">
                                <p class="failedMsg">${succMsg}</p>
                                <c:remove var="succMsg" scope="session"/>
                            </c:if>

                            <c:if test="${not empty failedMsg}">
                                <p class="failedMsg">${failedMsg}</p>
                                <c:remove var="failedMsg" scope="session"/>
                            </c:if>
                                
                            <div class="inputbox">
                                
        <input type="hidden" value="${userobj.uid}" name="uid">
        <input name="fname" type="text" required value="${userobj.uname}">
        <label for="">Username</label>
    </div>

    <div class="inputbox">
        <input name="email" type="email" required value="${userobj.email}">
        <label for="">Email</label>
    </div>

    <div class="inputbox">
        <input name="phone" type="text" required value="${userobj.phone}">
        <label for="">Phone</label>
    </div>

    <div class="inputbox">
        <input name="password" type="password" required>
        <label for="">Password</label>
    </div>

    <button type="submit">Update</button>

                </div>
            </section>

            <script type="module" src="https://unpkg.com/ionicons@7.1.0/dist/ionicons/ionicons.esm.js"></script>
            <script nomodule src="https://unpkg.com/ionicons@7.1.0/dist/ionicons/ionicons.js"></script>
        </form>
    </body>
    <%@include file="all_files/footer.jsp" %>
</html>
