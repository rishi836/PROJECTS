<%-- 
    Document   : register
    Created on : Dec 25, 2024, 1:38:20 AM
    Author     :Mahi
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@page isELIgnored="false" %>

<!DOCTYPE html>
<html>

    <head>
        <title>Add Product</title>
        <%@include file="navbar.jsp" %>
        <c:if test="${empty userobj}">
            <c:redirect url="/login.jsp"></c:redirect>
        </c:if>


        <style>
            * {
                margin: 0;
                padding: 0;
                font-family: 'Arial', sans-serif;
            }

            section {
                padding-top: 30px;
                padding-bottom: 30px;
                display: flex;
                justify-content: center;
                align-items: center;
                min-height: 100vh;
                width: 100%;
                background: url("images/3667922.jpg") no-repeat;
                background-position: center;
                background-size: cover;
                animation: moveBackground 20s linear infinite;
            }

            .form-box {
                padding-top: 15px;
                padding-bottom: 30px;
                position: relative;
                width: 400px;
                height: auto;
                background: transparent;
                border: 3px solid black;
                border-radius: 20px;
                backdrop-filter: blur(10px);
                display: flex;
                justify-content: center;
                align-items: center;
            }

            h2 {
                padding-top: 10px;
                font-size: 2em;
                color: black;
                text-align: center;
            }

            .inputbox {
                position: relative;
                margin: 30px 0;
                width: 350px;
                border-bottom: 1px solid black;
            }

            .inputbox label {
                position: absolute;
                padding-top: 50px;
                left: 8px;
                transform: translateY(-50%);
                color: black;
                font-size: 1.2em;
                pointer-events: none;
                transition: 0.5s ease;
            }

            .inputbox input {
                width: 100%;
                height: 40px;
                background: transparent;
                border: none;
                outline: none;
                font-size: 1em;
                padding: 0 35px 0 5px;
                color: black;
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
        <form action="../add_prods" method="post" enctype="multipart/form-data">
            <section>
                <div class="form-box">
                    <div class="form-value">

                        <h2> Add Product</h2>

                        <c:if test="${not empty succMsg}">
                            <p class="succMsg">${succMsg}</p>
                            <c:remove var="succMsg" scope="session"/>
                        </c:if>

                        <c:if test="${not empty failedMsg}">
                            <p class="failedMsg">${failedMsg}</p>
                            <c:remove var="failedMsg" scope="session"/>
                        </c:if>

                        <!-- Product Name -->
                        <div class="inputbox">
                            <label for="pname">Product Name</label><br><br>
                            <input type="text" name="pname" required>
                        </div>

                        <!-- Category -->
                        <div class="inputbox">
                            <label for="category">Category</label><br><br><br>
                            <select id="category" name="category" required style="width: 250px; height: 30px; font-size: 16px; border-radius: 5px; background: transparent;">
                                <option value="">Select Category</option>
                                <option value="Leafy Greens">Leafy Greens</option>
                                <option value="Root Vegetables">Root Vegetables</option>
                                <option value="Fruiting Vegetables">Fruiting Vegetables</option>
                                <option value="Fruits">Fruits</option>

                            </select>
                        </div>

                        <div class="inputbox">
                            <label for="quan">Quantity</label><br><br><br>
                            <select id="quan" name="quan" required style="width: 250px; height: 30px; font-size: 16px; border-radius: 5px; background: transparent;">
                                <option value="">Select Quantity</option>
                                <option value="1 piece">1 piece</option>
                                <option value="2 piece"> 2 piece</option>
                                <option value="3 piece"> 3 piece</option>
                                <option value="1 dozen"> 1 dozen</option>
                                <option value="2 dozen">2 dozen</option>
                                <option value="3 dozen">3 dozen</option>
                                <option value="1 kg">1 kg</option>
                                <option value="2 kg">2 kg</option>
                                <option value="3 kg"> 3 kg</option>
                            </select>

                        </div>

                        <!-- Price -->
                        <div class="inputbox">
                            <label for="price">Price </label><br><br>
                            <input type="number" id="price" name="price" step="1" required>
                        </div>

                        <!-- Status -->
                        <div class="inputbox">
                            <label for="status">Status</label><br><br><br>
                            <select name="status" id="status" required style="width: 150px; height: 30px; font-size: 16px; border-radius: 5px; background: transparent;">
                                <option value="" disabled selected>Select Status</option>
                                <option value="Active">Active</option>
                                <option value="Inactive">Inactive</option>
                            </select>
                        </div>

                        <!-- Image Upload -->
                        <div class="inputbox">
                            <label for="productImage">Upload Image</label><br><br><br>
                            <input type="file" id="productImage" name="pimg" accept="image/*" required style="width: 100%; height: 40px; font-size: 16px; border-radius: 5px; background: transparent;">
                        </div>

                        <button type="submit">Add Product</button>
                    </div>
                </div>
            </section>
        </form>
    </body>
    <%@include file="footer.jsp" %>
</html>
