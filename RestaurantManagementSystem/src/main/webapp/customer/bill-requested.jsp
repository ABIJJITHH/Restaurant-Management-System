<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Bill Requested</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="container">
        <h1>Bill Requested</h1>
        <p>Your server has been notified. Please wait while we prepare your bill.</p>
        <a class="btn" href="${pageContext.request.contextPath}/customer/payment-choice.jsp?orderId=<%= request.getParameter("orderId") %>&tableId=<%= request.getParameter("tableId") %>">Choose Payment Method</a>
    </div>
</body>
</html>