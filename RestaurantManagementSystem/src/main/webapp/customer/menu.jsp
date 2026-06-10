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
<title>Menu</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
<script src="${pageContext.request.contextPath}/js/cart.js"></script>
</head>
<body>
    <div class="container">
        <h1>Our Menu</h1>
        <h3>Table <%= tableId %></h3>

        <div class="filter-bar">
            <button class="filter-btn" onclick="filterMenu('all')">All</button>
            <button class="filter-btn" onclick="filterMenu('Starters')">Starters</button>
            <button class="filter-btn" onclick="filterMenu('Main Course')">Main Course</button>
            <button class="filter-btn" onclick="filterMenu('Biryani & Rice')">Biryani & Rice</button>
            <button class="filter-btn" onclick="filterMenu('Desserts')">Desserts</button>
            <button class="filter-btn" onclick="filterMenu('Beverages')">Beverages</button>
        </div>

        <div style="margin: 20px 0; text-align: center;">
            <input type="text" id="searchBox" placeholder="Search menu item..." onkeyup="searchMenu()">
        </div>

        <div class="menu-grid">
            <%
                if (menuList != null) {
                    for (MenuItem item : menuList) {
                        String imageName = item.getImage();
                        if (imageName == null || imageName.trim().isEmpty()) {
                            imageName = "default_food.jpg";
                        }
            %>
                <div class="menu-card" data-category="<%= item.getCategory() %>" data-name="<%= item.getName().toLowerCase() %>">

                    <img src="${pageContext.request.contextPath}/images/menu/<%= imageName %>"
                         alt="<%= item.getName() %>"
                         class="menu-item-image">

                    <h3><%= item.getName() %></h3>
                    <p><%= item.getDescription() %></p>
                    <p>Price: &#8377;<%= item.getPrice() %></p>

                    <button class="btn"
    					onclick="addToCart(
        					<%= item.getId() %>,
        					'<%= item.getName().replace("'", "\\'")
					%>',
        					<%= item.getPrice() %>,
        					'<%= imageName.trim() %>'
    					)">
    					Add to Cart
					</button>
                </div>
            <%
                    }
                }
            %>
        </div>

        <br>
        <a href="${pageContext.request.contextPath}/customer/cart.jsp?tableId=<%= tableId %>" class="btn">Go to Cart</a>
    </div>

    <script>
        function filterMenu(category) {
            const cards = document.querySelectorAll(".menu-card");

            cards.forEach(card => {
                const itemCategory = card.getAttribute("data-category");

                if (category === "all" || itemCategory === category) {
                    card.style.display = "block";
                } else {
                    card.style.display = "none";
                }
            });
        }

        function searchMenu() {
            const searchValue = document.getElementById("searchBox").value.toLowerCase();
            const cards = document.querySelectorAll(".menu-card");

            cards.forEach(card => {
                const itemName = card.getAttribute("data-name");

                if (itemName.includes(searchValue)) {
                    card.style.display = "block";
                } else {
                    card.style.display = "none";
                }
            });
        }
    </script>
</body>
</html>