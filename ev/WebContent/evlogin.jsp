<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1" %>
<%@ page import="ev.Dbconnection" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>EV Charging Station Finder - Login</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
:root {
    --primary: #1a7f4c;
    --primary-dark: #0d6e3d;
    --primary-light: #2ecc71;
    --secondary: #3498db;
    --accent: #f39c12;
    --light: #f8f9fa;
    --dark: #2c3e50;
    --gray: #95a5a6;
    --danger: #e74c3c;
    --shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
    --radius: 8px;
}

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background-color: #f5f7fa;
    color: var(--dark);
    line-height: 1.6;
    min-height: 100vh;
    display: flex;
    flex-direction: column;
}

/* Navbar Styles */
.navbar {
    width: 100%;
    background: linear-gradient(135deg, var(--primary), var(--primary-dark));
    overflow: hidden;
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 12px 5%;
    box-shadow: var(--shadow);
    position: fixed;
    top: 0;
    left: 0;
    z-index: 1000;
}

.logo {
    display: flex;
    align-items: center;
    color: white;
    font-weight: bold;
    font-size: 1.4rem;
}

.logo i {
    margin-right: 10px;
    font-size: 1.6rem;
}

.nav-links {
    display: flex;
}

.navbar a {
    color: white;
    text-decoration: none;
    padding: 8px 16px;
    font-weight: 500;
    transition: all 0.3s ease;
    border-radius: 4px;
    margin-left: 10px;
}

.navbar a:hover {
    background-color: rgba(255, 255, 255, 0.2);
    transform: translateY(-2px);
}

/* Main Container */
.main_container {
    flex: 1;
    display: flex;
    max-width: 1200px;
    margin: 80px auto 20px;
    width: 90%;
    border-radius: var(--radius);
    overflow: hidden;
    box-shadow: var(--shadow);
    background: white;
}

.left_side {
    flex: 1;
    background: white;
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 40px;
}

.right_side {
    flex: 1;
     background: linear-gradient(135deg, var(--primary), var(--primary-dark));
    color: white;
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
    padding: 40px;
    position: relative;
    overflow: hidden;
}

.right_side::before {
    content: "";
    position: absolute;
    top: -50%;
    right: -50%;
    width: 100%;
    height: 200%;
    background: url('data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100" preserveAspectRatio="none"><path d="M0,0 L100,0 L100,100 Z" fill="rgba(255,255,255,0.1)"/></svg>');
    background-size: cover;
    transform: rotate(15deg);
}

/* Login Form Styles */
.login_form {
    width: 100%;
    max-width: 400px;
}

.login_form h1 {
    text-align: center;
    margin-bottom: 10px;
    color: var(--dark);
    font-size: 2rem;
}

.login_form p {
    text-align: center;
    margin-bottom: 30px;
    color: var(--gray);
}

.form_group {
    position: relative;
    margin-bottom: 25px;
}

.form_group i {
    position: absolute;
    left: 15px;
    top: 50%;
    transform: translateY(-50%);
    color: var(--gray);
    transition: color 0.3s;
}

.form_group input {
    width: 100%;
    border: 2px solid #e1e5e9;
    border-radius: var(--radius);
    padding: 15px 15px 15px 45px;
    font-size: 16px;
    outline: none;
    transition: all 0.3s;
    background-color: #f8f9fa;
}

.form_group input:focus {
    border-color: var(--primary);
    background-color: white;
    box-shadow: 0 0 0 3px rgba(26, 127, 76, 0.1);
}

.form_group input:focus + i {
    color: var(--primary);
}

.login_btn {
    width: 100%;
    padding: 15px;
    border: none;
    border-radius: var(--radius);
    background: linear-gradient(135deg, var(--primary), var(--primary-dark));
    color: white;
    font-size: 16px;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s;
    box-shadow: 0 4px 10px rgba(26, 127, 76, 0.3);
}

.login_btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 6px 15px rgba(26, 127, 76, 0.4);
}

.login_btn:active {
    transform: translateY(0);
}

.forgot_password {
    text-align: center;
    margin-top: 15px;
}

.forgot_password a {
    color: var(--primary);
    text-decoration: none;
    font-size: 14px;
    transition: color 0.3s;
}

.forgot_password a:hover {
    color: var(--primary-dark);
    text-decoration: underline;
}

/* Right Side Content */
.right_side h1 {
    font-size: 2.5rem;
    margin-bottom: 15px;
    text-align: center;
    position: relative;
    z-index: 1;
}

.right_side p {
    font-size: 1.1rem;
    margin-bottom: 25px;
    text-align: center;
    position: relative;
    z-index: 1;
    max-width: 80%;
}

.right_side button {
    padding: 12px 30px;
    border: 2px solid white;
    border-radius: 30px;
    background: transparent;
    color: white;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s;
    position: relative;
    z-index: 1;
}

.right_side button:hover {
    background: white;
    color: var(--primary);
    transform: translateY(-3px);
    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
}

.features {
    display: flex;
    flex-wrap: wrap;
    justify-content: center;
    gap: 20px;
    margin-top: 30px;
    position: relative;
    z-index: 1;
}

.feature {
    display: flex;
    flex-direction: column;
    align-items: center;
    text-align: center;
    max-width: 150px;
}

.feature i {
    font-size: 2rem;
    margin-bottom: 10px;
    color: rgba(255, 255, 255, 0.9);
}

.feature span {
    font-size: 0.9rem;
}

/* Error Message */
.error_msg {
    text-align: center;
    color: var(--danger);
    margin-top: 20px;
    padding: 12px;
    background-color: rgba(231, 76, 60, 0.1);
    border-radius: var(--radius);
    border-left: 4px solid var(--danger);
}

/* Responsive Design */
@media (max-width: 900px) {
    .main_container {
        flex-direction: column;
        margin-top: 70px;
    }
    
    .right_side {
        order: -1;
        padding: 30px 20px;
    }
    
    .right_side h1 {
        font-size: 2rem;
    }
    
    .navbar {
        padding: 10px 5%;
    }
    
    .logo span {
        display: none;
    }
}

@media (max-width: 600px) {
    .navbar {
        flex-direction: column;
        padding: 10px;
    }
    
    .nav-links {
        margin-top: 10px;
    }
    
    .main_container {
        width: 95%;
        margin-top: 100px;
    }
    
    .left_side {
        padding: 30px 20px;
    }
}
</style>
</head>
<body>

<div class="navbar">
    <div class="logo">
        <i class="fas fa-charging-station"></i>
        <span>EV Charging Finder</span>
    </div>
    <div class="nav-links">
        <a href="chargingstationlogin.jsp"><i class="fas fa-plug"></i> Station Login</a>
        <a href="evadminlogin.jsp"><i class="fas fa-user-cog"></i> Admin Login</a>
    </div>
</div>

<div class="main_container">
    <div class="left_side"> 
        <form class="login_form" action="evlogin.jsp" method="post">
            <h1>Welcome Back</h1>
            <p>Sign in to your account to continue</p>
            
            <div class="form_group">
                <i class="fas fa-envelope"></i>
                <input type="email" name="email" placeholder="Enter your email" required>
            </div>
            
            <div class="form_group">
                <i class="fas fa-lock"></i>
                <input type="password" name="password" placeholder="Enter your password" required>
            </div>
            
            <button class="login_btn" type="submit">
                <i class="fas fa-sign-in-alt"></i> Sign In
            </button>
            
            <div class="forgot_password">
                <a href="#">Forgot your password?</a>
            </div>
        </form> 
    </div> 
    
    <div class="right_side">
        <h1>Find EV Charging Stations</h1>
        <p>Locate charging stations, check availability, and plan your route with our comprehensive platform.</p>
        
        <a href="evregister.jsp">
            <button type="button">
                <i class="fas fa-user-plus"></i> Create Account
            </button>
        </a>
        
        <div class="features">
            <div class="feature">
                <i class="fas fa-map-marker-alt"></i>
                <span>Locate Stations</span>
            </div>
            <div class="feature">
                <i class="fas fa-bolt"></i>
                <span>Check Availability</span>
            </div>
            <div class="feature">
                <i class="fas fa-route"></i>
                <span>Plan Routes</span>
            </div>
        </div>
    </div>
</div>

<%
Connection con = Dbconnection.connect();
String email = request.getParameter("email");
String password = request.getParameter("password");
if (email != null && password != null) {
    try {
        PreparedStatement ps = con.prepareStatement("SELECT * FROM user WHERE email=? AND password=?");
        ps.setString(1, email);
        ps.setString(2, password);
        ResultSet rs = ps.executeQuery();
        if(rs.next()){
            response.sendRedirect("evmain.jsp");
        } else {
%>
            <div class="error_msg">Invalid email or password. Please try again.</div>
<%
        }
        PreparedStatement pst = con.prepareStatement("SELECT * FROM admin WHERE aemail=? AND apassword=?");
        pst.setString(1, email);
        pst.setString(2, password);
        ResultSet rst = pst.executeQuery();
        if(rst.next()){
            response.sendRedirect("evadmin.jsp");
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
}
%>

</body>
</html>