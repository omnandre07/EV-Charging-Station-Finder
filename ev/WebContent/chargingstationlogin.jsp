<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="ev.Dbconnection" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EV Charging Finder - Station Login</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        :root {
            --primary: #1a7f4c;
            --primary-dark: #0d6e3d;
            --gray: #95a5a6;
            --danger: #e74c3c;
            --accent: #f39c12;
            --light: #f8f9fa;
            --dark: #2c3e50;
            --radius: 8px;
            --shadow: 0 4px 12px rgba(0,0,0,0.1);
            --transition: 0.3s ease;
        }

        * {
            margin: 0; padding: 0;
            box-sizing: border-box;
        }

        body {
            background: linear-gradient(135deg, #f5f7fa 0%, #e4efe9 100%);
            font-family: "Segoe UI", sans-serif;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            color: var(--dark);
        }

        /* Navbar */
        .navbar {
            width: 100%;
            background: linear-gradient(135deg, var(--primary), var(--primary-dark));
            padding: 12px 5%;
            box-shadow: var(--shadow);
            position: fixed; top: 0; left: 0;
            display: flex; justify-content: space-between; align-items: center;
            z-index: 1000;
        }
        .logo {
            color: #fff; display: flex; align-items: center;
            font-size: 1.4rem; gap: 10px; text-decoration: none;
        }
        .nav-links { display: flex; gap: 10px; }
        .nav-link {
            color: white; padding: 8px 16px;
            border-radius: 4px; font-weight: 500;
            text-decoration: none; gap: 8px;
            display: flex; align-items: center;
            transition: var(--transition);
        }
        .nav-link:hover { background: rgba(255,255,255,0.2); }

        /* Main Content */
        .main-content {
            padding: 100px 20px 40px;
            flex: 1;
            display: flex; justify-content: center; align-items: center;
        }

        .login-container {
            width: 100%;
            max-width: 1150px;
            display: flex;
            background: #fff;
            border-radius: var(--radius);
            box-shadow: var(--shadow);
            overflow: hidden;
            min-height: 620px;
        }

        /* Left = Login */
        .login-left {
            flex: 1;
            padding: 40px;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        .login-form { width: 100%; max-width: 400px; }

        .login-title { font-size: 2rem; margin-bottom: 5px; }
        .login-subtitle { font-size: 1rem; color: var(--gray); margin-bottom: 25px; }

        .form-group { margin-bottom: 20px; position: relative; }
        .form-icon {
            position: absolute; left: 15px; top: 50%;
            transform: translateY(-50%); color: var(--gray);
        }
        .form-input {
            width: 100%; padding: 15px 15px 15px 45px;
            border-radius: var(--radius);
            border: 2px solid #e1e5e9;
            background: #f8f9fa;
            font-size: 15px;
            transition: var(--transition);
        }
        .form-input:focus {
            border-color: var(--primary);
            background: white;
            box-shadow: 0 0 0 3px rgba(26,127,76,0.1);
        }

        .login-button {
            width: 100%; padding: 15px;
            border: none; border-radius: var(--radius);
            background: linear-gradient(135deg, var(--primary), var(--primary-dark));
            color: #fff; font-size: 16px; font-weight: 600;
            cursor: pointer; transition: var(--transition);
            display: flex; align-items: center; justify-content: center; gap: 8px;
        }
        .login-button:hover { transform: translateY(-2px); }

        .back-link {
            font-size: 14px; color: var(--primary);
            text-decoration: none;
            display: inline-flex; align-items: center; gap: 5px;
            margin-bottom: 10px;
        }

        .security-notice {
            font-size: 0.85rem;
            padding: 12px;
            background: rgba(243,156,18,0.12);
            border-left: 4px solid var(--accent);
            border-radius: var(--radius);
            display: flex; align-items: center; gap: 8px;
            margin-top: 3px;
        }

        /* Right = Info */
        .login-right {
            flex: 1;
            background: linear-gradient(135deg, var(--primary), var(--primary-dark));
            color: white;
            padding: 40px;
            display: flex; flex-direction: column;
            justify-content: center;
            position: relative;
        }

        .station-badge {
            position: absolute;
            top: 20px; left: 20px;
            padding: 8px 15px;
            background: rgba(255,255,255,0.25);
            border-radius: 20px;
            display: flex; gap: 6px; font-size: 0.85rem;
        }

        .info-content { text-align: center; margin-top: 40px; }

        .info-title { font-size: 2.2rem; margin-bottom: 10px; }
        .info-description {
            max-width: 80%;
            margin: auto;
            font-size: 1.1rem;
            opacity: 0.9;
            margin-bottom: 25px;
        }

        /* Register Button */
        .register-button {
            display: inline-flex;
            gap: 8px;
            padding: 12px 20px;
            background: white;
            border-radius: var(--radius);
            color: var(--primary-dark);
            font-weight: 600;
            text-decoration: none;
            transition: var(--transition);
        }
        .register-button:hover { background: #f8f9fa; }

        .station-features {
            width: 80%;
            margin: 30px auto 0;
            display: flex; flex-direction: column;
            gap: 18px;
        }

        .feature {
            background: rgba(255,255,255,0.12);
            padding: 15px;
            border-radius: var(--radius);
            display: flex; align-items: center; gap: 15px;
        }
        .feature-icon { font-size: 1.5rem; width: 40px; text-align: center; }
        .feature-content h3 { font-size: 1rem; margin-bottom: 5px; }
        .feature-content p { font-size: 0.85rem; opacity: 0.9; margin: 0; }

        /* Error Message */
        .error-message {
            width: 100%;
            max-width: 400px;
            margin: 20px auto;
            background: rgba(231,76,60,0.1);
            border-left: 4px solid var(--danger);
            padding: 12px;
            border-radius: var(--radius);
            color: var(--danger);
            display: flex; justify-content: center; align-items: center; gap: 8px;
        }

        /* Responsive */
        @media(max-width: 900px) {
            .login-container { flex-direction: column; }
            .login-right { order: -1; }
        }
    </style>

</head>
<body>

    <!-- NAVBAR -->
    <nav class="navbar">
        <a href="index.jsp" class="logo">
            <i class="fas fa-charging-station"></i> EV Charging Finder
        </a>

        <div class="nav-links">
            <a href="evadminlogin.jsp" class="nav-link"><i class="fas fa-user-shield"></i> Admin Login</a>
            <a href="evlogin.jsp" class="nav-link"><i class="fas fa-user"></i> User Login</a>
        </div>
    </nav>

    <main class="main-content">
        <div class="login-container">

            <!-- LOGIN (LEFT) -->
            <section class="login-left">
                <form class="login-form" method="post" action="chargingstationlogin.jsp">

                    <h1 class="login-title">Station Portal</h1>
                    <p class="login-subtitle">Access your charging station dashboard</p>

                    <div class="form-group">
                        <i class="fas fa-charging-station form-icon"></i>
                        <input type="text" name="stationName" class="form-input" placeholder="Enter station name" required>
                    </div>

                    <div class="form-group">
                        <i class="fas fa-lock form-icon"></i>
                        <input type="password" name="password" class="form-input" placeholder="Enter password" required>
                    </div>

                    <button type="submit" class="login-button">
                        <i class="fas fa-sign-in-alt"></i> Login to Dashboard
                    </button>

                    <a href="evlogin.jsp" class="back-link">
                        <i class="fas fa-arrow-left"></i> Back to User Login
                    </a>

                    <div class="security-notice">
                        <i class="fas fa-exclamation-triangle"></i>
                        This area is restricted to registered charging stations only.
                    </div>

                </form>
            </section>

            <!-- INFO (RIGHT) -->
            <section class="login-right">
                
                <div class="station-badge">
                    <i class="fas fa-plug"></i> Station Access
                </div>

                <div class="info-content">
                    <h1 class="info-title">EV Charging Station Finder</h1>
                    <p class="info-description">
                        Manage availability, bookings and monitor your station performance.
                    </p>

                    <a href="addstation.jsp" class="register-button">
                        <i class="fas fa-plus-circle"></i> Register New Station
                    </a>

                    <div class="station-features">
                        <div class="feature">
                            <i class="fas fa-bolt feature-icon"></i>
                            <div class="feature-content">
                                <h3>Real-time Status</h3>
                                <p>Monitor charging status and availability</p>
                            </div>
                        </div>

                        <div class="feature">
                            <i class="fas fa-calendar-alt feature-icon"></i>
                            <div class="feature-content">
                                <h3>Booking Management</h3>
                                <p>View and manage station reservations</p>
                            </div>
                        </div>

                        <div class="feature">
                            <i class="fas fa-chart-line feature-icon"></i>
                            <div class="feature-content">
                                <h3>Usage Analytics</h3>
                                <p>Track usage patterns and performance</p>
                            </div>
                        </div>

                        <div class="feature">
                            <i class="fas fa-cog feature-icon"></i>
                            <div class="feature-content">
                                <h3>Station Settings</h3>
                                <p>Configure pricing & operational settings</p>
                            </div>
                        </div>
                    </div>
                </div>

            </section>

        </div>
    </main>

    <!-- SERVER LOGIN CODE -->
    <%
        try {
            String station = request.getParameter("stationName");
            String password = request.getParameter("password");

            if (station != null && password != null) {
                Connection con = Dbconnection.connect();
                PreparedStatement ps = con.prepareStatement(
                    "SELECT * FROM charging_stationt WHERE station_name=? AND password=?"
                );
                ps.setString(1, station);
                ps.setString(2, password);
                ResultSet rs = ps.executeQuery();

                if (rs.next()) {
                    String stationId = rs.getString("id");
                    response.sendRedirect("evstationmain.jsp?stationId=" + stationId);
                    return;
                } else {
    %>
                    <div class="error-message"><i class="fas fa-exclamation-circle"></i> Invalid station name or password.</div>
    <%
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
    %>
            <div class="error-message"><i class="fas fa-exclamation-triangle"></i> System error occurred. Please try again later.</div>
    <%
        }
    %>

</body>
</html>
