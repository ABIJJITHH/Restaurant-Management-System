<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.restaurant.model.Order" %>

<%
    List<Order> orders = (List<Order>) request.getAttribute("orders");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>The Meeting Grounds - Orders</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="dashboard-page">
        <div class="container dashboard-container">
            <div class="dashboard-hero">
                <div>
                    <p class="dashboard-label">Order Management</p>
                    <h1>The Meeting Grounds</h1>
                    <p class="dashboard-subtext">
                        View customer orders, bill requests, payment status, and order details.
                    </p>
                </div>
                <div>
                    <a href="${pageContext.request.contextPath}/dashboard" class="btn">Back to Dashboard</a>
                </div>
            </div>

            <div class="orders-grid">
                <%
                    if (orders != null && !orders.isEmpty()) {
                        for (Order order : orders) {
                            String statusClass = "status-" + order.getStatus().toLowerCase().replace(" ", "-");
                %>
                    <div class="order-card">
                        <div class="order-card-top">
                            <div>
                                <p class="order-label">Order ID</p>
                                <h3>#<%= order.getId() %></h3>
                            </div>
                            <div>
                                <span class="<%= statusClass %>"><%= order.getStatus() %></span>
                            </div>
                        </div>

                        <div class="order-info-grid">
                            <div class="order-info-item">
                                <span class="info-title">Table</span>
                                <span class="info-value"><%= order.getTableId() %></span>
                            </div>

                            <div class="order-info-item">
                                <span class="info-title">Total Amount</span>
                                <span class="info-value">&#8377;<%= order.getTotalAmount() %></span>
                            </div>

                            <div class="order-info-item">
                                <span class="info-title">Bill Requested</span>
                                <span class="info-value"><%= order.isBillRequested() ? "Yes" : "No" %></span>
                            </div>

                            <div class="order-info-item">
                                <span class="info-title">Payment Method</span>
                                <span class="info-value"><%= order.getPaymentMethod() %></span>
                            </div>

                            <div class="order-info-item">
                                <span class="info-title">Payment Status</span>
                                <span class="info-value"><%= order.getPaymentStatus() %></span>
                            </div>
                        </div>

                        <div class="order-card-actions">
                            <a href="${pageContext.request.contextPath}/orderDetails?orderId=<%= order.getId() %>" class="btn">
                                View Items
                            </a>
                        </div>
                    </div>
                <%
                        }
                    } else {
                %>
                    <p>No orders available.</p>
                <%
                    }
                %>
            </div>
        </div>
    </div>
</body>
</html>