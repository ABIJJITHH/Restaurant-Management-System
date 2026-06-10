<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>The Meeting Grounds - Admin Login</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="login-page">
        <div class="login-card-modern">
            <div class="brand-block">
                <div class="brand-subtitle">Cafe Management System</div>
                <h1 class="brand-title">The Meeting Grounds</h1>
                <p class="brand-tagline">Admin Portal</p>
            </div>

            <div class="login-form-section">
                <h2>Admin Login</h2>

                <%
                    String error = (String) request.getAttribute("error");
                    if (error != null) {
                %>
                    <p class="error-text"><%= error %></p>
                <%
                    }
                %>

                <form action="login" method="post">
                    <input type="email" name="email" placeholder="Enter Email" required>
                    <input type="password" name="password" placeholder="Enter Password" required>
                    <button type="submit" class="btn login-btn">Login</button>
                </form>
            </div>
        </div>
    </div>
</body>
</html>