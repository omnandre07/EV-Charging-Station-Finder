<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="ev.Dbconnection" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Station Registration</title>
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
        background: linear-gradient(135deg, #1a7f4c 0%, #0d6e3d 100%);
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 20px;
        height: 100vh;
    }

    .registration-container {
        display: flex;
        max-width: 1200px;
        width: 100%;
        max-height: 90vh;
        border-radius: var(--radius);
        overflow: hidden;
        box-shadow: var(--shadow);
    }

    /* Left Panel - Information */
    .info-panel {
        flex: 1;
        background: linear-gradient(135deg, var(--primary), var(--primary-dark));
        color: white;
        padding: 30px;
        display: flex;
        flex-direction: column;
        justify-content: center;
        position: relative;
        overflow: hidden;
    }

    .info-panel::before {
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

    .info-content {
        position: relative;
        z-index: 2;
    }

    .info-title {
        font-size: 1.8rem;
        margin-bottom: 15px;
        font-weight: 700;
        line-height: 1.2;
    }

    .info-subtitle {
        font-size: 1rem;
        margin-bottom: 20px;
        opacity: 0.9;
        line-height: 1.5;
    }

    .features-list {
        display: flex;
        flex-direction: column;
        gap: 12px;
        margin-top: 25px;
    }

    .feature {
        display: flex;
        align-items: center;
        gap: 12px;
        padding: 12px;
        background: rgba(255, 255, 255, 0.1);
        border-radius: var(--radius);
        backdrop-filter: blur(10px);
        transition: var(--transition);
    }

    .feature:hover {
        background: rgba(255, 255, 255, 0.15);
        transform: translateX(3px);
    }

    .feature-icon {
        font-size: 1.2rem;
        width: 30px;
        text-align: center;
        color: var(--primary-light);
    }

    .feature-text {
        font-size: 0.9rem;
        font-weight: 500;
    }

    /* Right Panel - Registration Form */
    .form-panel {
        flex: 1.2;
        background: white;
        padding: 30px;
        display: flex;
        flex-direction: column;
        overflow: hidden;
    }

    .form-header {
        text-align: center;
        margin-bottom: 25px;
    }

    .form-title {
        font-size: 1.8rem;
        color: var(--dark);
        margin-bottom: 8px;
        font-weight: 700;
    }

    .form-subtitle {
        color: var(--gray);
        font-size: 0.95rem;
    }

    .station-form {
        width: 100%;
        overflow-y: auto;
        flex: 1;
        padding-right: 10px;
    }

    /* Custom scrollbar for form */
    .station-form::-webkit-scrollbar {
        width: 6px;
    }

    .station-form::-webkit-scrollbar-track {
        background: #f1f1f1;
        border-radius: 10px;
    }

    .station-form::-webkit-scrollbar-thumb {
        background: var(--primary);
        border-radius: 10px;
    }

    .station-form::-webkit-scrollbar-thumb:hover {
        background: var(--primary-dark);
    }

    .form-grid {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 15px;
        margin-bottom: 20px;
    }

    .form-group {
        display: flex;
        flex-direction: column;
    }

    .form-group.full-width {
        grid-column: 1 / -1;
    }

    .form-label {
        display: flex;
        align-items: center;
        gap: 6px;
        margin-bottom: 6px;
        font-weight: 600;
        color: var(--dark);
        font-size: 0.9rem;
    }

    .form-label i {
        color: var(--primary);
        width: 14px;
    }

    .form-input {
        padding: 12px;
        border: 2px solid #e1e5e9;
        border-radius: var(--radius);
        font-size: 14px;
        transition: var(--transition);
        background-color: #f8f9fa;
    }

    .form-input:focus {
        outline: none;
        border-color: var(--primary);
        background-color: white;
        box-shadow: 0 0 0 3px rgba(26, 127, 76, 0.1);
    }

    .form-input::placeholder {
        color: #a0a0a0;
        font-size: 13px;
    }

    .register-btn {
        width: 100%;
        padding: 14px;
        background: linear-gradient(135deg, var(--primary), var(--primary-dark));
        color: white;
        border: none;
        border-radius: var(--radius);
        font-size: 1rem;
        font-weight: 600;
        cursor: pointer;
        transition: var(--transition);
        box-shadow: 0 4px 15px rgba(26, 127, 76, 0.3);
        display: flex;
        justify-content: center;
        align-items: center;
        gap: 8px;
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
        padding: 12px;
        border-radius: var(--radius);
        margin: 15px 0;
        text-align: center;
        font-weight: 500;
        font-size: 0.9rem;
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
        .registration-container {
            flex-direction: column;
            max-width: 600px;
            max-height: 95vh;
        }
        
        .info-panel {
            padding: 25px;
            flex: 0 0 auto;
        }
        
        .form-panel {
            padding: 25px;
            flex: 1;
        }
        
        .form-grid {
            grid-template-columns: 1fr;
        }
    }

    @media (max-width: 480px) {
        body {
            padding: 10px;
        }
        
        .registration-container {
            max-height: 98vh;
        }
        
        .info-panel, .form-panel {
            padding: 20px;
        }
        
        .info-title {
            font-size: 1.5rem;
        }
        
        .form-title {
            font-size: 1.5rem;
        }
        
        .feature {
            padding: 10px;
        }
        
        .form-grid {
            gap: 12px;
        }
        
        .form-input {
            padding: 10px;
        }
    }

    @media (max-height: 700px) {
        .registration-container {
            max-height: 95vh;
        }
        
        .info-panel, .form-panel {
            padding: 20px;
        }
        
        .form-grid {
            gap: 10px;
        }
        
        .form-input {
            padding: 10px;
            font-size: 13px;
        }
        
        .feature {
            padding: 8px 10px;
        }
    }
</style>
</head>
<body>

<div class="registration-container">
    <!-- Information Panel -->
    <div class="info-panel">
        <div class="info-content">
            <h1 class="info-title">Join Our EV Charging Network</h1>
            <p class="info-subtitle">Register your charging station and become part of the growing electric vehicle infrastructure.</p>
            
            <div class="features-list">
                <div class="feature">
                    <i class="fas fa-users feature-icon"></i>
                    <span class="feature-text">Reach EV drivers</span>
                </div>
                <div class="feature">
                    <i class="fas fa-chart-line feature-icon"></i>
                    <span class="feature-text">Track performance</span>
                </div>
                <div class="feature">
                    <i class="fas fa-cog feature-icon"></i>
                    <span class="feature-text">Easy management</span>
                </div>
                <div class="feature">
                    <i class="fas fa-bolt feature-icon"></i>
                    <span class="feature-text">24/7 visibility</span>
                </div>
            </div>
        </div>
    </div>

    <!-- Registration Form Panel -->
    <div class="form-panel">
        <div class="form-header">
            <h2 class="form-title">Station Registration</h2>
            <p class="form-subtitle">Fill in your station details</p>
        </div>

        <form class="station-form" action="addstation.jsp" method="post">
            <div class="form-grid">
                <div class="form-group">
                    <label class="form-label" for="id">
                        <i class="fas fa-hashtag"></i>
                        <span>Station ID</span>
                    </label>
                    <input type="text" name="id" class="form-input" placeholder="Enter unique ID" required>
                </div>

                <div class="form-group">
                    <label class="form-label" for="station_name">
                        <i class="fas fa-charging-station"></i>
                        <span>Station Name</span>
                    </label>
                    <input type="text" name="station_name" class="form-input" placeholder="Station name" required>
                </div>

                <div class="form-group full-width">
                    <label class="form-label" for="address">
                        <i class="fas fa-map-marker-alt"></i>
                        <span>Address</span>
                    </label>
                    <input type="text" name="address" class="form-input" placeholder="Full address" required>
                </div>

                <div class="form-group">
                    <label class="form-label" for="city">
                        <i class="fas fa-city"></i>
                        <span>City</span>
                    </label>
                    <input type="text" name="city" class="form-input" placeholder="City" required>
                </div>

                <div class="form-group">
                    <label class="form-label" for="taluka">
                        <i class="fas fa-map"></i>
                        <span>Taluka</span>
                    </label>
                    <input type="text" name="taluka" class="form-input" placeholder="Taluka" required>
                </div>

                <div class="form-group">
                    <label class="form-label" for="district">
                        <i class="fas fa-globe"></i>
                        <span>District</span>
                    </label>
                    <input type="text" name="district" class="form-input" placeholder="District" required>
                </div>

                <div class="form-group">
                    <label class="form-label" for="open_time">
                        <i class="fas fa-clock"></i>
                        <span>Opening Time</span>
                    </label>
                    <input type="text" name="open_time" class="form-input" placeholder="09:00" required>
                </div>

                <div class="form-group">
                    <label class="form-label" for="close_time">
                        <i class="fas fa-clock"></i>
                        <span>Closing Time</span>
                    </label>
                    <input type="text" name="close_time" class="form-input" placeholder="18:00" required>
                </div>

                <div class="form-group">
                    <label class="form-label" for="mobile">
                        <i class="fas fa-phone"></i>
                        <span>Mobile Number</span>
                    </label>
                    <input type="text" name="mobile" class="form-input" placeholder="Mobile number" required>
                </div>

                <div class="form-group">
                    <label class="form-label" for="latitude">
                        <i class="fas fa-map-pin"></i>
                        <span>Latitude</span>
                    </label>
                    <input type="text" name="latitude" class="form-input" placeholder="Latitude" required>
                </div>

                <div class="form-group">
                    <label class="form-label" for="longitude">
                        <i class="fas fa-map-pin"></i>
                        <span>Longitude</span>
                    </label>
                    <input type="text" name="longitude" class="form-input" placeholder="Longitude" required>
                </div>

                <div class="form-group">
                    <label class="form-label" for="power">
                        <i class="fas fa-bolt"></i>
                        <span>Power Capacity</span>
                    </label>
                    <input type="text" name="power" class="form-input" placeholder="Power in kW" required>
                </div>

                <div class="form-group full-width">
                    <label class="form-label" for="password">
                        <i class="fas fa-lock"></i>
                        <span>Password</span>
                    </label>
                    <input type="password" name="password" class="form-input" placeholder="Create password" required>
                </div>
            </div>

            <button class="register-btn" type="submit">
                <i class="fas fa-user-plus"></i>
                <span>Register Station</span>
            </button>
        </form>
    </div>
</div>

<%
try {
    Connection con = Dbconnection.connect();

    String idStr = request.getParameter("id");
    String stationName = request.getParameter("station_name");
    String address = request.getParameter("address");
    String city = request.getParameter("city");
    String taluka = request.getParameter("taluka");
    String district = request.getParameter("district");
    String openTime = request.getParameter("open_time");
    String closeTime = request.getParameter("close_time");
    String mobileStr = request.getParameter("mobile");
    String latitude = request.getParameter("latitude");
    String longitude = request.getParameter("longitude");
    String powerStr = request.getParameter("power");
    String password = request.getParameter("password");

    if (idStr != null && stationName != null && address != null && city != null && taluka != null &&
        district != null && openTime != null && closeTime != null && mobileStr != null &&
        latitude != null && longitude != null && powerStr != null && password != null) {
        
        int id = Integer.parseInt(idStr);
        long mobile = Long.parseLong(mobileStr);
        int power = Integer.parseInt(powerStr);

        PreparedStatement ps = con.prepareStatement(
            "INSERT INTO charging_stationt(id,station_name,address,city,taluka,district,open_time,close_time,mobile,latitude,longitude,power,password) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)"
        );
        ps.setInt(1, id);
        ps.setString(2, stationName);
        ps.setString(3, address);
        ps.setString(4, city);
        ps.setString(5, taluka);
        ps.setString(6, district);
        ps.setString(7, openTime);
        ps.setString(8, closeTime);
        ps.setLong(9, mobile);
        ps.setString(10, latitude);
        ps.setString(11, longitude);
        ps.setInt(12, power);
        ps.setString(13, password);

        int i = ps.executeUpdate();
        if (i > 0) {
            out.println("<div class='message success'>Station registered successfully! You can now login to manage your station.</div>");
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