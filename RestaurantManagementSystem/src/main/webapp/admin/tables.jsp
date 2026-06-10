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
<title>Restaurant Tables</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="container">
        <h1>Restaurant Tables</h1>
        <p style="text-align:center;">Manage all tables and view current availability.</p>

        <div class="table-grid">
            <%
                if (tables != null) {
                    for (RestaurantTable table : tables) {
                        String statusClass = "status-available";
                        if ("Occupied".equalsIgnoreCase(table.getStatus())) {
                            statusClass = "status-occupied";
                        }
            %>
                <div class="table-card">
                    <div class="table-card-header">
                        <h3>Table <%= table.getTableNumber() %></h3>
                        <span class="<%= statusClass %>"><%= table.getStatus() %></span>
                    </div>

                    <div class="table-card-body">
                        <p><strong>Seats:</strong> <%= table.getSeats() %></p>
                    </div>
                </div>
            <%
                    }
                }
            %>
        </div>

        <div style="margin-top: 30px; text-align:center;">
            <a href="${pageContext.request.contextPath}/dashboard" class="btn">Back to Dashboard</a>
        </div>
    </div>
</body>
</html>