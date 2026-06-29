<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Forgot Password | Kitchen House</title>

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
    font-family:'Segoe UI', Arial, sans-serif;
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
    font-size:24px;
    font-weight:700;
    letter-spacing:1.5px;
    font-family:'Georgia', serif;
}

.logo span{
    color:var(--text-light);
    font-weight:400;
}

.nav-links a{
    text-decoration:none;
    color:var(--text-muted);
    margin-left:22px;
    font-size:15px;
    font-weight:600;
}

.nav-links a:hover{
    color:var(--gold-bright);
}

.container{
    display:flex;
    justify-content:center;
    align-items:center;
    min-height:85vh;
    padding:20px;
}

.card{
    width:420px;
    background:var(--card-bg);
    border:1px solid var(--border-dark);
    padding:40px;
    border-radius:12px;
}

.card h1{
    text-align:center;
    color:var(--text-light);
    margin-bottom:8px;
    font-size:24px;
    font-weight:700;
    font-family:'Georgia', serif;
}

.card .tagline{
    text-align:center;
    color:var(--text-muted);
    font-size:14px;
    margin-bottom:26px;
}

.error-msg{
    background:rgba(200,80,80,0.12);
    border:1px solid rgba(200,80,80,0.4);
    color:#d97a7a;
    padding:11px 14px;
    border-radius:8px;
    font-size:13.5px;
    margin-bottom:18px;
    text-align:center;
    font-weight:600;
}

.info-msg{
    background:rgba(212,168,67,0.1);
    border:1px solid rgba(212,168,67,0.4);
    color:var(--gold-bright);
    padding:12px 14px;
    border-radius:8px;
    font-size:13px;
    margin-bottom:18px;
    text-align:left;
    line-height:1.5;
}

.demo-otp-box{
    background:var(--bg-black);
    border:1.5px dashed var(--gold);
    border-radius:8px;
    padding:16px;
    text-align:center;
    margin-bottom:20px;
}

.demo-otp-box .label{
    font-size:11.5px;
    color:var(--text-muted);
    text-transform:uppercase;
    letter-spacing:1px;
    margin-bottom:8px;
}

.demo-otp-box .otp-value{
    font-size:30px;
    font-weight:800;
    color:var(--gold-bright);
    letter-spacing:6px;
    font-family:'Segoe UI', monospace;
}

.form-group{
    margin-bottom:18px;
}

.form-group label{
    display:block;
    margin-bottom:8px;
    color:var(--text-light);
    font-weight:600;
    font-size:14px;
}

.form-group input{
    width:100%;
    padding:12px 14px;
    border:1px solid var(--border-dark);
    border-radius:8px;
    font-size:15px;
    background:var(--bg-black);
    color:var(--text-light);
}

.form-group input::placeholder{
    color:var(--text-muted);
}

.form-group input:focus{
    outline:none;
    border-color:var(--gold);
}

.submit-btn{
    width:100%;
    padding:13px;
    background:var(--gold);
    color:var(--bg-black);
    border:none;
    border-radius:8px;
    font-size:16px;
    font-weight:700;
    cursor:pointer;
    transition:0.2s ease;
    letter-spacing:0.3px;
}

.submit-btn:hover{
    background:var(--gold-bright);
}

.back-link{
    text-align:center;
    margin-top:18px;
}

.back-link a{
    text-decoration:none;
    color:var(--gold-bright);
    font-weight:600;
    font-size:14px;
}

.back-link a:hover{
    text-decoration:underline;
}

.step-indicator{
    display:flex;
    justify-content:center;
    gap:8px;
    margin-bottom:24px;
}

.step-dot{
    width:8px;
    height:8px;
    border-radius:50%;
    background:var(--border-dark);
}

.step-dot.active{
    background:var(--gold);
}

</style>
</head>
<body>

<div class="navbar">
    <div class="logo">KITCHEN<span> HOUSE</span></div>
    <div class="nav-links">
        <a href="home">Home</a>
        <a href="login.html">Login</a>
    </div>
</div>

<%
String step = (String) request.getAttribute("step");
if (step == null) {
    step = "request"; // default first-load state
}
String errorMessage = (String) request.getAttribute("errorMessage");
String infoMessage = (String) request.getAttribute("infoMessage");
String demoOtp = (String) request.getAttribute("demoOtp");
String phone = (String) request.getAttribute("phone");
%>

<div class="container">
    <div class="card">

        <div class="step-indicator">
            <div class="step-dot <%= step.equals("request") ? "active" : "" %>"></div>
            <div class="step-dot <%= step.equals("verify") ? "active" : "" %>"></div>
            <div class="step-dot <%= step.equals("reset") ? "active" : "" %>"></div>
        </div>

        <% if (errorMessage != null) { %>
            <div class="error-msg"><%= errorMessage %></div>
        <% } %>

        <% if ("request".equals(step)) { %>

            <h1>Forgot Password?</h1>
            <p class="tagline">Enter your registered phone number to receive an OTP</p>

            <form action="forgotPassword" method="POST">
                <input type="hidden" name="step" value="sendOtp">

                <div class="form-group">
                    <label>Phone Number</label>
                    <input type="text" name="phone" placeholder="Enter your 10-digit phone number"
                           pattern="\d{10}" maxlength="10" required>
                </div>

                <button type="submit" class="submit-btn">Send OTP</button>
            </form>

        <% } else if ("verify".equals(step)) { %>

            <h1>Enter OTP</h1>
            <p class="tagline">We've sent a 6-digit code to <%= phone %></p>

            <% if (infoMessage != null) { %>
                <div class="info-msg"><%= infoMessage %></div>
            <% } %>

            <% if (demoOtp != null) { %>
            <div class="demo-otp-box">
                <div class="label">Demo Mode — Your OTP</div>
                <div class="otp-value"><%= demoOtp %></div>
            </div>
            <% } %>

            <form action="forgotPassword" method="POST">
                <input type="hidden" name="step" value="verifyOtp">

                <div class="form-group">
                    <label>Enter OTP</label>
                    <input type="text" name="otp" placeholder="6-digit code" maxlength="6" required>
                </div>

                <button type="submit" class="submit-btn">Verify OTP</button>
            </form>

        <% } else if ("reset".equals(step)) { %>

            <h1>Set New Password</h1>
            <p class="tagline">OTP verified! Choose a new password for your account</p>

            <form action="forgotPassword" method="POST">
                <input type="hidden" name="step" value="resetPassword">

                <div class="form-group">
                    <label>New Password</label>
                    <input type="password" name="newPassword" placeholder="Enter new password" required>
                </div>

                <div class="form-group">
                    <label>Confirm Password</label>
                    <input type="password" name="confirmPassword" placeholder="Confirm new password" required>
                </div>

                <button type="submit" class="submit-btn">Reset Password</button>
            </form>

        <% } %>

        <div class="back-link">
            <a href="login.html">&larr; Back to Login</a>
        </div>

    </div>
</div>

</body>
</html>
