<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.restaurant.model.OrderItem" %>

<%
    List<OrderItem> items = (List<OrderItem>) request.getAttribute("items");
    Integer orderId = (Integer) request.getAttribute("orderId");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Details</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="container">
        <h1>Order Details</h1>
        <h3>Order ID: <%= orderId %></h3>

        <table>
            <tr>
                <th>Item Name</th>
                <th>Price</th>
                <th>Quantity</th>
                <th>Subtotal</th>
            </tr>

            <%
                if (items != null) {
                    for (OrderItem item : items) {
            %>
            <tr>
                <td><%= item.getItemName() %></td>
                <td>&#8377;<%= item.getItemPrice() %></td>
                <td><%= item.getQuantity() %></td>
                <td>&#8377;<%= item.getItemPrice() * item.getQuantity() %></td>
            </tr>
            <%
                    }
                }
            %>
        </table>

        <br>
        <a href="${pageContext.request.contextPath}/adminOrders" class="btn">Back to Orders</a>
    </div>
</body>
</html>