<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.kitta.Models.Restaurant" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Kitchen House | Order Food Online</title>

<style>

/* =========================
   DARK + GOLD THEME
========================= */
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

/* =========================
   NAVBAR
========================= */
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
    font-family:'Georgia', serif;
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
    letter-spacing:0.3px;
    transition:color 0.25s ease;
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

/* =========================
   LOCATION + SEARCH BAR
========================= */
.location-bar{
    background:var(--bg-charcoal);
    padding:16px 50px;
    border-bottom:1px solid var(--border-dark);
    display:flex;
    gap:20px;
    align-items:center;
    flex-wrap:wrap;
}

.location-box{
    display:flex;
    align-items:center;
    gap:8px;
    flex:1;
    min-width:280px;
}

.location-icon{
    font-size:18px;
    color:var(--gold);
}

.location-form{
    display:flex;
    gap:8px;
    flex:1;
    align-items:center;
}

.location-form input[type="text"]{
    flex:1;
    padding:10px 14px;
    border:1px solid var(--border-dark);
    border-radius:6px;
    font-size:14px;
    background:var(--bg-black);
    color:var(--text-light);
    font-family:inherit;
}

.location-form input[type="text"]::placeholder{
    color:var(--text-muted);
}

.location-form input[type="text"]:focus{
    outline:none;
    border-color:var(--gold);
}

.btn-small{
    padding:10px 16px;
    border:none;
    border-radius:6px;
    background:var(--gold);
    color:var(--bg-black);
    font-weight:700;
    font-size:13px;
    cursor:pointer;
    white-space:nowrap;
    transition:background 0.2s ease;
    letter-spacing:0.3px;
}

.btn-small:hover{
    background:var(--gold-bright);
}

.btn-gps{
    background:transparent;
    color:var(--gold);
    border:1.5px solid var(--gold);
}

.btn-gps:hover{
    background:rgba(212,168,67,0.1);
}

.search-form{
    display:flex;
    gap:8px;
    flex:1;
    min-width:280px;
}

.search-form input[type="text"]{
    flex:1;
    padding:10px 14px;
    border:1px solid var(--border-dark);
    border-radius:6px;
    font-size:14px;
    background:var(--bg-black);
    color:var(--text-light);
    font-family:inherit;
}

.search-form input[type="text"]::placeholder{
    color:var(--text-muted);
}

.search-form input[type="text"]:focus{
    outline:none;
    border-color:var(--gold);
}

/* =========================
   HERO SECTION
========================= */
.hero{
    text-align:center;
    padding:60px 20px 36px;
    background:linear-gradient(180deg, var(--bg-charcoal) 0%, var(--bg-black) 100%);
}

.hero h1{
    font-size:42px;
    color:var(--text-light);
    margin-bottom:12px;
    font-weight:700;
    font-family:'Georgia', serif;
}

.hero h1 em{
    color:var(--gold-bright);
    font-style:normal;
}

.hero p{
    font-size:16px;
    color:var(--text-muted);
    letter-spacing:0.3px;
}

.search-result-note{
    text-align:center;
    color:var(--text-muted);
    font-size:14px;
    margin:18px 0 6px;
}

.search-result-note a{
    color:var(--gold-bright);
    text-decoration:none;
    font-weight:600;
}

/* =========================
   RESTAURANT GRID
========================= */
.restaurant-container{
    padding:20px 50px 70px;
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(290px,1fr));
    gap:28px;
    max-width:1400px;
    margin:0 auto;
}

.restaurant-card{
    background:var(--card-bg);
    border-radius:10px;
    overflow:hidden;
    border:1px solid var(--border-dark);
    transition:transform 0.3s cubic-bezier(0.2, 0.8, 0.2, 1), 
                border-color 0.3s ease,
                box-shadow 0.3s ease;
    text-decoration:none;
    color:inherit;
    display:block;
    position:relative;
}

.restaurant-card::after{
    content:"";
    position:absolute;
    inset:0;
    border-radius:10px;
    border:1px solid transparent;
    box-shadow:0 0 0 0 rgba(212,168,67,0);
    transition:box-shadow 0.3s ease;
    pointer-events:none;
}

.restaurant-card:hover{
    transform:translateY(-8px) scale(1.015);
    border-color:var(--gold);
    box-shadow:0 18px 36px rgba(0,0,0,0.45);
}

.restaurant-card:hover::after{
    box-shadow:0 0 0 1px var(--gold), 0 0 24px rgba(212,168,67,0.35) inset;
}

.card-img-wrap{
    position:relative;
    overflow:hidden;
}

.card-img-wrap img{
    width:100%;
    height:190px;
    object-fit:cover;
    display:block;
    filter:saturate(0.92) brightness(0.95);
    transition:transform 0.4s ease, filter 0.4s ease;
}

.restaurant-card:hover .card-img-wrap img{
    transform:scale(1.08);
    filter:saturate(1.05) brightness(1.02);
}

.card-img-wrap::before{
    content:"";
    position:absolute;
    inset:0;
    background:linear-gradient(180deg, transparent 60%, rgba(0,0,0,0.55) 100%);
    z-index:1;
}

.rating-badge{
    position:absolute;
    bottom:10px;
    left:12px;
    background:var(--bg-black);
    border:1px solid var(--gold);
    color:var(--gold-bright);
    padding:4px 10px;
    border-radius:5px;
    font-size:13px;
    font-weight:700;
    z-index:2;
    transition:transform 0.3s ease;
}

.restaurant-card:hover .rating-badge{
    transform:scale(1.08);
}

.card-content{
    padding:18px 20px 20px;
    transition:background 0.3s ease;
}

.restaurant-card:hover .card-content{
    background:linear-gradient(180deg, rgba(212,168,67,0.05) 0%, transparent 40%);
}

.card-content h2{
    font-size:19px;
    font-weight:700;
    margin-bottom:7px;
    color:var(--text-light);
    font-family:'Georgia', serif;
    transition:color 0.3s ease;
}

.restaurant-card:hover .card-content h2{
    color:var(--gold-bright);
}

.card-content p{
    margin:3px 0;
    color:var(--text-muted);
    font-size:13.5px;
}

.card-meta{
    display:flex;
    justify-content:space-between;
    margin-top:10px;
    font-size:13px;
    color:var(--text-muted);
    border-top:1px solid var(--border-dark);
    padding-top:10px;
    transition:border-color 0.3s ease;
}

.restaurant-card:hover .card-meta{
    border-color:rgba(212,168,67,0.35);
}

.status-tag{
    display:inline-block;
    margin-top:10px;
    font-size:11px;
    font-weight:700;
    padding:4px 10px;
    border-radius:4px;
    letter-spacing:0.5px;
}

.status-open{
    background:rgba(111,174,106,0.15);
    color:var(--green-accent);
    border:1px solid rgba(111,174,106,0.4);
}

.status-closed{
    background:rgba(200,80,80,0.15);
    color:#d97a7a;
    border:1px solid rgba(200,80,80,0.4);
}

.empty-msg{
    grid-column:1/-1;
    text-align:center;
    font-size:1.2rem;
    color:var(--text-muted);
    margin-top:40px;
}

/* =========================
   RESPONSIVE
========================= */
@media(max-width:768px){

    .navbar, .location-bar{
        padding:14px 20px;
    }

    .restaurant-container{
        padding:10px 20px 50px;
        grid-template-columns:1fr;
    }

    .hero h1{
        font-size:30px;
    }

    .location-bar{
        flex-direction:column;
        align-items:stretch;
    }
}
/* =========================
   WELCOME SPLASH SCREEN
========================= */
.splash-screen{
    position:fixed;
    top:0;
    left:0;
    width:100%;
    height:100%;
    background:var(--bg-black);
    z-index:9999;
    display:flex;
    flex-direction:column;
    align-items:center;
    justify-content:center;
    transition:opacity 0.7s ease, visibility 0.7s ease, transform 0.7s ease;
}

.splash-screen.splash-hide{
    opacity:0;
    transform:translateY(-30px);
    visibility:hidden;
    pointer-events:none;
}

.splash-emblem{
    width:64px;
    height:64px;
    border:1.5px solid var(--gold);
    border-radius:50%;
    display:flex;
    align-items:center;
    justify-content:center;
    margin-bottom:28px;
    opacity:0;
    transform:scale(0.6);
    animation:splashEmblemIn 0.7s ease forwards;
    animation-delay:0.15s;
}

.splash-emblem span{
    color:var(--gold-bright);
    font-size:26px;
    font-family:'Georgia', serif;
    font-weight:700;
}

@keyframes splashEmblemIn{
    to{
        opacity:1;
        transform:scale(1);
    }
}

.splash-title{
    display:flex;
    overflow:hidden;
    margin-bottom:14px;
}

.splash-title .word{
    font-size:38px;
    font-family:'Georgia', serif;
    font-weight:700;
    letter-spacing:2px;
    color:var(--text-light);
    opacity:0;
    transform:translateY(100%);
    animation:splashWordIn 0.6s ease forwards;
    display:inline-block;
    margin:0 6px;
}

.splash-title .word.gold{
    color:var(--gold-bright);
}

.splash-title .word:nth-child(1){ animation-delay:0.45s; }
.splash-title .word:nth-child(2){ animation-delay:0.62s; }
.splash-title .word:nth-child(3){ animation-delay:0.79s; }

@keyframes splashWordIn{
    to{
        opacity:1;
        transform:translateY(0);
    }
}

.splash-tagline{
    font-size:14.5px;
    color:var(--text-muted);
    letter-spacing:1.5px;
    text-transform:uppercase;
    opacity:0;
    animation:splashFadeIn 0.6s ease forwards;
    animation-delay:1.05s;
}

@keyframes splashFadeIn{
    to{ opacity:1; }
}

.splash-loader{
    width:160px;
    height:2px;
    background:var(--border-dark);
    border-radius:2px;
    margin-top:34px;
    overflow:hidden;
    opacity:0;
    animation:splashFadeIn 0.4s ease forwards;
    animation-delay:1.2s;
}

.splash-loader-bar{
    height:100%;
    width:0%;
    background:var(--gold);
    border-radius:2px;
    animation:splashLoaderFill 1.1s ease forwards;
    animation-delay:1.25s;
}

@keyframes splashLoaderFill{
    to{ width:100%; }
}

body.splash-active{
    overflow:hidden;
}

</style>

</head>
<body class="splash-active">

<!-- Welcome Splash Screen -->
<div class="splash-screen" id="splashScreen">
    <div class="splash-emblem"><span>K</span></div>
    <div class="splash-title">
        <span class="word">Welcome</span>
        <span class="word">to</span>
        <span class="word gold">Kitchen House</span>
    </div>
    <div class="splash-tagline">Fine food, delivered after dark</div>
    <div class="splash-loader"><div class="splash-loader-bar"></div></div>
</div>

<script>
window.addEventListener("DOMContentLoaded", function(){
    var splash = document.getElementById("splashScreen");
    setTimeout(function(){
        splash.classList.add("splash-hide");
        document.body.classList.remove("splash-active");
    }, 2400);
});
</script>

<%
Object loggedInUserObj = session.getAttribute("loggedInUser");
boolean isLoggedIn = (loggedInUserObj != null);
String displayName = isLoggedIn ? (String) session.getAttribute("userName") : null;
%>

<!-- Navigation Bar -->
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

<!-- Location + Search Bar -->
<div class="location-bar">

    <div class="location-box">
        <span class="location-icon">&#9670;</span>
        <form class="location-form" action="setLocation" method="POST" id="addressForm">
            <input type="text" name="address"
                   placeholder="Enter your delivery address"
                   value="<%= session.getAttribute("deliveryAddress") != null ? session.getAttribute("deliveryAddress") : "" %>">
            <button type="submit" class="btn-small">Save</button>
            <button type="button" class="btn-small btn-gps" onclick="useCurrentLocation()">Use Current Location</button>
        </form>
    </div>

    <form class="search-form" action="home" method="GET">
        <input type="text" name="search" placeholder="Search for restaurants or cuisines..."
               value="<%= request.getAttribute("searchTerm") != null ? request.getAttribute("searchTerm") : "" %>">
        <button type="submit" class="btn-small">Search</button>
    </form>

</div>

<!-- Hidden fields + GPS handling -->
<form id="gpsForm" action="setLocation" method="POST" style="display:none;">
    <input type="hidden" name="lat" id="gpsLat">
    <input type="hidden" name="lng" id="gpsLng">
</form>

<script>
function useCurrentLocation(){
    if (!navigator.geolocation){
        alert("Geolocation is not supported by your browser. Please type your address instead.");
        return;
    }
    navigator.geolocation.getCurrentPosition(function(position){
        document.getElementById("gpsLat").value = position.coords.latitude;
        document.getElementById("gpsLng").value = position.coords.longitude;
        document.getElementById("gpsForm").submit();
    }, function(error){
        alert("Could not fetch your location. Please type your address instead.");
    });
}
</script>

<!-- Hero Section -->
<div class="hero">
    <h1>Fine food, delivered <em>after dark</em></h1>
    <p>Curated restaurants near you — order in a few clicks</p>
</div>

<%
String searchTerm = (String) request.getAttribute("searchTerm");
if (searchTerm != null && !searchTerm.isEmpty()) {
%>
<div class="search-result-note">
    Showing results for "<%= searchTerm %>" &nbsp;|&nbsp; <a href="home">Clear search</a>
</div>
<% } %>

<!-- Restaurant Cards -->
<div class="restaurant-container">

    <%
    List<Restaurant> allRestaurants = (List<Restaurant>)request.getAttribute("allRestaurants");

    if (allRestaurants != null && !allRestaurants.isEmpty())
    {
    for (Restaurant restaurant : allRestaurants)
    {
    %>
    <a href="menu?restaurantId=<%= restaurant.getRestaurantId() %>" class="restaurant-card">

        <div class="card-img-wrap">
            <img src="<%= restaurant.getImagePath() %>" alt="<%= restaurant.getRestaurantName() %>">
            <div class="rating-badge">&#9733; <%= restaurant.getRating() %></div>
        </div>

        <div class="card-content">
            <h2><%= restaurant.getRestaurantName() %></h2>
            <p><%= restaurant.getCuisineType() %></p>
            <p><%= restaurant.getAddress() %></p>

            <div class="card-meta">
                <span>&#9201; <%= restaurant.getDeliveryTime() %> mins</span>
                <span>&#9733; <%= restaurant.getRating() %></span>
            </div>

            <span class="status-tag <%= restaurant.getIsActive() ? "status-open" : "status-closed" %>">
                <%= restaurant.getIsActive() ? "OPEN NOW" : "CLOSED" %>
            </span>
        </div>

    </a>
    <%
    }
    } else {
    %>
    <div class="empty-msg">No restaurants found. Try a different search.</div>
    <% } %>

</div>

</body>
</html>
