<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Success</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="container">
        <h1>Order Placed Successfully!</h1>
        <p>Your Order ID: <%= request.getParameter("orderId") %></p>
        <p>Table ID: <%= request.getParameter("tableId") %></p>

        <button class="btn" onclick="clearCartAndBack()">Back to Menu</button>
        <br><br>
        <a class="btn" href="${pageContext.request.contextPath}/customer/request-bill.jsp?tableId=<%= request.getParameter("tableId") %>&orderId=<%= request.getParameter("orderId") %>">Request Bill</a>
    </div>

    <script>
        function clearCartAndBack() {
            localStorage.removeItem("cart");
            window.location.href = "${pageContext.request.contextPath}/table?tableId=<%= request.getParameter("tableId") %>";
        }
    </script>
</body>
</html>