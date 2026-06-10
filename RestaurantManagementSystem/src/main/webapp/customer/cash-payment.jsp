<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Cash Payment</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="container">
        <h1>Cash Payment</h1>
        <p>Please pay cash at the counter.</p>

        <form action="${pageContext.request.contextPath}/completePayment" method="post">
            <input type="hidden" name="orderId" value="<%= request.getParameter("orderId") %>">
            <input type="hidden" name="paymentMethod" value="Cash">
            <button type="submit" class="btn">Mark Cash as Paid</button>
        </form>
    </div>
</body>
</html>