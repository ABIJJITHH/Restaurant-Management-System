<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>The Meeting Grounds</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="home-page">
        <header class="home-navbar">
            <div class="home-brand">
                <div class="home-brand-sub">Cafe Management System</div>
                <h1>The Meeting Grounds</h1>
            </div>

            <a href="${pageContext.request.contextPath}/login.jsp" class="btn">Admin Login</a>
        </header>

        <section class="hero-section">
            <div class="hero-left">
                <p class="hero-label">Welcome to</p>
                <h2>The Meeting Grounds</h2>
                <p class="hero-text">
                    Scan your table QR code to explore the menu, place your order,
                    request your bill, and enjoy a smooth cafe experience.
                </p>

                <div class="hero-actions">
                    <a href="#how-it-works" class="btn">How It Works</a>
                </div>
            </div>

            <div class="hero-right">
                <div class="hero-card">
                    <h3>Smart Table Ordering</h3>
                    <p>Digital dining made simple for customers, kitchen, and admin.</p>
                </div>
            </div>
        </section>

        <section id="how-it-works" class="steps-section">
            <h2>How It Works</h2>

            <div class="steps-grid">
                <div class="step-card">
                    <div class="step-number">1</div>
                    <h3>Scan QR</h3>
                    <p>Customer scans the unique QR code placed on the table.</p>
                </div>

                <div class="step-card">
                    <div class="step-number">2</div>
                    <h3>Browse Menu</h3>
                    <p>Food and beverage items are shown instantly for that table.</p>
                </div>

                <div class="step-card">
                    <div class="step-number">3</div>
                    <h3>Order & Pay</h3>
                    <p>Customer places order, requests bill, and selects payment method.</p>
                </div>
            </div>
        </section>

        <section class="features-section">
            <h2>Why This System</h2>

            <div class="features-grid">
                <div class="feature-card">
                    <h3>Table-Based Ordering</h3>
                    <p>Each table has its own QR and order flow.</p>
                </div>

                <div class="feature-card">
                    <h3>Faster Service</h3>
                    <p>Orders reach admin and kitchen without manual confusion.</p>
                </div>

                <div class="feature-card">
                    <h3>Clean Admin Control</h3>
                    <p>Manage tables, orders, QR codes, and kitchen status in one place.</p>
                </div>
            </div>
        </section>
    </div>
</body>
</html>