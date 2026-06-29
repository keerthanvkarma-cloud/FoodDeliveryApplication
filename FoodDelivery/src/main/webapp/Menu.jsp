<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.kitta.Models.Menu, com.kitta.Models.Restaurant" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Menu | Kitchen House</title>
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

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family:'Georgia', 'Segoe UI', serif;
}

body {
    background: var(--bg-black);
    min-height:100vh;
    color: var(--text-light);
}

/* Navbar */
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

/* Restaurant header */
.restaurant-header{
    background:var(--bg-charcoal);
    padding:34px 50px;
    border-bottom:1px solid var(--border-dark);
}

.back-link{
    display:inline-block;
    margin-bottom:16px;
    color:var(--text-muted);
    text-decoration:none;
    font-size:14px;
    font-weight:600;
}

.back-link:hover{
    color:var(--gold-bright);
}

.restaurant-header h1{
    font-size:32px;
    font-weight:700;
    margin-bottom:10px;
    font-family:'Georgia', serif;
}

.restaurant-header .sub{
    color:var(--text-muted);
    font-size:14px;
    display:flex;
    gap:20px;
    flex-wrap:wrap;
}

.restaurant-header .sub span{
    display:flex;
    align-items:center;
    gap:5px;
}

/* Menu grid */
.menu-container {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
	gap: 24px;
	max-width: 1400px;
	margin: 34px auto;
	padding: 0 50px 60px;
}

.menu-card {
	background: var(--card-bg);
	border-radius: 10px;
	overflow: hidden;
	border:1px solid var(--border-dark);
	transition: transform 0.3s cubic-bezier(0.2, 0.8, 0.2, 1), border-color 0.3s ease, box-shadow 0.3s ease;
	position: relative;
}

.menu-card:hover {
	transform: translateY(-7px) scale(1.012);
	border-color: var(--gold);
	box-shadow: 0 16px 32px rgba(0,0,0,0.4);
}

.menu-card img {
	width: 100%;
	height: 190px;
	object-fit: cover;
	filter:saturate(0.92) brightness(0.95);
	transition: transform 0.4s ease, filter 0.4s ease;
}

.menu-card:hover img {
	transform: scale(1.07);
	filter:saturate(1.05) brightness(1.02);
}

.menu-content {
	padding: 20px;
}

.item-name {
	font-size: 1.25rem;
	font-weight: 700;
	color: var(--text-light);
	margin-bottom: 8px;
	font-family:'Georgia', serif;
}

.description {
	color: var(--text-muted);
	margin-bottom: 14px;
	line-height: 1.5;
	font-size: 0.9rem;
}

.price {
	font-size: 1.2rem;
	color: var(--gold-bright);
	font-weight: 700;
	margin-bottom: 14px;
}

.availability {
	display: inline-block;
	padding: 4px 12px;
	border-radius: 4px;
	font-size: 0.72rem;
	font-weight: 700;
	margin-bottom: 16px;
	letter-spacing:0.5px;
}

.available {
	background: rgba(111,174,106,0.15);
	color: var(--green-accent);
	border:1px solid rgba(111,174,106,0.4);
}

.unavailable {
	background: rgba(200,80,80,0.15);
	color: #d97a7a;
	border:1px solid rgba(200,80,80,0.4);
}

.add-row{
    display:flex;
    align-items:center;
    gap:10px;
}

.qty-select{
    padding:10px 8px;
    border-radius:6px;
    border:1px solid var(--border-dark);
    font-size:14px;
    font-weight:600;
    background:var(--bg-black);
    color:var(--text-light);
}

.order-btn{
    flex:1;
    background: var(--gold);
    color: var(--bg-black);
    border: none;
    padding: 12px 15px;
    border-radius: 6px;
    cursor: pointer;
    font-weight:700;
    font-size:14px;
    text-decoration: none;
    text-align:center;
    letter-spacing:0.3px;
}

.order-btn:hover{
    background: var(--gold-bright);
}

.order-btn.disabled{
    background:var(--border-dark);
    color:var(--text-muted);
    cursor:not-allowed;
    pointer-events:none;
}

.empty-msg {
    grid-column: 1/-1;
    text-align: center;
    font-size: 1.2rem;
    color: var(--text-muted);
    margin-top: 60px;
}

@media(max-width:768px){
    .navbar, .restaurant-header{
        padding:14px 20px;
    }
    .menu-container{
        padding:0 20px 50px;
    }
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

<%
Restaurant restaurant = (Restaurant) request.getAttribute("restaurant");
%>

<div class="restaurant-header">
    <a href="home" class="back-link">&larr; Back to restaurants</a>
    <h1><%= restaurant != null ? restaurant.getRestaurantName() : "Menu" %></h1>
    <% if (restaurant != null) { %>
    <div class="sub">
        <span>&#9733; <%= restaurant.getRating() %></span>
        <span>&#9201; <%= restaurant.getDeliveryTime() %> mins</span>
        <span><%= restaurant.getCuisineType() %></span>
        <span><%= restaurant.getAddress() %></span>
    </div>
    <% } %>
</div>

<div class="menu-container">

<%
List<Menu> menuByRestaurantId = (List<Menu>)request.getAttribute("menuByRestaurantId");

if (menuByRestaurantId != null && !menuByRestaurantId.isEmpty()) {
    for (Menu menu : menuByRestaurantId) {
%>
    <div class="menu-card">
    <img src="<%= menu.getImagePath() %>" alt="<%= menu.getItemName() %>">
    <div class="menu-content">
    <div class="item-name"><%= menu.getItemName() %></div>
    <p class="description"><%= menu.getDescription() %></p>
    <div class="price">&#8377;<%= menu.getPrice() %></div>
    <div class="availability <%= menu.getIsAvailable() ? "available" : "unavailable" %>">
        <%= menu.getIsAvailable() ? "Available" : "Not Available" %>
    </div>

    <% if (menu.getIsAvailable()) { %>
    <form class="add-row" action="cart" method="GET">
        <input type="hidden" name="action" value="add">
        <input type="hidden" name="menuId" value="<%= menu.getMenuId() %>">
        <input type="hidden" name="restaurantId" value="<%= menu.getRestaurantId() %>">
        <select name="quantity" class="qty-select">
            <option value="1">1</option>
            <option value="2">2</option>
            <option value="3">3</option>
            <option value="4">4</option>
            <option value="5">5</option>
        </select>
        <button type="submit" class="order-btn">Add to Cart</button>
    </form>
    <% } else { %>
        <span class="order-btn disabled">Unavailable</span>
    <% } %>

    </div>
    </div>

<%
    }
} else {
%>
    <div class="empty-msg">No menu items found for this restaurant.</div>
<% } %>

</div>

</body>

</html>
