<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.Map, com.kitta.Models.Order, com.kitta.Models.OrderItem" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Your Cart | Kitchen House</title>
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
    position:sticky;
    top:0;
    z-index:1000;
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

.nav-links{
    display:flex;
    gap:32px;
    align-items:center;
}

.nav-links a{
    text-decoration:none;
    color:var(--text-muted);
    font-size:15px;
    font-weight:600;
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
    max-width:800px;
    margin:50px auto;
    padding:0 20px;
}

.page-wrap h1{
    font-size:30px;
    font-weight:700;
    margin-bottom:28px;
    font-family:'Georgia', serif;
}

.cart-card{
    background:var(--card-bg);
    border-radius:10px;
    border:1px solid var(--border-dark);
    overflow:hidden;
    margin-bottom:26px;
}

.cart-item{
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:20px 24px;
    border-bottom:1px solid var(--border-dark);
    gap:14px;
    flex-wrap:wrap;
}

.cart-item:last-child{
    border-bottom:none;
}

.item-info h3{
    font-size:16px;
    font-weight:700;
    margin-bottom:5px;
    color:var(--text-light);
}

.item-info .qty-price{
    font-size:13.5px;
    color:var(--text-muted);
}

.item-actions{
    display:flex;
    align-items:center;
    gap:16px;
}

.item-total{
    font-weight:700;
    font-size:15px;
    min-width:70px;
    text-align:right;
    color:var(--gold-bright);
}

.remove-btn{
    background:rgba(200,80,80,0.12);
    color:#d97a7a;
    border:1px solid rgba(200,80,80,0.35);
    padding:8px 13px;
    border-radius:6px;
    font-size:12.5px;
    font-weight:700;
    cursor:pointer;
    text-decoration:none;
}

.remove-btn:hover{
    background:rgba(200,80,80,0.22);
}

.summary-card{
    background:var(--card-bg);
    border-radius:10px;
    border:1px solid var(--border-dark);
    padding:24px;
    margin-bottom:26px;
}

.summary-row{
    display:flex;
    justify-content:space-between;
    font-size:15px;
    color:var(--text-muted);
    margin-bottom:11px;
}

.summary-row.total{
    color:var(--text-light);
    font-weight:800;
    font-size:18px;
    border-top:1px solid var(--border-dark);
    padding-top:14px;
    margin-top:10px;
}

.summary-row.total span:last-child{
    color:var(--gold-bright);
}

.checkout-card{
    background:var(--card-bg);
    border-radius:10px;
    border:1px solid var(--border-dark);
    padding:24px;
}

.checkout-card h3{
    font-size:15px;
    margin-bottom:16px;
    color:var(--text-muted);
    font-weight:600;
    font-family:'Segoe UI', sans-serif;
}

.payment-options{
    display:flex;
    flex-direction:column;
    gap:10px;
    margin-bottom:22px;
}

.payment-options label{
    display:flex;
    align-items:center;
    gap:10px;
    padding:13px 15px;
    border:1.5px solid var(--border-dark);
    border-radius:8px;
    cursor:pointer;
    font-size:14px;
    font-weight:600;
    font-family:'Segoe UI', sans-serif;
    color:var(--text-light);
}

.payment-options label:has(input:checked){
    border-color:var(--gold);
}

.checkout-btn{
    width:100%;
    padding:15px;
    border:none;
    border-radius:8px;
    background:var(--gold);
    color:var(--bg-black);
    font-size:16px;
    font-weight:700;
    cursor:pointer;
    letter-spacing:0.3px;
}

.checkout-btn:hover{
    background:var(--gold-bright);
}

.empty-cart{
    text-align:center;
    background:var(--card-bg);
    border-radius:10px;
    border:1px solid var(--border-dark);
    padding:70px 30px;
}

.empty-cart p{
    color:var(--text-muted);
    margin-bottom:22px;
    font-size:16px;
}

.browse-btn{
    display:inline-block;
    background:var(--gold);
    color:var(--bg-black);
    text-decoration:none;
    padding:13px 28px;
    border-radius:8px;
    font-weight:700;
}

.browse-btn:hover{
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

<h1>Your Cart</h1>

<%
Order cart = (Order) request.getAttribute("cart");
boolean isEmpty = (cart == null || cart.getItems().isEmpty());
double grandTotal = 0.0;
Integer restaurantIdForOrder = null;

if (!isEmpty) {
    for (OrderItem item : cart.getItems().values()) {
        grandTotal += item.getItemTotal();
        restaurantIdForOrder = item.getRestaurantId();
    }
}
%>

<% if (isEmpty) { %>

    <div class="empty-cart">
        <p>Your cart is empty. Add some delicious food to get started!</p>
        <a href="home" class="browse-btn">Browse Restaurants</a>
    </div>

<% } else { %>

    <div class="cart-card">
        <%
        for (Map.Entry<Integer, OrderItem> entry : cart.getItems().entrySet()) {
            OrderItem item = entry.getValue();
        %>
        <div class="cart-item">
            <div class="item-info">
                <h3><%= item.getItemName() %></h3>
                <div class="qty-price">Qty: <%= item.getQuantity() %> &times; &#8377;<%= item.getPrice() %></div>
            </div>
            <div class="item-actions">
                <div class="item-total">&#8377;<%= item.getItemTotal() %></div>
                <a class="remove-btn" href="cart?action=remove&menuId=<%= item.getMenuId() %>">Remove</a>
            </div>
        </div>
        <% } %>
    </div>

    <div class="summary-card">
        <div class="summary-row">
            <span>Item Total</span>
            <span>&#8377;<%= grandTotal %></span>
        </div>
        <div class="summary-row">
            <span>Delivery Fee</span>
            <span>&#8377;0 (Free)</span>
        </div>
        <div class="summary-row total">
            <span>To Pay</span>
            <span>&#8377;<%= grandTotal %></span>
        </div>
    </div>

    <div class="checkout-card">
        <h3>Delivering to: <%= session.getAttribute("deliveryAddress") != null ? session.getAttribute("deliveryAddress") : "No address set — please set one from the Home page" %></h3>

        <form action="placeOrder" method="POST">
            <input type="hidden" name="restaurantId" value="<%= restaurantIdForOrder != null ? restaurantIdForOrder : 0 %>">

            <div class="payment-options">
                <label><input type="radio" name="paymentMode" value="CASH_ON_DELIVERY" checked> Cash on Delivery</label>
                <label><input type="radio" name="paymentMode" value="UPI"> UPI</label>
                <label><input type="radio" name="paymentMode" value="CARD"> Credit / Debit Card</label>
            </div>

            <button type="submit" class="checkout-btn">Place Order &nbsp;&bull;&nbsp; &#8377;<%= grandTotal %></button>
        </form>
    </div>

<% } %>

</div>

</body>
</html>
