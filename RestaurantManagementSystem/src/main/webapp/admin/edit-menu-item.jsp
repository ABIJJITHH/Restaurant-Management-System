<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.restaurant.model.MenuItem" %>

<%
    MenuItem item = (MenuItem) request.getAttribute("item");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Menu Item</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="container">
        <h1>Edit Menu Item</h1>

        <form action="${pageContext.request.contextPath}/updateMenuItem"
      		method="post"
      		enctype="multipart/form-data">

    	<input type="hidden" name="id" value="<%= item.getId() %>">
    	<input type="hidden" name="existingImage" value="<%= item.getImage() %>">

    	<input type="text" name="category" value="<%= item.getCategory() %>" required><br><br>
    	<input type="text" name="name" value="<%= item.getName() %>" required><br><br>
    	<input type="text" name="description" value="<%= item.getDescription() %>" required><br><br>
    	<input type="number" step="0.01" name="price" value="<%= item.getPrice() %>" required><br><br>
    	<input type="text" name="foodType" value="<%= item.getFoodType() %>" required><br><br>

    	<p><b>Current Image:</b></p>
    	<img src="${pageContext.request.contextPath}/images/menu/<%= item.getImage() %>"
         	width="120" style="border-radius:8px;"><br><br>

    	<label><b>Upload New Image:</b></label><br>
    	<input type="file" name="imageFile" accept="image/*"><br><br>

    	<button type="submit" class="btn">Update Item</button>
	</form>

        <br>
        <a href="${pageContext.request.contextPath}/adminMenu" class="btn">Back to Menu Management</a>
    </div>
</body>
</html>