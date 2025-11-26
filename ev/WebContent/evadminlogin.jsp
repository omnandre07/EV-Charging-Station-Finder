<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="ev.Dbconnection" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EV Charging Finder - Admin Login</title>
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
            --shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            --radius: 8px;
            --transition: all 0.3s ease;
        }

        /* Base Styles */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #e4efe9 100%);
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
            text-decoration: none;
        }

        .logo i {
            margin-right: 10px;
            font-size: 1.6rem;
        }

        .nav-links {
            display: flex;
            gap: 10px;
        }

        .nav-link {
            color: white;
            text-decoration: none;
            padding: 8px 16px;
            font-weight: 500;
            transition: var(--transition);
            border-radius: 4px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .nav-link:hover {
            background-color: rgba(255, 255, 255, 0.2);
            transform: translateY(-2px);
        }

        /* Main Content Area */
        .main-content {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 100px 20px 40px;
            min-height: 100vh;
        }

        .login-container {
            display: flex;
            max-width: 1100px;
            width: 100%;
            border-radius: var(--radius);
            overflow: hidden;
            box-shadow: var(--shadow);
            background: white;
            min-height: 600px;
        }

        /* Left Panel - Login Form */
        .login-left {
            flex: 1;
            background: white;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 40px;
            position: relative;
        }

        .login-form {
            width: 100%;
            max-width: 400px;
        }

        .login-header {
            text-align: center;
            margin-bottom: 30px;
        }

        .login-title {
            font-size: 2rem;
            color: var(--dark);
            margin-bottom: 10px;
        }

        .login-subtitle {
            color: var(--gray);
            font-size: 1rem;
        }

        .form-group {
            position: relative;
            margin-bottom: 25px;
        }

        .form-icon {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--gray);
            transition: var(--transition);
        }

        .form-input {
            width: 100%;
            border: 2px solid #e1e5e9;
            border-radius: var(--radius);
            padding: 15px 15px 15px 45px;
            font-size: 16px;
            outline: none;
            transition: var(--transition);
            background-color: #f8f9fa;
        }

        .form-input:focus {
            border-color: var(--primary);
            background-color: white;
            box-shadow: 0 0 0 3px rgba(26, 127, 76, 0.1);
        }

        .form-input:focus + .form-icon {
            color: var(--primary);
        }

        .login-button {
            width: 100%;
            padding: 15px;
            border: none;
            border-radius: var(--radius);
            background: linear-gradient(135deg, var(--primary), var(--primary-dark));
            color: white;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: var(--transition);
            box-shadow: 0 4px 10px rgba(26, 127, 76, 0.3);
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 8px;
        }

        .login-button:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(26, 127, 76, 0.4);
        }

        .login-button:active {
            transform: translateY(0);
        }

        .form-footer {
            margin-top: 20px;
            text-align: center;
        }

        .back-link {
            color: var(--primary);
            text-decoration: none;
            font-size: 14px;
            transition: var(--transition);
            display: inline-flex;
            align-items: center;
            gap: 5px;
            margin-bottom: 15px;
        }

        .back-link:hover {
            color: var(--primary-dark);
            text-decoration: underline;
        }

        .security-notice {
            padding: 12px;
            background: rgba(243, 156, 18, 0.1);
            border-radius: var(--radius);
            border-left: 4px solid var(--accent);
            font-size: 0.85rem;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .security-notice i {
            color: var(--accent);
        }

        /* Right Panel - Information */
        .login-right {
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

        .login-right::before {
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

        .admin-badge {
            position: absolute;
            top: 20px;
            left: 20px;
            background: rgba(255, 255, 255, 0.2);
            padding: 8px 15px;
            border-radius: 20px;
            font-size: 0.8rem;
            display: flex;
            align-items: center;
            gap: 5px;
            z-index: 2;
        }

        .info-content {
            position: relative;
            z-index: 2;
            text-align: center;
            width: 100%;
        }

        .info-title {
            font-size: 2.2rem;
            margin-bottom: 15px;
        }

        .info-description {
            font-size: 1.1rem;
            margin-bottom: 30px;
            max-width: 80%;
            margin-left: auto;
            margin-right: auto;
        }

        .admin-features {
            display: flex;
            flex-direction: column;
            gap: 20px;
            margin-top: 30px;
            width: 80%;
        }

        .feature {
            display: flex;
            align-items: center;
            padding: 15px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: var(--radius);
            backdrop-filter: blur(5px);
            gap: 15px;
        }

        .feature-icon {
            font-size: 1.5rem;
            width: 40px;
            text-align: center;
        }

        .feature-content h3 {
            margin-bottom: 5px;
            font-size: 1rem;
        }

        .feature-content p {
            font-size: 0.85rem;
            margin: 0;
            opacity: 0.9;
        }

        /* Error Message */
        .error-message {
            text-align: center;
            color: var(--danger);
            margin-top: 20px;
            padding: 12px;
            background-color: rgba(231, 76, 60, 0.1);
            border-radius: var(--radius);
            border-left: 4px solid var(--danger);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        /* Footer */
        .footer {
            background: var(--dark);
            color: white;
            text-align: center;
            padding: 20px;
            margin-top: auto;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .login-container {
                flex-direction: column;
                max-width: 500px;
            }
            
            .login-right {
                order: -1;
                padding: 30px 20px;
            }
            
            .info-title {
                font-size: 1.8rem;
            }
            
            .admin-features {
                width: 100%;
            }
            
            .navbar {
                flex-direction: column;
                padding: 10px;
            }
            
            .nav-links {
                margin-top: 10px;
            }
        }

        @media (max-width: 480px) {
            .main-content {
                padding: 80px 10px 20px;
            }
            
            .login-container {
                min-height: auto;
            }
            
            .login-left, .login-right {
                padding: 25px 15px;
            }
            
            .login-title {
                font-size: 1.6rem;
            }
            
            .info-title {
                font-size: 1.5rem;
            }
        }
    </style>
</head>
<body>
    <!-- Navigation Bar -->
    <nav class="navbar">
        <a href="index.jsp" class="logo">
            <i class="fas fa-charging-station"></i>
            <span>EV Charging Finder</span>
        </a>
        <div class="nav-links">
            <a href="chargingstationlogin.jsp" class="nav-link">
                <i class="fas fa-plug"></i>
                <span>Station Login</span>
            </a>
            <a href="evlogin.jsp" class="nav-link">
                <i class="fas fa-user"></i>
                <span>User Login</span>
            </a>
        </div>
    </nav>

    <!-- Main Content -->
    <main class="main-content">
        <div class="login-container">
            <!-- Login Form Section -->
            <section class="login-left">
                <form class="login-form" action="evadminlogin.jsp" method="post">
                    <div class="login-header">
                        <h1 class="login-title">Admin Portal</h1>
                        <p class="login-subtitle">Secure access for administrators only</p>
                    </div>
                    
                    <div class="form-group">
                        <i class="fas fa-user-shield form-icon"></i>
                        <input type="email" name="email" class="form-input" placeholder="Admin email address" required>
                    </div>
                    
                    <div class="form-group">
                        <i class="fas fa-lock form-icon"></i>
                        <input type="password" name="password" class="form-input" placeholder="Admin password" required>
                    </div>
                    
                    <button type="submit" class="login-button">
                        <i class="fas fa-sign-in-alt"></i>
                        <span>Access Admin Panel</span>
                    </button>
                    
                    <div class="form-footer">
                        <a href="evlogin.jsp" class="back-link">
                            <i class="fas fa-arrow-left"></i>
                            <span>Back to User Login</span>
                        </a>
                        
                        <div class="security-notice">
                            <i class="fas fa-exclamation-triangle"></i>
                            <span>This area is restricted to authorized personnel only.</span>
                        </div>
                    </div>
                </form>
            </section>
            
            <!-- Information Section -->
            <section class="login-right">
                <div class="admin-badge">
                    <i class="fas fa-shield-alt"></i>
                    <span>Admin Access</span>
                </div>
                
                <div class="info-content">
                    <h1 class="info-title">EV Charging Station Finder</h1>
                    <p class="info-description">Complete control over station data, users, and system configuration</p>
                    
                    <div class="admin-features">
                        <div class="feature">
                            <i class="fas fa-cogs feature-icon"></i>
                            <div class="feature-content">
                                <h3>System Configuration</h3>
                                <p>Manage application settings and preferences</p>
                            </div>
                        </div>
                        <div class="feature">
                            <i class="fas fa-charging-station feature-icon"></i>
                            <div class="feature-content">
                                <h3>Station Management</h3>
                                <p>Add, edit or remove charging stations</p>
                            </div>
                        </div>
                        <div class="feature">
                            <i class="fas fa-users-cog feature-icon"></i>
                            <div class="feature-content">
                                <h3>User Administration</h3>
                                <p>Manage user accounts and permissions</p>
                            </div>
                        </div>
                        <div class="feature">
                            <i class="fas fa-chart-bar feature-icon"></i>
                            <div class="feature-content">
                                <h3>Analytics & Reports</h3>
                                <p>View usage statistics and generate reports</p>
                            </div>
                        </div>
                    </div>
                </div>
            </section>
        </div>
    </main>

    
    <!-- Server-side Processing -->
    <%
    Connection con = Dbconnection.connect();
    String email = request.getParameter("email");
    String password = request.getParameter("password");
    
    if (email != null && password != null) {
        try {
            PreparedStatement pst = con.prepareStatement("SELECT * FROM admin WHERE aemail=? AND apassword=?");
            pst.setString(1, email);
            pst.setString(2, password);
            ResultSet rst = pst.executeQuery();
            
            if (rst.next()) {
                response.sendRedirect("evadmin.jsp");
            } else {
    %>
                <div class="error-message">
                    <i class="fas fa-exclamation-circle"></i>
                    <span>Invalid admin credentials. Please try again.</span>
                </div>
    <%
            }
        } catch (Exception e) {
            e.printStackTrace();
    %>
            <div class="error-message">
                <i class="fas fa-exclamation-triangle"></i>
                <span>System error occurred. Please contact administrator.</span>
            </div>
    <%
        }
    }
    %>
</body>
</html>