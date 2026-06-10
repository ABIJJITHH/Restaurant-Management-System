<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>UPI Payment</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="container">
        <h1>UPI Payment</h1>
        <p>Scan and pay using UPI.</p>

        <div style="margin: 20px 0;">
            <img src="${pageContext.request.contextPath}/images/upi-qr.png" alt="UPI QR" width="220">
        </div>

        <form action="${pageContext.request.contextPath}/completePayment" method="post">
            <input type="hidden" name="orderId" value="<%= request.getParameter("orderId") %>">
            <input type="hidden" name="paymentMethod" value="UPI">
            <button type="submit" class="btn">Mark UPI as Paid</button>
        </form>
    </div>
</body>
</html>