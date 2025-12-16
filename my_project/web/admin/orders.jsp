<%-- 
    Document   : allproduct
    Created on : Dec 30, 2024, 1:53:19 AM
    Author     : barak
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>


<%@page import="com.entity.Order"%>
<%@page import="java.util.List"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.DAO.OrderDAOImpl"%>

<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@page isELIgnored="false" %>

<%--<%@page contentType="text/html" pageEncoding="UTF-8"%>--%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Orders</title>
        <style>

            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
                font-family: 'Arial', sans-serif;
            }

            h3{
                padding: 20px;
                padding-bottom: 10px;
                text-align: center;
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
                border: 1px solid #ddd;
                padding: 10px;
                text-align: center;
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

            footer {
                width: 100%;
                background-image: linear-gradient(to top, #0fd850 0%, #f9f047 100%);
                color: black;
                text-align: center;
                padding: 20px 0;
                position: fixed;
                bottom: 0;
                left: 0;
            }

            .footer-content h4 {
                margin: 0;
                font-size: 16px;
            }
            
             .succMsg {
                margin-left: 550px;
                width: 30%;
                padding-top: 10px;
                padding-bottom: 10px;
                border: 2px solid black;
                border-bottom-left-radius: 10px;
                border-top-right-radius: 10px;
                background: transparent;
                margin-top: 7px;
                text-align: center;
                color: black; 
                font-weight: bold;
            }

            .failedMsg {
                margin-left:550px;
                width: 30%;
                padding-top: 10px;
                padding-bottom: 10px;
                border: 2px solid black;
                border-bottom-left-radius: 10px;
                border-top-right-radius: 10px;
                background: transparent;
                margin-top: 7pxpx;
                text-align: center;
                color: black; 
                font-weight: bold;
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

        <c:if test="${empty userobj}">
            <c:redirect url="/login.jsp"></c:redirect>
        </c:if>
        <%@include file="navbar.jsp" %>
        
        <h3>Order Table</h3>
        
        <c:if test="${not empty succMsg}">
            <p class="succMsg">${succMsg}</p>
            <c:remove var="succMsg" scope="session"/>
        </c:if>

        <c:if test="${not empty failedMsg}">
            <p class="failedMsg">${failedMsg}</p>
            <c:remove var="failedMsg" scope="session"/>
        </c:if>

        <hr style="margin-top: 10px;">


        <table class="table">
            <thead>
                <tr>
                    <th scope="col">Order ID</th>
                    <th scope="col">Name</th>
                    <th scope="col">Email</th>
                    <th scope="col">Address</th>
                    <th scope="col">Phone No</th>
                    <th scope="col">Product Name</th>
                    <th scope="col">Quantity</th>
                    <th scope="col">Price</th>
                    <th scope="col">Payment Type</th>
                    <th scope="col">Order Cancel</th>
                    

                </tr>
            </thead>
            <tbody>
                <%
                    OrderDAOImpl dao = new OrderDAOImpl(DBConnect.getConn());
                    List<Order> list = dao.getAllOrder();
                    for (Order o : list) {%>
                <tr>
                    <th scope="row"><%=o.getOrder_id()%></th>
                    <td><%=o.getUname()%></td>
                    <td><%=o.getEmail()%></td>
                    <td><%=o.getFulladdr()%></td>
                    <td><%=o.getPhone()%></td>
                    <td><%=o.getPname()%></td>
                    <td><%=o.getQuantity()%></td>
                    <td><%=o.getPrice()%></td>
                    <td><%=o.getPayment()%></td>
                    <td>
                        <a href="/my_project/del?id=<%= o.getId()%>">
                            <button class="btndelete">remove</button>
                        </a>
                    </td>
                </tr>
                <%}
                %>

            </tbody>
        </table>
      
    </body>
</html>
