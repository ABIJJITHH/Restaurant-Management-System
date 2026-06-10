<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Request Bill</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="container">
        <h1>Request Bill</h1>
        <p>Click below to request your bill.</p>

        <p>Order ID: <%= request.getParameter("orderId") %></p>
        <p>Table ID: <%= request.getParameter("tableId") %></p>

        <form action="${pageContext.request.contextPath}/requestBill" method="post">
            <input type="hidden" name="orderId" value="<%= request.getParameter("orderId") %>">
            <input type="hidden" name="tableId" value="<%= request.getParameter("tableId") %>">
            <button type="submit" class="btn">Confirm Bill Request</button>
        </form>

        <br>
        <a class="btn" href="${pageContext.request.contextPath}/table?tableId=<%= request.getParameter("tableId") %>">Back to Menu</a>
    </div>
</body>
</html>