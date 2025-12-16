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
                font-size: 25px;
                margin-left: 40px;
                margin-right: 40px;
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

                <div class="text-container">
                    <p>Welcome to Online Vegetable Store, your go-to online destination for fresh, high-quality vegetables!
                        We’re passionate about delivering farm-fresh produce directly to your door, making healthy eating convenient and easy. 
                        Whether you're a seasoned chef or someone looking to improve your diet, our store offers a wide variety
                        of fresh vegetables that cater to all tastes and nutritional needs.
                        We understand that life can get busy, and shopping for fresh, 
                        quality ingredients can often take a backseat. That’s where we come in! With just a few clicks, 
                        you can have farm-fresh vegetables delivered straight to your doorstep—saving you time and ensuring you always have the
                        freshest ingredients for your meals. Our simple and efficient online ordering process allows you to shop for everything from
                        leafy greens like spinach and kale to root vegetables such as carrots, potatoes, and more.
                        We work closely with trusted local farmers who grow their produce sustainably, 
                        ensuring you receive vegetables that are not only fresh but also nutritious. With our commitment to freshness, convenience,
                        and quality, we make it easy for you to enjoy a healthy lifestyle, one meal at a time. 
                        Choose Online Vegetable Store and let us take care of your vegetable needs so you can focus on what matters most—enjoying healthy, delicious meals with your loved ones..
                    </p>
                    <b style="font-size: 30px;">Thank You...!!!!</b>
                </div>
            </div>
        </div>
    </body>
    <%@include file="all_files/footer.jsp" %>
</html>
