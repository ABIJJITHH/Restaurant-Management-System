<%@ page import="com.restaurant.model.User" %>
<%
    User user = (User) session.getAttribute("adminUser");
    if (user == null) {
        response.sendRedirect("../login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>The Meeting Grounds - Dashboard</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="dashboard-page">
        <div class="container dashboard-container">
            <div class="dashboard-hero">
                <div>
                    <p class="dashboard-label">Cafe Admin Panel</p>
                    <h1>The Meeting Grounds</h1>
                    <p class="dashboard-subtext">
                        Welcome, <strong><%= user.getName() %></strong>. Manage tables, orders, kitchen updates, and QR codes from one place.
                    </p>
                </div>
                <div>
                    <a href="${pageContext.request.contextPath}/logout" class="btn">Logout</a>
                </div>
            </div>

            <div class="stats-grid">
                <div class="stat-card">
                    <p class="stat-label">Total Tables</p>
                    <h2><%= request.getAttribute("totalTables") %></h2>
                </div>

                <div class="stat-card">
                    <p class="stat-label">Available Tables</p>
                    <h2><%= request.getAttribute("availableTables") %></h2>
                </div>

                <div class="stat-card">
                    <p class="stat-label">Occupied Tables</p>
                    <h2><%= request.getAttribute("occupiedTables") %></h2>
                </div>

                <div class="stat-card">
                    <p class="stat-label">Total Orders</p>
                    <h2><%= request.getAttribute("totalOrders") %></h2>
                </div>

                <div class="stat-card">
                    <p class="stat-label">Pending Bill Requests</p>
                    <h2><%= request.getAttribute("pendingBills") %></h2>
                </div>
            </div>

            <div class="admin-actions-section">
                <h2>Quick Actions</h2>
                <div class="admin-actions-grid">
                    <a href="${pageContext.request.contextPath}/tables" class="action-card">
                        <h3>Tables</h3>
                        <p>View table availability and seating information.</p>
                    </a>

                    <a href="${pageContext.request.contextPath}/adminOrders" class="action-card">
                        <h3>Orders</h3>
                        <p>Check placed orders, bill requests, and payment details.</p>
                    </a>

                    <a href="${pageContext.request.contextPath}/kitchen" class="action-card">
                        <h3>Kitchen Display</h3>
                        <p>Track active orders and update preparation status.</p>
                    </a>

                    <a href="${pageContext.request.contextPath}/qrPage" class="action-card">
                        <h3>QR Codes</h3>
                        <p>Generate and manage QR codes for all cafe tables.</p>
                    </a>
                    
                    <a href="${pageContext.request.contextPath}/adminMenu" class="action-card">
    					<h3>Menu</h3>
    					<p>Manage cafe menu items, prices, and images.</p>
					</a>
                </div>
            </div>
        </div>
    </div>
</body>
</html>