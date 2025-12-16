<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@page isELIgnored="false" %>
<%@page import="java.util.Date" %>
<%@page import="java.text.SimpleDateFormat" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">

        <c:if test="${empty userobj}">
            <c:redirect url="/login.jsp"></c:redirect>
        </c:if>

        <style>

            /* Add styles specifically for printing */
            @media print {
                body {
                    font-family: Arial, sans-serif;
                    color: black;
                    margin: 0;
                    padding: 0;
                }
                h1, h2, h3 {
                    text-align: center;
                }
                .invoice-table {
                    width: 100%;
                    border-collapse: collapse;
                    margin-top: 20px;
                }
                .invoice-table th, .invoice-table td {
                    border: 1px solid #000;
                    padding: 8px;
                    text-align: left;
                }
                .invoice-table th {
                    background-color: #f2f2f2;
                }
                .no-print {
                    display: none;
                }
            }

            hr {
                border: none;
                height: 2px;
                background-color: black;
            }
            tr{
                text-align: center;
            }
            td{
                text-align: center;
                font-size: 16px;
            }

        </style>
        <script type="text/javascript">
            function printPage() {
                window.print(); // This will open the print dialog
            }
        </script>
    </head>
    <body>
        <h1>Invoice</h1>
        <h3>Vegetable Store</h3>
        <h5 style="text-align: center;"> Contact : 9356831302</h5>
        <hr>

        <!-- Display current date -->
        <h4 style="text-align: right;">
            <%= new SimpleDateFormat("dd MMMM yyyy").format(new Date())%>
        </h4>

        <c:if test="${not empty orderList}">
            <h3 style="text-align: left;">Name : ${orderList[0].uname}</h3> 
            <h3 style="text-align: left">Ph : ${orderList[0].phone}</h3> 
            <h3 style="text-align: left">Address: ${orderList[0].fulladdr}</h3> 

            <!-- Create table format for the order details -->
            <table class="invoice-table">
                <thead>
                    <tr>
                        <th>Product Name</th>
                        <th>Order ID</th>
                        <th>Quantity</th>
                        <th>Price</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="order" items="${orderList}">
                        <tr>
                            <td>${order.pname}</td>
                            <td>${order.order_id}</td>
                            <td>${order.quantity}</td>
                            <td>${order.price}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </c:if>
        <br><br> <b>Payment Type : Cash On Delivery</b><h3 style="text-align: right;">Total : ₹ 
            <input type="number" style="font-weight: bold; font-size: 18px; border: none;"></h3><br><br>

        <hr>

        <h3 style="text-align: center;">Thank You .. Visit Again..!!!</h3>
        <c:if test="${empty orderList}">
            <h2>No orders found for this email.</h2>
        </c:if>

        <!-- Print Button -->
        <button class="no-print"><a href="home.jsp">Home</a></button>
        <button class="no-print" onclick="printPage()">Print Invoice</button>
    </body>
</html>
