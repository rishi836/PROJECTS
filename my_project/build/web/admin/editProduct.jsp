<%-- 
    Document   : register
    Created on : Dec 25, 2024, 1:38:20 AM
    Author     :Mahi
--%>

<%@page import="com.entity.ProductDtls"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.DAO.ProdDAOImpl"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@page isELIgnored="false" %>

<!DOCTYPE html>
<html>

    <head>
        <title> edit Product</title>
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
                display: flex;
                justify-content: center;
                align-items: center;
                min-height: 120vh;
                width: 100%;
                background: url("images/3667922.jpg") no-repeat;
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


            /*            .form-box {
                            padding-top: 20px;
                            width: 100%;
                            max-width: 500px;
                            height: auto;
                            background: transparent;
                            border: 3px solid black;
                            border-radius: 20px;
                            backdrop-filter: blur(10px);
                        }*/



            .form-box {
                padding-top: 30px;
                padding-bottom: 30px;
                padding-left: 10px;
                padding-right: 10px;
                position: relative;
                width: auto;
                height: auto;
                /* background-image: linear-gradient(to top, #0fd850 0%, #f9f047 100%); */
                background: transparent;
                border: 3px solid black;
                border-radius: 20px;
                backdrop-filter: blur(10px);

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
                margin: 30px 0 ;
                width: 350px;
                border-bottom: 1px solid black;
            }

            .inputbox label {
                position: absolute;
                /*                top: 50%;*/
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



            /*            .inputbox input:focus~label,
                        .inputbox input:valid~label {
                            top: -10px;
                            left: 5px;
                            font-size: 1em;
            
                        }*/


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
                padding-left: 10px;
                /*                justify-content: center;*/
                width: 350px;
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
                color: black;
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


    <%
        int id = Integer.parseInt(request.getParameter("id"));
        ProdDAOImpl dao = new ProdDAOImpl(DBConnect.getConn());
        ProductDtls pd = dao.getProdById(id);

    %>


    <form action="../edit_prods" method="post">

        <body>
            <section>
                <div class="form-box">
                    <div class="form-value">

                        <h2> Update Product</h2>




                        <!-- Product Id -->


                        <input type="hidden" name="id" required value="<%=pd.getPid()%>">





                        <!-- Product Name -->
                        <div class="inputbox">
                            <label for="pname">Product Name</label><br><br>
                            <input type="text" name="pname" required value="<%=pd.getPname()%>">

                        </div>

                        <!-- Category -->
                        <div class="inputbox">
                            <label for="category">Category</label><br><br><br>

                            <select id="category" name="category" required style="width: 250px; height: 30px; font-size: 16px;
                                    border-radius: 5px; background: transparent;">
                                <option value="">Select Category</option>
                                <option value="Leafy Greens" <%= "Leafy Greens".equals(pd.getCategory()) ? "selected" : ""%>>Leafy Greens</option>
                                <option value="Fruiting Vegetables" <%= "Fruiting Vegetables".equals(pd.getCategory()) ? "selected" : ""%>>Fruiting Vegetables</option>
                                <option value="Root Vegetables" <%= "Root Vegetables".equals(pd.getCategory()) ? "selected" : ""%>>Root Vegetables</option>
                                <option value="Fruits" <%= "Fruits".equals(pd.getCategory()) ? "selected" : ""%>>Fruits</option>

                            </select>

                            <!--                            <select id="category" name="category" required style="width: 250px; height: 30px; font-size: 16px;
                                                                border-radius: 5px;  background: transparent;" >
                                                            <option value="">Select Category</option>
                                                            <option value="Leafy Greens">Leafy Greens</option>
                                                            <option value="Root Vegetables">Root Vegetables</option>
                                                            <option value="Fruiting Vegetables">Fruiting Vegetables</option>
                                                            <option value="Cruciferous Vegetables">Cruciferous Vegetables</option>
                                                            <option value="Allium Vegetables">Allium Vegetables</option>
                                                            <option value="Exotic/Seasonal Vegetables">Exotic/Seasonal Vegetables</option>
                                                            <option value="Herbs">Herbs</option>
                                                            <option value="Fresh Cut Vegetables">Fresh Cut Vegetables</option>
                                                            <option value="Organic Vegetables">Organic Vegetables</option>
                                                            <option value="Frozen Vegetables">Frozen Vegetables</option>
                                                            <option value="Pickled & Preserved Vegetables">Pickled & Preserved Vegetables</option>
                                                        </select>-->
                        </div>

                                <div class="inputbox">
                                    <label for="quan">Quantity</label><br><br><br>
                                    <select id="quan" name="quan" required style="width: 250px; height: 30px; font-size: 16px;
                                            border-radius: 5px; background: transparent;">
                                        <option value="1 piece" <%= "1 piece".equals(pd.getQuan()) ? "selected" : ""%>>1 piece</option>
                                        <option value=2 piece"<%= "2 piece".equals(pd.getQuan()) ? "selected" : ""%>>2 piece</option>
                                        <option value="3 piece"<%= "3 piece".equals(pd.getQuan()) ? "selected" : ""%>>3 piece</option>
                                         <option value="1 dozen" <%= "1 dozen".equals(pd.getQuan()) ? "selected" : ""%>>1 dozen</option>
                                        <option value="2 dozen"<%= "2 dozen".equals(pd.getQuan()) ? "selected" : ""%>>2 dozen</option>
                                        <option value="3 dozen"<%= "3 dozen".equals(pd.getQuan()) ? "selected" : ""%>>3 dozen</option>
                                         <option value="1 kg" <%= "1 kg".equals(pd.getQuan()) ? "selected" : ""%>>1 kg</option>
                                        <option value="2 kg"<%= "2 kg".equals(pd.getQuan()) ? "selected" : ""%>>2 kg</option>
                                        <option value="3 kg"<%= "3 kg".equals(pd.getQuan()) ? "selected" : ""%>>3 kg</option>
                                    </select>
                                    
                                </div>

                        <!-- Price -->
                        <div class="inputbox">
                            <label for="price">Price </label><br><br>
                            <input type="number" id="price" name="price" step="1" required   value="<%=pd.getPrice()%>">
                        </div>


                        <!-- Status -->
                        <div class="inputbox">
                            <label for="status">Status</label><br><br><br>
                            <select name="status" id="status" required 
                                    style="width: 150px; height: 30px; font-size: 16px; border-radius: 5px; background: transparent;">
                                <%
                                    // Determine which option should be selected
                                    String status = pd.getStatus();
                                %>
                                <option value="Active" <%= "Active".equals(status) ? "selected" : ""%>>Active</option>
                                <option value="Inactive" <%= "Inactive".equals(status) ? "selected" : ""%>>Inactive</option>
                            </select>
                        </div>




                        </select>
                    </div>


                    <!-- Image Upload -->
                    <!--
                                    <div class="inputbox">
                                            <label for="productImage">Upload Image</label><br><br>
                                            <img src="/my_project/veg_imgs/<%=pd.getPhoto()%>" alt="Current Product Image" 
                                                 style="width: 100px; height: 85px; margin-bottom: 10px; margin-left: 10px;">
                                            <input type="file" id="productImage" name="pimg" accept="image/*"
                                                   style="width: 100%; height: 40px; font-size: 16px; border-radius: 5px; background: transparent;">
                                        </div>
                    -->

                    <!--
                                            <div class="inputbox">
                                                <label for="productImage">Upload Image</label><br><br><br>
                                                <input type="file" id="productImage" name="pimg" accept="image/*" required   
                                                       style="width: 100%; height: 40px; font-size: 16px; border-radius: 5px; 
                                                       background: transparent; ">
                                            </div>-->

                    <button type="submit">Edit Product</button>


                </div>
            </section>
        </body>
    </form>
    <%@include file="footer.jsp" %>
</html>


