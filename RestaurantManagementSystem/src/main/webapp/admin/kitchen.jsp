<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.restaurant.model.Order" %>
<%@ page import="com.restaurant.model.MenuItem" %>

<%
    List<Order> orders = (List<Order>) request.getAttribute("orders");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>The Meeting Grounds - Kitchen Display</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="dashboard-page">
        <div class="container dashboard-container">
            <div class="dashboard-hero">
                <div>
                    <p class="dashboard-label">Kitchen Management</p>
                    <h1>The Meeting Grounds</h1>
                    <p class="dashboard-subtext">
                        Track active food preparation and update order progress in real time.
                    </p>
                </div>
                <div>
                    <a href="${pageContext.request.contextPath}/dashboard" class="btn">Back to Dashboard</a>
                </div>
            </div>

            <div class="kitchen-grid">
                <%
                    if (orders != null && !orders.isEmpty()) {
                        for (Order order : orders) {
                            String statusClass = "status-" + order.getStatus().toLowerCase().replace(" ", "-");
                %>
                    <div class="kitchen-card">
                        <div class="kitchen-card-top">
                            <div>
                                <p class="order-label">Order ID</p>
                                <h3>#<%= order.getId() %></h3>
                            </div>
                            <span class="<%= statusClass %>"><%= order.getStatus() %></span>
                        </div>

                        <div class="kitchen-info">
                            <p><strong>Table:</strong> <%= order.getTableId() %></p>
                            <p><strong>Total:</strong> &#8377;<%= order.getTotalAmount() %></p>
                            <p><strong>Bill Requested:</strong> <%= order.isBillRequested() ? "Yes" : "No" %></p>
                        </div>

                        <div class="kitchen-items">
                            <h4>Ordered Items:</h4>
                            <ul class="kitchen-item-list">
                                <%
                                    List<MenuItem> items = order.getItems();
                                    if (items != null && !items.isEmpty()) {
                                        for (MenuItem item : items) {
                                            String imageName = item.getImage();
                                            if (imageName == null || imageName.trim().isEmpty()) {
                                                imageName = "default_food.jpg";
                                            }
                                %>
                                    <li class="kitchen-item">
                                        <img src="${pageContext.request.contextPath}/images/menu/<%= imageName %>"
                                             class="kitchen-item-image"
                                             alt="<%= item.getName() %>">
                                        <span><%= item.getName() %> × <strong><%= item.getQuantity() %></strong></span>
                                    </li>
                                <%
                                        }
                                    } else {
                                %>
                                    <li class="kitchen-item">
                                        <span>No items found for this order.</span>
                                    </li>
                                <%
                                    }
                                %>
                            </ul>
                        </div>

                        <form action="${pageContext.request.contextPath}/updateOrderStatus" method="post" class="kitchen-actions">
                            <input type="hidden" name="orderId" value="<%= order.getId() %>">

                            <button type="submit" name="status" value="Pending" class="btn kitchen-btn">Pending</button>
                            <button type="submit" name="status" value="Preparing" class="btn kitchen-btn">Preparing</button>
                            <button type="submit" name="status" value="Ready" class="btn kitchen-btn">Ready</button>
                            <button type="submit" name="status" value="Served" class="btn kitchen-btn">Served</button>
                        </form>
                    </div>
                <%
                        }
                    } else {
                %>
                    <p>No active kitchen orders available.</p>
                <%
                    }
                %>
            </div>
        </div>
    </div>

    <script>
        setTimeout(function() {
            window.location.reload();
        }, 5000);
    </script>
</body>
</html>