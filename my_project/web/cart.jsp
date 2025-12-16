<%-- 
    Document   : cart
    Created on : Jan 20, 2025, 1:04:34 AM
    Author     : barak
--%>

<%@page import="java.util.List"%>
<%@page import="com.entity.Cart"%>
<%@page import="com.entity.User"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.DAO.CartDAOImpl"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@page isELIgnored="false" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Cart</title>
        <%@include file="all_files/navbar.jsp" %>

        <c:if test="${empty userobj}">
            <c:redirect url="login.jsp"></c:redirect>
        </c:if>

        <style>
            * {
                margin: 0;
                padding: 0;
                font-family: 'Arial', sans-serif;
            }

            body{
                background: url("img/demojpg.jpg") no-repeat;
                background-position: center;
                background-size: cover;


            }

            .cart{
                margin-top: 30px;
                margin-left: 30px;
                background:  transparent;
                backdrop-filter: blur(25px);
                width: 60%;
                height: auto;
                float: left;
                text-align: center;
                border: 2px solid black;
                border-radius: 10px; 
            }

            .cart h2{
                margin-top: 20px;
                margin-bottom: 20px;
            }
            .cart table {
                width: 96%;
                border-collapse: collapse;
                margin-bottom: 30px;
                margin-left: 18px;
                margin-right: 18px;

            }

            th,
            td {
                border: 1px solid black;
                background: transparent;
                padding: 8px;
                text-align: center;
                flex-direction: column;

            }

            th {
                background: transparent;
                font-weight: bold;
                color: #333;
                text-align: center;
            }

            /*            tr:nth-child(even) {
                            background-color: #f9f9f9;
                        }*/

            /*            tr:hover {
                            background-color: #f1f1f1;
                        }*/

            .my-profile{
                margin-top: 30px;
                margin-right: 30px;
                margin-bottom: 30px;
                background:  transparent;
                backdrop-filter: blur(25px);
                width: 35%;
                height: auto;
                float: right;
                text-align: center;
                border: 2px solid black;
                border-radius: 10px; 
            }

            .my-profile h2{
                margin-top: 20px;
                margin-bottom: 20px;
            }

            .my-profile form-row {
                display: flex;
                flex-wrap: wrap;
                gap: 20px;
            }

            .form-group {
                display: flex;
                flex-direction: column;
                flex: 1;
                margin-top: 5px;
                margin-left: 20px;
                margin-right: 30px;
                margin-bottom: 10px;
            }

            .form-group label {
                text-align: left;
                margin-bottom: 5px;
                font-weight: bold;
            }
            .form-group input {
                color: black;
                background: transparent;
                padding: 10px;
                border: 1px solid black;
                border-radius: 4px;
                font-size: 16px;
            }
            @media (max-width: 600px) {
                .form-row {
                    flex-direction: column;
                }
            }
            
            .form-group input::placeholder{
                color: black;
            }

            .dropdown-list{
                background: transparent;
                width: 100%;
                padding: 10px;
                border: 1px solid #ccc;
                border-radius: 4px;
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


            footer {
                width: 100%;
                background-image: linear-gradient(to top, #0fd850 0%, #f9f047 100%);
                color: black;
                text-align: center;
                padding: 10px 0;
                position: fixed;
                bottom: 0;
                left: 0;

            }

            .succMsg {
                margin-left: 470px;
                width: 40%;
                padding-top: 10px;
                padding-bottom: 10px;
                border: 2px solid black;
                border-bottom-left-radius: 10px;
                border-top-right-radius: 10px;
                background: transparent;
                margin-top: 15px;
                text-align: center;
                color: black; 
                font-weight: bold;
            }

            .failedMsg {
                margin-left:470px;
                width: 40%;
                padding-top: 10px;
                padding-bottom: 10px;
                border: 2px solid black;
                border-bottom-left-radius: 10px;
                border-top-right-radius: 10px;
                background: transparent;
                margin-top: 15px;
                text-align: center;
                color: black; 
                font-weight: bold;
            }

            .btn-delete{
                width: 150px;
                align-items: center;
                appearance: none;
                background-image: radial-gradient(100% 100% at 100% 0, #5adaff 0, #5468ff 100%);
                border: 0;
                border-radius: 6px;
                box-shadow: rgba(45, 35, 66, .4) 0 2px 4px,rgba(45, 35, 66, .3) 0 7px 13px -3px,rgba(58, 65, 111, .5) 0 -3px 0 inset;
                box-sizing: border-box;
                color: greenyellow;
                cursor: pointer;
                display: inline-flex;
                height: 48px;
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
                font-weight: bold;
            }

            .btn-delete:focus {
                box-shadow: #3c4fe0 0 0 0 1.5px inset, rgba(45, 35, 66, .4) 0 2px 4px, rgba(45, 35, 66, .3) 0 7px 13px -3px, #3c4fe0 0 -3px 0 inset;
            }

            .btn-delete:hover {
                box-shadow: rgba(45, 35, 66, .4) 0 4px 8px, rgba(45, 35, 66, .3) 0 7px 13px -3px, #3c4fe0 0 -3px 0 inset;
                transform: translateY(-2px);
            }

            .btn-delete:active {
                box-shadow: #3c4fe0 0 3px 7px inset;
                transform: translateY(2px);
            }


            .button {
                width: 30px;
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
                height: 30px;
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
                font-weight: bold;
            }
            .button:hover{
                box-shadow: rgba(45, 35, 66, .4) 0 4px 8px, rgba(45, 35, 66, .3) 0 7px 13px -3px, #3c4fe0 0 -3px 0 inset;
                transform: translateY(-2px);
            }

            .quantity-btn {
                background: transparent;
                border-radius: 5px;
                border: 2px solid black;
                padding: 5px 10px;
                font-size: 15px;
                cursor: pointer;
            }

            .quantity-btn:hover {
                background-color: blanchedalmond;
            }

            .quan {
                width: 70px;
                height: 30px;
                text-align: center;
                font-size: 15px;
                border-radius: 5px;
                border: 2px solid black;
                background: transparent;
            }
        </style>


    </style>


</head>
<body>

    <c:if test="${not empty succMsg}">
        <p class="succMsg">${succMsg}</p>
        <c:remove var="succMsg" scope="session"/>
    </c:if>

    <c:if test="${not empty failedMsg}">
        <p class="failedMsg">${failedMsg}</p>
        <c:remove var="failedMsg" scope="session"/>
    </c:if>

    <div class="cart">
        <h2>Selected Items</h2>
        <table class="table">
            <thead>
                <tr>
                    <th scope="col">Sr.no</th>
                    <th scope="col">Product Name</th>
                    <th scope="col">Image</th>
                    <th scope="col">Category</th>
                    <th scope="col">Quantity</th>
                    <th scope="col">Price</th>
                    <!--                    <th scope="col">Total</th>-->
                    <th scope="col">Action</th>
                </tr>
            </thead>
            <tbody id="tableBody">

                <%
                    User us = (User) session.getAttribute("userobj");
                %>

                <%
                    CartDAOImpl dao = new CartDAOImpl(DBConnect.getConn());
                    List<Cart> cart = dao.getProductByUser(us.getUid());

                    Double totalPrice = 0.00;
                    for (Cart c : cart) {
                        totalPrice = c.getTotalPrice();
                %>
                <tr>
                    <td></td>
<!--                    <td scope="row"><%= c.getCid()%></td>-->
                    <td><%= c.getPname()%></td>
                    <td><img src="/my_project/veg_imgs/<%= c.getPhoto() != null ? c.getPhoto() : "default.jpg"%>" 
                             style="width: 50px; height: 50px;"></td>
                    <td><%= c.getCategory()%></td>
                    <td><%= c.getQuantity()%></td>

                    <!--                    <td>
                                            <button type="button" id="decrease_<%= c.getCid()%>" class="quantity-btn" onclick="updateQuantity(<%= c.getCid()%>, -1, <%= c.getPrice()%>)">-</button>
                                            <input type="number" id="quantity_<%= c.getCid()%>" class="quan" value="1" min="1"
                                                   style="width: 70px; height: 30px; border-radius: 5px; background: transparent; text-align: center; font-size: 15px;" 
                                                   onchange="updateTotal(<%= c.getCid()%>, <%= c.getPrice()%>)">
                                            <button type="button" id="increase_<%= c.getCid()%>" class="quantity-btn" onclick="updateQuantity(<%= c.getCid()%>, 1, <%= c.getPrice()%>)">+</button>
                                        </td>-->


                    <td>₹ <span id="price_<%= c.getCid()%>"><%= c.getPrice()%></span></td>
<!--                    <td>₹ <span id="total_<%= c.getCid()%>"><%= c.getPrice()%></span></td>-->
                    <td>
                        <a href="remove_product?pid=<%= c.getPid()%>&&uid=<%= c.getUid()%>&&cid=<%= c.getCid()%>">
                            <button class="btndelete">remove</button>
                        </a> 
                    </td>
                </tr>
                <%
                    }
                %>
            </tbody>
            <tr>
                <td></td>
                <td></td>
                <td></td>
                <td></td><!--
                -->                                <td></td>
                <td class="ttl" style="font-weight: bold; font-size: 20px">Total</td>
                <td class="ttl" style="font-weight: bold; font-size: 20px"> ₹ <span id="grandTotal"><%= totalPrice%></span></td>
<!--                <td><%=totalPrice%></td>-->
            </tr>

        </table>
    </div>

    <div class="my-profile">
        <form action="order" method="post">

            <h2>Your Details for Order</h2>
            <div class="form-row">
                <div class="form-group">

                    <input type="hidden" value="${userobj.uid}" name="uid"/>

                    <label for="firstName">Name</label>
                    <input type="text" id="firstName" value="<%=us.getUname()%>" readonly="readonly" name="uname" required>
                </div>
                <div class="form-group">
                    <label for="email">Email</label>
                    <input type="email" id="email" value="<%=us.getEmail()%>" readonly="readonly" name="email" required>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="city">Phone</label>
                    <input type="number" id="phone" value="<%=us.getPhone()%>" readonly="readonly" name="phone" required>
                </div>
                <div class="form-group">
                    <label for="lastName">Address</label>
                    <input type="text" id="lastName"  value="" name="addr" required>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="firstName">Landmark</label>
                    <input type="text" id="firstName" value="" name="landmark" required>
                </div>
                <div class="form-group" t>
                    <label for="lastName">City</label>
                    <input type="text" id="lastName" value="" name="city" required placeholder="Solapur">
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="firstName">State</label>
                    <input type="text" id="state" value="" name="state" required placeholder="Maharashtra" >
                </div>
                <div class="form-group">
                    <label for="lastName">Pincode</label>
                    <input type="number" id="lastName" value="" name="pincode" required>
                </div>

                <div class="form-group">
                    <label for="lastName">Payment Mode</label>
                    <select class="dropdown-list" name="payment"style="font-size: 15px; font-weight: bold;">
                        <option value="no_select">--- select payment mode ---</option>
                        <option value="COD" style="font-size: 15px; font-weight: bold;">Cash on delivery</option>
                    </select>
                </div>

                <div class="button-container">
                    <button class="btnedit">Order Now</button>
                    <a href="index.jsp" class="btndelete">Continue Shopping</a>
                </div>

            </div>
        </form>


    </div>


    <script>
//        function updateTotal(cid, price) {
//            var quantity = document.getElementById('quantity_' + cid).value;
//            var total = price * quantity;
//            document.getElementById('total_' + cid).innerText = total.toFixed(2);
//            updateGrandTotal();
//        }
//
//        function updateQuantity(cid, change, price) {
//            var quantityField = document.getElementById('quantity_' + cid);
//            var currentQuantity = parseInt(quantityField.value);
//
//            var newQuantity = currentQuantity + change;
//
//            if (newQuantity < 1) {
//                newQuantity = 1;
//            }
//
//            quantityField.value = newQuantity;
//
//            var total = price * newQuantity;
//            document.getElementById('total_' + cid).innerText = total.toFixed(2);
//
//            updateGrandTotal();
//        }
//
//        function updateGrandTotal() {
//            var grandTotal = 0;
//            var allTotalElements = document.querySelectorAll('[id^="total_"]');
//            allTotalElements.forEach(function (element) {
//                grandTotal += parseFloat(element.innerText);
//            });
//
//            document.getElementById('grandTotal').innerText = grandTotal.toFixed(2);
//        }
//


//sr no 
        let rows = document.querySelectorAll('#tableBody tr');
        for (let i = 0; i < rows.length; i++) {
            rows[i].cells[0].textContent = i + 1;
        }
    </script>

</body>
</html>
