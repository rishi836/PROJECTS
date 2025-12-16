<%-- 
    Document   : allproduct
    Created on : Dec 30, 2024, 1:53:19 AM
    Author     : barak
--%>

<%@page import="java.util.List"%>
<%@page import="com.entity.ProductDtls"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.DAO.ProdDAOImpl"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@page isELIgnored="false" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <script src='https://kit.fontawesome.com/a076d05399.js' crossorigin='anonymous'></script>
        <title>ALL Product</title>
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



            h4{
                text-align: center;
                padding: 20px;
                padding-bottom: 5px;
                font-size: 28px;
            }

            hr {
                border: none;
                height: 2px;
                background-color: black;
            }
            .table {
                width: 100%;
                margin: 20px 0;
                border-collapse: collapse;
                box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            }

            .table thead {
                background-image: linear-gradient(to top, #e8198b 0%, #c7eafd 100%);
                color: black;
                font-size: 18px;
            }

            .table th {
                padding: 12px 15px;
                text-align: left;
                font-size: 1em;
            }

            .table tbody tr {
                background-color: #f9f9f9;
                transition: background-color 0.3s;
            }

            .table tbody tr:hover {
                background-color: #f1f1f1;
            }

            .table td, .table th {
                border: 1px solid #ddd;
                padding: 10px;
                text-align: center;
            }

            .table td{
                align-content: center;
                border: 1px solid #ddd;
                padding: 10px;

            }

            .table tbody tr:nth-child(even) {
                background-color: #f1f1f1;
            }

            .table {
                border-radius: 8px;
                overflow: hidden;
            }

            .table tfoot {
                background-color: #007bff;
                color: #fff;
            }

            @media (max-width: 768px) {
                .table th, .table td {
                    padding: 8px;
                    font-size: 0.9em;
                }
            }


            td {

                text-align: center;

            }

            td a {
                align-content: center;
                display: inline-block;
                padding: 8px 15px 5px 10px;
                margin: 5px;
                text-decoration: none;
                font-weight: bold;
                border-radius: 5px;
                transition: background-color 0.3s ease;
            }


            .btnedit{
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
                width: 150px;
                align-items: center;
                appearance: none;
                background-image: radial-gradient(100% 100% at 100% 0, #a8ff78 0, #78ff54 100%);
                border: 0;
                border-radius: 6px;
                box-shadow: rgba(45, 35, 66, .4) 0 2px 4px,rgba(45, 35, 66, .3) 0 7px 13px -3px,rgba(58, 65, 111, .5) 0 -3px 0 inset;
                box-sizing: border-box;
                color: 000;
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

            footer .footer-content h4 {
                margin: 0;
                font-size: 16px;
            }


            .succMsg, .failedMsg {
                text-align: center;


                margin: 20px 0; 
            }

            .succMsg {
                color: black; 
                font-weight: bold;

            }

            .failedMsg {
                color: black; 
                font-weight: bold;
            }
            /* Overlay Styling */
            .overlay {
                position: fixed;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background-color: rgba(0, 0, 0, 0.5);
                display: none;
                z-index: 10;
            }

            /* Popup Styling */
            .popup {
                position: fixed;
                top: 50%;
                left: 50%;
                transform: translate(-50%, -50%);
                width: auto;
                height: white;

                background-color: #ffffff;
                /*                background: transparent;*/
                border: 3px solid rgba(255,255,255,0.5);
                border-radius: 20px;
                box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
                backdrop-filter: blur(15px);
                /*                background-color: #ffffff;
                                box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
                                border-radius: 10px;*/
                padding: 20px;
                text-align: center;
                z-index: 11; /* Above overlay */
                display: none; /* Hidden by default */

            }

            .popup h3 {
                font-size: 18px;
                margin-bottom: 20px;
                color: #333;
            }

            /* Popup Buttons */
            .popup-buttons {
                display: flex;
                /*                justify-content: space-between;*/
                padding-left: 10px;
                padding-right: 10px;
                gap:120px;
            }

            .popup-buttons button {
                padding: 10px 10px;
                border: none;
                border-radius: 5px;
                cursor: pointer;
                font-size: 16px;
                transition: background-color 0.3s ease;
            }


            .btn-close {
                width: 150px;
                align-items: center;
                appearance: none;
                background-image: radial-gradient(100% 100% at 100% 0, #a8ff78 0, #78ff54 100%);
                border: 0;
                border-radius: 6px;
                box-shadow: rgba(45, 35, 66, .4) 0 2px 4px,rgba(45, 35, 66, .3) 0 7px 13px -3px,rgba(58, 65, 111, .5) 0 -3px 0 inset;
                box-sizing: border-box;
                color: 000;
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

            .btn-close:focus {
                box-shadow: #3c4fe0 0 0 0 1.5px inset, rgba(45, 35, 66, .4) 0 2px 4px, rgba(45, 35, 66, .3) 0 7px 13px -3px, #3c4fe0 0 -3px 0 inset;
            }

            .btn-close:hover {
                box-shadow: rgba(45, 35, 66, .4) 0 4px 8px, rgba(45, 35, 66, .3) 0 7px 13px -3px, #3c4fe0 0 -3px 0 inset;
                transform: translateY(-2px);
            }

            .btn-close:active {
                box-shadow: #3c4fe0 0 3px 7px inset;
                transform: translateY(2px);
            }


            .btn-close {
                background-color: #c82333;
                color: black;
            }

            .btn-close:hover {
                background-color: yellow;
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



        </style>

        <script>
            function showPopup(deleteUrl) {
                document.querySelector('.overlay').style.display = 'block';
                document.querySelector('.popup').style.display = 'block';
                document.querySelector('#confirmDelete').onclick = function () {
                    window.location.href = deleteUrl;
                };
            }

            function closePopup() {
                document.querySelector('.overlay').style.display = 'none';
                document.querySelector('.popup').style.display = 'none';
            }
        </script>
    </head>
    <body>


        <h4>All Product Table</h4>


        <c:if test="${not empty succMsg}">
            <p class="succMsg">${succMsg}</p>
            <c:remove var="succMsg" scope="session"/>
        </c:if>

        <c:if test="${not empty failedMsg}">
            <p class="failedMsg">${failedMsg}</p>
            <c:remove var="failedMsg" scope="session"/>
        </c:if>


        <hr>


        <table class="table">
            <thead>
                <tr>
                    <th scope="col">ID</th>
                    <th scope="col">Image</th>
                    <th scope="col">Product Name</th>
                    <th scope="col">Category</th>
                    <th scope="col">Quantity</th>
                    <th scope="col">Price</th>
                    <th scope="col">Status</th>
                    <th scope="col">Action</th>

                </tr>
            </thead>
            <tbody>
                <%
                    ProdDAOImpl dao = new ProdDAOImpl(DBConnect.getConn());
                    List<ProductDtls> list = dao.getAllProds();
                    for (ProductDtls pd : list) {
                %>
                <tr>
                    <th><%=pd.getPid()%></th>
                    <td><img src="/my_project/veg_imgs/<%= pd.getPhoto() != null ? pd.getPhoto() : "default.jpg"%>" 
                             style="width: 50px; height: 50px;"></td>
                    <td><%=pd.getPname()%></td>
                    <td><%=pd.getCategory()%></td>
                    <td><%=pd.getQuan()%></td>
                    <td>₹ <%=pd.getPrice()%></td>
                    <td><%=pd.getStatus()%></td>
                    <td>    
                        <a href="editProduct.jsp?id=<%=pd.getPid()%>" class="btnedit">
                            <i class='fas fa-edit'></i>Edit
                        </a>
                        <a href="#" class="btndelete" onclick="showPopup('/my_project/delete?id=<%=pd.getPid()%>')">
                            <i class="fa fa-trash"></i>Delete
                        </a>
                    </td>

                </tr>
                <%
                    }
                %>

            </tbody>
        </table>
        <!--    <footer>
                <div class="footer-content">
                    <h4>© 2024 Copyright : Design and Developed by Mallinath and Vinayak</h4>
                </div>
            </footer>-->
        <div class="overlay" onclick="closePopup()"></div>
        <div class="popup">
            <h3>Are you sure you want to delete this product?</h3>
            <div class="popup-buttons">
                <button class="btn-close" onclick="closePopup()">Close</button>
                <button class="btn-delete" id="confirmDelete">Delete</button>
            </div>
        </div>

    </body>
</html>  