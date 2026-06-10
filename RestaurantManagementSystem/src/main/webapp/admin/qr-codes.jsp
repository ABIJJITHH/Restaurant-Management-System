<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.restaurant.model.RestaurantTable" %>

<%
    List<RestaurantTable> tables = (List<RestaurantTable>) request.getAttribute("tables");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>The Meeting Grounds - QR Codes</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="dashboard-page">
        <div class="container dashboard-container">
            <div class="dashboard-hero">
                <div>
                    <p class="dashboard-label">QR Management</p>
                    <h1>The Meeting Grounds</h1>
                    <p class="dashboard-subtext">
                        Generate and manage unique table QR codes for customer ordering.
                    </p>
                </div>
                <div>
                    <a href="${pageContext.request.contextPath}/dashboard" class="btn">Back to Dashboard</a>
                </div>
            </div>

            <div class="qr-top-actions">
    			<a class="btn" href="${pageContext.request.contextPath}/generateAllQR">Generate / Refresh All QR Codes</a>
    			<a class="btn" href="${pageContext.request.contextPath}/downloadAllQR">Download All QR Codes</a>
			</div>

            <div class="qr-grid">
                <%
                    if (tables != null && !tables.isEmpty()) {
                        for (RestaurantTable table : tables) {
                            String statusClass = "status-available";
                            if ("Occupied".equalsIgnoreCase(table.getStatus())) {
                                statusClass = "status-occupied";
                            }
                %>
                    <div class="qr-card">
                        <div class="qr-card-top">
                            <div>
                                <p class="order-label">Table</p>
                                <h3><%= table.getTableNumber() %></h3>
                            </div>
                            <span class="<%= statusClass %>"><%= table.getStatus() %></span>
                        </div>

                        <div class="qr-image-box">
                            <img src="${pageContext.request.contextPath}/qr/table_<%= table.getId() %>.png"
                                 alt="QR for Table <%= table.getTableNumber() %>"
                                 width="180" height="180">
                        </div>

                        <div class="qr-info">
                            <p><strong>Seats:</strong> <%= table.getSeats() %></p>
                            <p><strong>Route:</strong> /table?tableId=<%= table.getId() %></p>
                        </div>

                      
                    </div>
                <%
                        }
                    } else {
                %>
                    <p>No tables available.</p>
                <%
                    }
                %>
            </div>
        </div>
    </div>
</body>
</html>