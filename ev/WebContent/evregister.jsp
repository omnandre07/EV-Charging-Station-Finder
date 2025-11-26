<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="ev.Dbconnection" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>User Registration - EV Charging Finder</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
    /* CSS Variables for Consistent Theming */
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
        --success: #27ae60;
        --shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
        --radius: 12px;
        --transition: all 0.3s ease;
    }

    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    html, body {
        height: 100%;
        overflow: hidden;
    }

    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        height: 100vh;
        display: flex;
    }

    /* Left Side - Branding */
    .left_side {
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

    .left_side::before {
        content: "";
        position: absolute;
        top: 0;
        left: 0;
        right: 0;
        bottom: 0;
        background: url('data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100" preserveAspectRatio="none"><path d="M0,0 L100,0 L100,100 Z" fill="rgba(255,255,255,0.1)"/></svg>');
        background-size: cover;
        opacity: 0.2;
    }

    .brand-content {
        position: relative;
        z-index: 2;
        text-align: center;
        max-width: 500px;
    }

    .brand-icon {
        font-size: 4rem;
        margin-bottom: 20px;
        color: var(--primary-light);
    }

    .left_side h1 {
        font-size: 2.8rem;
        margin-bottom: 15px;
        font-weight: 700;
        line-height: 1.2;
    }

    .left_side p {
        font-size: 1.2rem;
        margin-bottom: 30px;
        opacity: 0.9;
        line-height: 1.6;
    }

    .login-btn {
        padding: 14px 35px;
        border: 2px solid white;
        border-radius: 30px;
        background: transparent;
        color: white;
        font-weight: 600;
        cursor: pointer;
        transition: var(--transition);
        text-decoration: none;
        display: inline-flex;
        align-items: center;
        gap: 10px;
        font-size: 1rem;
    }

    .login-btn:hover {
        background: white;
        color: var(--primary-dark);
        transform: translateY(-2px);
        box-shadow: 0 6px 20px rgba(255, 255, 255, 0.2);
    }

    /* Right Side - Registration Form */
    .right_side {
        flex: 1;
        background: white;
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 40px;
        position: relative;
    }

    .register-form {
        width: 100%;
        max-width: 450px;
        padding: 40px;
        background: white;
        border-radius: var(--radius);
        box-shadow: var(--shadow);
    }

    .form-header {
        text-align: center;
        margin-bottom: 35px;
    }

    .form-header h2 {
        font-size: 2.2rem;
        color: var(--dark);
        margin-bottom: 8px;
        font-weight: 700;
    }

    .form-header p {
        color: var(--gray);
        font-size: 1rem;
    }

    .form-group {
        position: relative;
        margin-bottom: 25px;
    }

    .form-input {
        width: 100%;
        padding: 16px 16px 16px 50px;
        border: 2px solid #e1e5e9;
        border-radius: var(--radius);
        font-size: 16px;
        transition: var(--transition);
        background-color: #f8f9fa;
        outline: none;
    }

    .form-input:focus {
        border-color: var(--primary);
        background-color: white;
        box-shadow: 0 0 0 3px rgba(26, 127, 76, 0.1);
    }

    .form-input::placeholder {
        color: #a0a0a0;
    }

    .form-icon {
        position: absolute;
        left: 16px;
        top: 50%;
        transform: translateY(-50%);
        color: var(--gray);
        font-size: 1.1rem;
        transition: var(--transition);
    }

    .form-input:focus + .form-icon {
        color: var(--primary);
    }

    .register-btn {
        width: 100%;
        padding: 16px;
        background: linear-gradient(135deg, var(--primary), var(--primary-dark));
        color: white;
        border: none;
        border-radius: var(--radius);
        font-size: 1.1rem;
        font-weight: 600;
        cursor: pointer;
        transition: var(--transition);
        box-shadow: 0 4px 15px rgba(26, 127, 76, 0.3);
        display: flex;
        justify-content: center;
        align-items: center;
        gap: 10px;
        margin-top: 10px;
    }

    .register-btn:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 20px rgba(26, 127, 76, 0.4);
    }

    .register-btn:active {
        transform: translateY(0);
    }

    /* Success/Error Messages */
    .message {
        padding: 15px;
        border-radius: var(--radius);
        margin: 20px 0;
        text-align: center;
        font-weight: 500;
        font-size: 0.95rem;
    }

    .success {
        background-color: rgba(39, 174, 96, 0.1);
        color: var(--success);
        border-left: 4px solid var(--success);
    }

    .error {
        background-color: rgba(231, 76, 60, 0.1);
        color: var(--danger);
        border-left: 4px solid var(--danger);
    }

    /* Responsive Design */
    @media (max-width: 968px) {
        body {
            flex-direction: column;
        }
        
        .left_side, .right_side {
            flex: none;
            min-height: 50vh;
        }
        
        .left_side {
            padding: 30px 20px;
        }
        
        .right_side {
            padding: 30px 20px;
        }
        
        .register-form {
            padding: 30px 25px;
            max-width: 400px;
        }
        
        .left_side h1 {
            font-size: 2.2rem;
        }
        
        .form-header h2 {
            font-size: 1.8rem;
        }
    }

    @media (max-width: 480px) {
        .left_side h1 {
            font-size: 1.8rem;
        }
        
        .left_side p {
            font-size: 1rem;
        }
        
        .brand-icon {
            font-size: 3rem;
        }
        
        .register-form {
            padding: 25px 20px;
        }
        
        .form-header h2 {
            font-size: 1.6rem;
        }
        
        .form-input {
            padding: 14px 14px 14px 45px;
        }
    }
</style>
</head>
<body>

<!-- Left Side - Branding Section -->
<div class="left_side">
    <div class="brand-content">
        <i class="fas fa-charging-station brand-icon"></i>
        <h1>EV Charging Station Finder</h1>
        <p>Join thousands of EV owners finding the perfect charging stations. Register now to access real-time availability and booking features.</p>
        <a href="evlogin.jsp" class="login-btn">
            <i class="fas fa-sign-in-alt"></i>
            <span>Already have an account? Login</span>
        </a>
    </div>
</div>

<!-- Right Side - Registration Form -->
<div class="right_side">
    <form class="register-form" action="evregister.jsp" method="post">
        <div class="form-header">
            <h2>Create Account</h2>
            <p>Join our EV community today</p>
        </div>

        <div class="form-group">
            <i class="fas fa-hashtag form-icon"></i>
            <input type="text" name="id" class="form-input" placeholder="User ID" required>
        </div>

        <div class="form-group">
            <i class="fas fa-user form-icon"></i>
            <input type="text" name="name" class="form-input" placeholder="Full Name" required>
        </div>

        <div class="form-group">
            <i class="fas fa-envelope form-icon"></i>
            <input type="text" name="email" class="form-input" placeholder="Email Address" required>
        </div>

        <div class="form-group">
            <i class="fas fa-phone form-icon"></i>
            <input type="text" name="mobile" class="form-input" placeholder="Mobile Number" required>
        </div>

        <div class="form-group">
            <i class="fas fa-city form-icon"></i>
            <input type="text" name="city" class="form-input" placeholder="City" required>
        </div>

        <div class="form-group">
            <i class="fas fa-lock form-icon"></i>
            <input type="password" name="password" class="form-input" placeholder="Password" required>
        </div>

        <button class="register-btn" type="submit">
            <i class="fas fa-user-plus"></i>
            <span>Create Account</span>
        </button>
    </form>
</div>

<!-- Server-side Processing -->
<% 
try {
    Connection con = Dbconnection.connect();
    String idStr = request.getParameter("id");
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String mobileStr = request.getParameter("mobile");
    String city = request.getParameter("city");
    String password = request.getParameter("password");

    if (idStr != null && name != null && email != null && mobileStr != null && city != null && password != null) {
        int id = Integer.parseInt(idStr);
        int mobile = Integer.parseInt(mobileStr);

        PreparedStatement ps = con.prepareStatement("INSERT INTO user VALUES (?, ?, ?, ?, ?, ?)");
        ps.setInt(1, id);
        ps.setString(2, name);
        ps.setString(3, email);
        ps.setInt(4, mobile);
        ps.setString(5, password);
        ps.setString(6, city);

        int i = ps.executeUpdate();
        if (i > 0) {
            out.println("<div class='message success'>Registration successful! Welcome to EV Charging Finder.</div>");
        } else {
            out.println("<div class='message error'>Registration failed. Please try again.</div>");
        }
    }
} catch (Exception e) {
    out.println("<div class='message error'>Error: " + e.getMessage() + "</div>");
    e.printStackTrace();
}
%>

</body>
</html>