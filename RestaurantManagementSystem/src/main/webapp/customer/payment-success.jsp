<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Payment Choice Saved</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="container">
        <h1>Payment Method Saved</h1>
        <p>Your payment preference has been recorded.</p>
        <a class="btn" href="${pageContext.request.contextPath}/table?tableId=<%= request.getParameter("tableId") %>">Back to Menu</a>
    </div>
</body>
</html>