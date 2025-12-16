<%-- 
    Document   : OrderSucces
    Created on : Jan 31, 2025, 1:18:06 AM
    Author     : barak
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Order Succes PAge</title>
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
            .btnedit{
                width: 100px;
                align-items: center;
                appearance: none;
                background-image: radial-gradient(100% 100% at 100% 0, #5adaff 0, #5468ff 100%);
                border: 0;
                border-radius: 6px;
                box-shadow: rgba(45, 35, 66, .4) 0 2px 4px,rgba(45, 35, 66, .3) 0 7px 13px -3px,rgba(58, 65, 111, .5) 0 -3px 0 inset;
                box-sizing: border-box;
                color: black;
                cursor: pointer;
                display: inline-flex;
                height: 40px;
                justify-content: center;
                line-height: 1;
                list-style: none;
                overflow: hidden;
                padding: 10px 20px;
                position: relative;
                text-align: left;
                text-decoration: none;
                transition: box-shadow .15s,transform .15s;
                user-select: none;
                -webkit-user-select: none;
                touch-action: manipulation;
                white-space: nowrap;
                will-change: box-shadow,transform;
                font-size: 18px;
                margin-bottom: 10px;
                box-shadow: 20px 20px 20px #6d8dad;
            }

            .btnedit:focus {
                box-shadow: #3c4fe0 0 0 0 1.5px inset, rgba(45, 35, 66, .4) 0 2px 4px, rgba(45, 35, 66, .3) 0 7px 13px -3px, #3c4fe0 0 -3px 0 inset;
            }

            .btnedit:hover {
                box-shadow: rgba(45, 35, 66, .4) 0 4px 8px, rgba(45, 35, 66, .3) 0 7px 13px -3px, #3c4fe0 0 -3px 0 inset;
                transform: translateY(-2px);
            }

            .btnedit:active {
                box-shadow: #3c4fe0 0 3px 7px inset;
                transform: translateY(2px);
            }


            .btndelete {
                width: 180px;
                align-items: center;
                appearance: none;
                background-image: radial-gradient(100% 100% at 100% 0, #a8ff78 0, #78ff54 100%);
                border: 0;
                border-radius: 6px;
                box-shadow: rgba(45, 35, 66, .4) 0 2px 4px,rgba(45, 35, 66, .3) 0 7px 13px -3px,rgba(58, 65, 111, .5) 0 -3px 0 inset;
                box-sizing: border-box;
                color: black;
                cursor: pointer;
                display: inline-flex;
                height: 40px;
                justify-content: center;
                line-height: 1;
                list-style: none;
                overflow: hidden;
                padding-left: 10px;
                padding-right: 10px;
                position: relative;
                text-align: left;
                text-decoration: none;
                transition: box-shadow .15s,transform .15s;
                user-select: none;
                -webkit-user-select: none;
                touch-action: manipulation;
                white-space: nowrap;
                will-change: box-shadow,transform;
                font-size: 18px;
                margin-left: 20px;
                margin-bottom: 10px;
                box-shadow: 24px 24px 30px #6d8dad;
            }

            .btndelete:focus {
                box-shadow: #3c4fe0 0 0 0 1.5px inset, rgba(45, 35, 66, .4) 0 2px 4px, rgba(45, 35, 66, .3) 0 7px 13px -3px, #3c4fe0 0 -3px 0 inset;
            }

            .btndelete:hover {
                box-shadow: rgba(45, 35, 66, .4) 0 4px 8px, rgba(45, 35, 66, .3) 0 7px 13px -3px, #3c4fe0 0 -3px 0 inset;
                transform: translateY(-2px);
            }

            .btndelete:active {
                box-shadow: #3c4fe0 0 3px 7px inset;
                transform: translateY(2px);
            }
        </style>
    </head>
    <body>
        <%@include file="all_files/navbar.jsp" %>
        <c:if test="${empty userobj}">
            <c:redirect url="login.jsp"></c:redirect>
        </c:if>
        <div class="wrapper">
            <div class="bg">
                <!-- Background section, can add additional content here if needed -->
            </div>
            <div class="about-container">
                <div class="image-container">
                    <img src="img/order.png" alt="Fresh Vegetables">
                </div>

                <div class="text-container">
                    <h1>Thank You</h1>
                    <h4 style="margin-bottom: 5px;">Your Order Successfully</h4>
                    <h4>Within 30 minutes your order will be delivered in your address </h4>

                    <div class="button-container">
                        <a href="index.jsp" class="btnedit">Home</a>
                        <a href="order.jsp" class="btndelete">View Order</a>
                    </div>

                </div>
            </div>
        </div>
        <%@include file="all_files/footer.jsp" %>
    </body>
</html>
