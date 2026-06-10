<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String tableId = request.getParameter("tableId");
    if (tableId == null || tableId.trim().isEmpty()) {
        tableId = "1";
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Your Cart</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="container">
        <h1>Your Cart</h1>

        <div id="cartItems" class="cart-list"></div>

        <div class="cart-summary">
            <h3 id="totalAmount">Total: &#8377;0</h3>
        </div>

        <form action="${pageContext.request.contextPath}/placeOrder" method="post" onsubmit="return prepareOrderData()">
            <input type="hidden" name="tableId" value="<%= tableId %>">
            <input type="hidden" name="cartData" id="cartData">
            <button type="submit" class="btn">Place Order</button>
        </form>

        <div class="suggestions-section">
            <h2>Complete Your Meal</h2>
            <div id="suggestedItems" class="suggested-grid"></div>
        </div>
    </div>

    <script>
        let cart = JSON.parse(localStorage.getItem("cart")) || [];

        const suggestedMenu = [
            { id: 101, name: "Butter Naan", price: 49, type: "Veg", image: "butter_naan.jpg" },
            { id: 102, name: "Tandoori Roti", price: 29, type: "Veg", image: "tandoori_roti.jpg" },
            { id: 103, name: "Masala Chai", price: 49, type: "Veg", image: "masala_chai.jpg" },
            { id: 104, name: "Sweet Lassi", price: 79, type: "Veg", image: "sweet_lassi.jpg" },
            { id: 105, name: "Gulab Jamun", price: 99, type: "Veg", image: "gulab_jamun.jpg" },
            { id: 106, name: "Rasmalai", price: 119, type: "Veg", image: "rasmalai.jpg" },
            { id: 107, name: "Veg Biryani", price: 269, type: "Veg", image: "veg_biryani.jpg" },
            { id: 108, name: "Chicken Biryani", price: 329, type: "Non-Veg", image: "chicken_biryani.jpg" }
        ];

        function renderCart() {
            let cartDiv = document.getElementById("cartItems");
            let total = 0;

            if (cart.length === 0) {
                cartDiv.innerHTML = "<p>Your cart is empty</p>";
                document.getElementById("totalAmount").innerHTML = "Total: &#8377;0";
                renderSuggestions();
                return;
            }

            let html = "";

            cart.forEach(function(item, index) {
                const itemTotal = item.price * item.quantity;
                total += itemTotal;

                const imageName = item.image && item.image.trim() !== "" ? item.image : "default_food.jpg";

                html += '<div class="cart-card">';
                html += '  <div class="cart-image">';
                html += '      <img src="<%= request.getContextPath() %>/images/menu/' + imageName + '" alt="' + item.name + '" class="cart-item-image">';
                html += '  </div>';

                html += '  <div class="cart-middle">';
                html += '      <h3>' + item.name + '</h3>';
                html += '      <p>&#8377;' + item.price + ' each</p>';
                html += '      <p>Subtotal: &#8377;' + itemTotal + '</p>';
                html += '  </div>';

                html += '  <div class="cart-right">';
                html += '      <div class="qty-box">';
                html += '          <button type="button" onclick="decreaseQty(' + index + ')">-</button>';
                html += '          <span>' + item.quantity + '</span>';
                html += '          <button type="button" onclick="increaseQty(' + index + ')">+</button>';
                html += '      </div>';
                html += '  </div>';
                html += '</div>';
            });

            cartDiv.innerHTML = html;
            document.getElementById("totalAmount").innerHTML = "Total: &#8377;" + total;
            renderSuggestions();
        }

        function increaseQty(index) {
            cart[index].quantity += 1;
            saveCart();
        }

        function decreaseQty(index) {
            if (cart[index].quantity > 1) {
                cart[index].quantity -= 1;
            } else {
                cart.splice(index, 1);
            }
            saveCart();
        }

        function addSuggestedItem(id, name, price, image) {
            const existing = cart.find(function(item) {
                return item.id == id;
            });

            if (existing) {
                existing.quantity += 1;
            } else {
                cart.push({
                    id: id,
                    name: name,
                    price: price,
                    image: image,
                    quantity: 1
                });
            }

            saveCart();
        }

        function saveCart() {
            localStorage.setItem("cart", JSON.stringify(cart));
            renderCart();
        }

        function renderSuggestions() {
            const suggestionDiv = document.getElementById("suggestedItems");

            const cartIds = cart.map(function(item) {
                return String(item.id);
            });

            const filteredSuggestions = suggestedMenu.filter(function(item) {
                return !cartIds.includes(String(item.id));
            });

            if (filteredSuggestions.length === 0) {
                suggestionDiv.innerHTML = "<p>No more suggestions</p>";
                return;
            }

            let html = "";

            filteredSuggestions.forEach(function(item) {
                const imageName = item.image && item.image.trim() !== "" ? item.image.trim() : "default_food.jpg";

                html += '<div class="suggest-card">';
                html += '  <img src="<%= request.getContextPath() %>/images/menu/' + imageName + '" alt="' + item.name + '" class="menu-item-image">';
                html += '  <div class="suggest-type">' + item.type + '</div>';
                html += '  <h4>' + item.name + '</h4>';
                html += '  <p>&#8377;' + item.price + '</p>';
                html += '  <button type="button" class="btn" onclick="addSuggestedItem(' + item.id + ', \'' + item.name.replace(/'/g, "\\'") + '\', ' + item.price + ', \'' + imageName + '\')">Add</button>';
                html += '</div>';
            });

            suggestionDiv.innerHTML = html;
        }

        function prepareOrderData() {
            if (cart.length === 0) {
                alert("Your cart is empty.");
                return false;
            }

            document.getElementById("cartData").value = JSON.stringify(cart);
            return true;
        }

        renderCart();
    </script>
</body>
</html>