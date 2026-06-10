<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Payment Completed</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="container">
        <h1>Payment Completed</h1>
        <p>Your payment has been recorded successfully.</p>
        <p>Table <%= request.getParameter("tableId") %> is now closed and available for the next customer.</p>

        <a class="btn" href="${pageContext.request.contextPath}/table?tableId=<%= request.getParameter("tableId") %>">Back to Menu</a>
    </div>
</body>
</html>