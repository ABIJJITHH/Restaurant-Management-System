<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Menu Item</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="container">
    <h1>Add Menu Item</h1>

    <form action="${pageContext.request.contextPath}/addMenuItem"
          method="post"
          enctype="multipart/form-data">

        <input type="text" name="category" placeholder="Category" required><br><br>
        <input type="text" name="name" placeholder="Item Name" required><br><br>
        <input type="text" name="description" placeholder="Description" required><br><br>
        <input type="number" step="0.01" name="price" placeholder="Price" required><br><br>
        <input type="text" name="foodType" placeholder="Food Type (Veg/Non-Veg)" required><br><br>

        <label><b>Upload Image:</b></label><br>
        <input type="file" name="imageFile" accept="image/*" required><br><br>

        <button type="submit" class="btn">Add Item</button>
    </form>

    <br>
    <a href="${pageContext.request.contextPath}/adminMenu" class="btn">Back</a>
</div>
</body>
</html>