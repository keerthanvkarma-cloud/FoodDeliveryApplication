<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.Collection, com.kitta.Models.OrderItem" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Order Confirmed | Kitchen House</title>
<style>

:root{
    --bg-black:#15130f;
    --bg-charcoal:#1d1a15;
    --card-bg:#242019;
    --gold:#d4a843;
    --gold-bright:#e8c468;
    --text-light:#f1ede2;
    --text-muted:#9c9686;
    --border-dark:#332d22;
    --green-accent:#6fae6a;
}

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Georgia', 'Segoe UI', serif;
}

body{
    background:var(--bg-black);
    min-height:100vh;
    color:var(--text-light);
}

.navbar{
    background:var(--bg-charcoal);
    padding:18px 50px;
    display:flex;
    justify-content:space-between;
    align-items:center;
    border-bottom:1px solid var(--border-dark);
}

.logo{
    color:var(--gold-bright);
    font-size:26px;
    font-weight:700;
    letter-spacing:1.5px;
}

.logo span{
    color:var(--text-light);
    font-weight:400;
}

.nav-links a{
    text-decoration:none;
    color:var(--text-muted);
    font-size:15px;
    font-weight:600;
    margin-left:30px;
}

.nav-links a:hover{
    color:var(--gold-bright);
}

.welcome-text{
    color:var(--gold-bright);
    font-size:14.5px;
    font-weight:600;
    font-family:'Georgia', serif;
}

.logout-link{
    background:rgba(212,168,67,0.12);
    border:1px solid var(--gold);
    padding:7px 16px !important;
    border-radius:6px;
    color:var(--gold-bright) !important;
}

.logout-link:hover{
    background:var(--gold);
    color:var(--bg-black) !important;
}

.page-wrap{
    max-width:650px;
    margin:60px auto;
    padding:0 20px;
}

.confirm-card{
    background:var(--card-bg);
    border:1px solid var(--border-dark);
    border-radius:12px;
    padding:46px 40px;
    text-align:center;
}

.check-circle{
    width:72px;
    height:72px;
    border-radius:50%;
    background:rgba(111,174,106,0.15);
    border:2px solid var(--green-accent);
    color:var(--green-accent);
    font-size:34px;
    display:flex;
    align-items:center;
    justify-content:center;
    margin:0 auto 22px;
}

.confirm-card h1{
    font-size:27px;
    margin-bottom:10px;
    font-family:'Georgia', serif;
}

.confirm-card .sub{
    color:var(--text-muted);
    margin-bottom:30px;
    font-size:15px;
}

.order-id-tag{
    display:inline-block;
    background:rgba(212,168,67,0.12);
    border:1px solid var(--gold);
    color:var(--gold-bright);
    font-weight:700;
    padding:9px 20px;
    border-radius:30px;
    margin-bottom:28px;
    font-size:14px;
}

.order-items{
    text-align:left;
    border-top:1px solid var(--border-dark);
    border-bottom:1px solid var(--border-dark);
    padding:20px 0;
    margin-bottom:22px;
}

.order-item-row{
    display:flex;
    justify-content:space-between;
    font-size:14.5px;
    margin-bottom:11px;
    color:var(--text-light);
}

.order-item-row span.qty{
    color:var(--text-muted);
}

.total-row{
    display:flex;
    justify-content:space-between;
    font-weight:800;
    font-size:18px;
    margin-bottom:32px;
}

.total-row span:last-child{
    color:var(--gold-bright);
}

.payment-tag{
    color:var(--text-muted);
    font-size:13.5px;
    margin-bottom:32px;
}

.home-btn{
    display:inline-block;
    background:var(--gold);
    color:var(--bg-black);
    text-decoration:none;
    padding:14px 32px;
    border-radius:8px;
    font-weight:700;
    font-family:'Segoe UI', sans-serif;
}

.home-btn:hover{
    background:var(--gold-bright);
}

</style>
</head>
<body>

<%
Object loggedInUserObj = session.getAttribute("loggedInUser");
boolean isLoggedIn = (loggedInUserObj != null);
String displayName = isLoggedIn ? (String) session.getAttribute("userName") : null;
%>

<div class="navbar">
    <div class="logo">KITCHEN<span> HOUSE</span></div>
    <div class="nav-links">
        <a href="home">Home</a>
        <a href="cart?action=view">Cart</a>
        <% if (isLoggedIn) { %>
            <span class="welcome-text">Hi, <%= displayName %></span>
            <a href="Logout" class="logout-link">Logout</a>
        <% } else { %>
            <a href="login.html">Login</a>
            <a href="Signup.html">Signup</a>
        <% } %>
    </div>
</div>

<div class="page-wrap">
<div class="confirm-card">

    <div class="check-circle">&#10003;</div>

    <h1>Order Placed Successfully!</h1>
    <p class="sub">Your delicious food is being prepared and will be delivered soon.</p>

    <div class="order-id-tag">Order #<%= request.getAttribute("orderId") %></div>

    <%
    Collection<OrderItem> cartItems = (Collection<OrderItem>) request.getAttribute("cartItems");
    Double totalAmount = (Double) request.getAttribute("totalAmount");
    String paymentMode = (String) request.getAttribute("paymentMode");
    %>

    <div class="order-items">
        <% if (cartItems != null) {
            for (OrderItem item : cartItems) { %>
        <div class="order-item-row">
            <span><%= item.getItemName() %> <span class="qty">&times; <%= item.getQuantity() %></span></span>
            <span>&#8377;<%= item.getItemTotal() %></span>
        </div>
        <% } } %>
    </div>

    <div class="total-row">
        <span>Total Paid</span>
        <span>&#8377;<%= totalAmount != null ? totalAmount : 0 %></span>
    </div>

    <div class="payment-tag">Payment Mode: <%= paymentMode != null ? paymentMode.replace("_", " ") : "N/A" %></div>

    <a href="home" class="home-btn">Order More Food</a>

</div>
</div>

</body>
</html>
