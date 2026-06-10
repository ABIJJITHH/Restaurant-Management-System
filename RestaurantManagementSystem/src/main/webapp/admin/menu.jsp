<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.restaurant.model.MenuItem" %>

<%
    List<MenuItem> menuList = (List<MenuItem>) request.getAttribute("menuList");
    String tableId = request.getParameter("tableId");

    if (tableId != null) {
        tableId = tableId.replaceAll("[^0-9]", "");
    }

    if (tableId == null || tableId.isEmpty()) {
        tableId = (String) request.getAttribute("tableId");
    }

    if (tableId == null || tableId.isEmpty()) {
        tableId = "1";
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>The Meeting Grounds - Menu Management</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="dashboard-page">
        <div class="container dashboard-container">
            <div class="dashboard-hero">
                <div>
                    <p class="dashboard-label">Menu Management</p>
                    <h1>The Meeting Grounds</h1>
                    <p class="dashboard-subtext">Add, view, edit, and delete menu items for the cafe.</p>
                </div>
                <div>
                    <a href="${pageContext.request.contextPath}/dashboard" class="btn">Back to Dashboard</a>
                </div>
            </div>

            <div style="margin-bottom: 25px;">
                <a href="${pageContext.request.contextPath}/admin/add-menu-item.jsp" class="btn">Add Menu Item</a>
            </div>

            <div class="menu-grid">
                <%
                    if (menuList != null && !menuList.isEmpty()) {
                        for (MenuItem item : menuList) {
                            String imageName = item.getImage();
                            if (imageName == null || imageName.trim().isEmpty()) {
                                imageName = "default_food.jpg";
                            }
                %>
                    <div class="menu-card">
                        <img src="${pageContext.request.contextPath}/images/menu/<%= imageName %>"
                             alt="<%= item.getName() %>"
                             class="menu-item-image">

                        <h3><%= item.getName() %></h3>
                        <p><%= item.getDescription() %></p>
                        <p>Price: &#8377;<%= item.getPrice() %></p>

                        <div style="display:flex; gap:10px; justify-content:center; flex-wrap:wrap; margin-top:15px;">
                            <a href="${pageContext.request.contextPath}/editMenuItem?id=<%= item.getId() %>" class="btn">
                                Edit
                            </a>

                            <a href="${pageContext.request.contextPath}/deleteMenuItem?id=<%= item.getId() %>" class="btn">
                                Delete
                            </a>
                        </div>
                    </div>
                <%
                        }
                    } else {
                %>
                    <p>No menu items available.</p>
                <%
                    }
                %>
            </div>
        </div>
    </div>
</body>
</html>