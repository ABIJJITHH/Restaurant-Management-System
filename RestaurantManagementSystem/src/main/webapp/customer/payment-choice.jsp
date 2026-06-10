<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Payment Choice</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="container">
        <h1>Choose Payment Method</h1>
        <p>Select how you want to pay.</p>

        <div style="margin: 30px 0;">
            <a class="btn" href="${pageContext.request.contextPath}/customer/cash-payment.jsp?orderId=<%= request.getParameter("orderId") %>">Cash</a>
            <a class="btn" href="${pageContext.request.contextPath}/customer/upi-payment.jsp?orderId=<%= request.getParameter("orderId") %>">UPI</a>
        </div>
    </div>
</body>
</html>