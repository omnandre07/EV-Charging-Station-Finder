<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="ev.Dbconnection" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Admin Dashboard - EV Charging Finder</title>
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
        --shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
        --radius: 16px;
        --transition: all 0.3s ease;
    }

    * { margin: 0; padding: 0; box-sizing: border-box; }

    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(lightgreen, green);
        min-height: 100vh;
        padding: 20px;
        display: flex;
        flex-direction: column;
        align-items: center;
    }

    body::before {
        content: "";
        position: fixed;
        top: 0; left: 0; right: 0; bottom: 0;
        background: url('https://images.unsplash.com/photo-1498050108023-c5249f4df085?fit=crop&w=1950&q=80') no-repeat center center;
        background-size: cover;
        opacity: 0.1;
        z-index: -1;
    }

    /* Navbar */
    .navbar {
        width: 100%;
        max-width: 1000px;
        background: rgba(255,255,255,0.95);
        backdrop-filter: blur(15px);
        border-radius: var(--radius);
        box-shadow: var(--shadow);
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 15px 30px;
        margin-bottom: 30px;
    }

    .navbar h2 {
        color: var(--dark);
        font-size: 1.6rem;
        font-weight: 700;
    }

    .navbar a {
        background: var(--danger);
        color: white;
        padding: 10px 20px;
        border-radius: var(--radius);
        text-decoration: none;
        font-weight: 600;
        transition: var(--transition);
    }

    .navbar a:hover {
        background: var(--accent);
    }

    .dashboard-container {
        width: 100%;
        max-width: 1000px;
        background: rgba(255, 255, 255, 0.95);
        backdrop-filter: blur(20px);
        padding: 50px;
        border-radius: var(--radius);
        box-shadow: var(--shadow);
        text-align: center;
        color: var(--dark);
        border: 1px solid rgba(255, 255, 255, 0.2);
    }

    .dashboard-header { margin-bottom: 40px; position: relative; }
    .dashboard-header h1 {
        font-size: 2.8rem;
        color: var(--dark);
        margin-bottom: 10px;
        font-weight: 700;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 15px;
    }
    .dashboard-header p { color: var(--gray); font-size: 1.1rem; font-weight: 500; }
    .admin-badge {
        position: absolute;
        top: -10px;
        right: -10px;
        background: linear-gradient(135deg, var(--accent), #e67e22);
        color: white;
        padding: 8px 16px;
        border-radius: 20px;
        font-size: 0.8rem;
        font-weight: 600;
        display: flex;
        align-items: center;
        gap: 6px;
        box-shadow: 0 4px 12px rgba(243, 156, 18, 0.3);
    }

    .stats-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
        gap: 25px;
        margin-bottom: 40px;
    }

    .stat-card {
        background: linear-gradient(135deg, #ffffff 0%, #f8f9fa 100%);
        padding: 30px;
        border-radius: var(--radius);
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
        border: 1px solid rgba(0, 0, 0, 0.05);
        transition: var(--transition);
        position: relative;
        overflow: hidden;
    }

    .stat-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
    }

    .stat-icon {
        width: 70px; height: 70px;
        border-radius: 50%;
        display: flex; align-items: center; justify-content: center;
        margin: 0 auto 20px;
        color: white; font-size: 1.8rem;
    }

    .stat-card.stations .stat-icon { background: linear-gradient(135deg, var(--primary), var(--primary-dark)); }
    .stat-card.users .stat-icon { background: linear-gradient(135deg, var(--secondary), #2980b9); }

    .stat-card h3 { font-size: 1.1rem; color: var(--gray); margin-bottom: 15px; font-weight: 600; text-transform: uppercase; letter-spacing: 1px; }
    .stat-value { font-size: 3rem; font-weight: 700; color: var(--dark); line-height: 1; margin-bottom: 10px; }
    .stat-label { color: var(--gray); font-size: 0.9rem; font-weight: 500; }

    .action-buttons { display: flex; justify-content: center; gap: 20px; margin-top: 30px; flex-wrap: wrap; }
    .action-btn { display: inline-flex; align-items: center; gap: 12px; padding: 16px 32px; background: linear-gradient(135deg, var(--primary), var(--primary-dark)); color: white; text-decoration: none; border-radius: var(--radius); font-size: 1.1rem; font-weight: 600; transition: var(--transition); border: none; cursor: pointer; min-width: 200px; justify-content: center; }
    .action-btn:hover { transform: translateY(-3px); box-shadow: 0 8px 25px rgba(26, 127, 76, 0.4); color: white; text-decoration: none; }
    .action-btn.stations { background: linear-gradient(135deg, var(--primary), var(--primary-dark)); }
    .action-btn.users { background: linear-gradient(135deg, var(--secondary), #2980b9); }

    /* Responsive Design */
    @media (max-width: 768px) {
        .dashboard-container { padding: 30px 25px; }
        .dashboard-header h1 { font-size: 2.2rem; }
        .stats-grid { grid-template-columns: 1fr; gap: 20px; }
        .action-buttons { flex-direction: column; align-items: center; }
        .action-btn { width: 100%; max-width: 300px; }
        .admin-badge { position: relative; top: 0; right: 0; margin: 0 auto 20px; width: fit-content; }
        .navbar { flex-direction: column; gap: 10px; }
    }

    @media (max-width: 480px) {
        body { padding: 10px; }
        .dashboard-container { padding: 25px 20px; }
        .dashboard-header h1 { font-size: 1.8rem; flex-direction: column; gap: 10px; }
        .stat-card { padding: 25px 20px; }
        .stat-value { font-size: 2.5rem; }
        .action-btn { padding: 14px 25px; font-size: 1rem; }
    }
</style>
</head>
<body>

<!-- Navbar -->
<div class="navbar">
    <h2>EV Charging Finder - Admin</h2>
    <a href="evlogin.jsp"><i class="fas fa-sign-out-alt"></i> Logout</a>
</div>

<!-- Dashboard -->
<div class="dashboard-container">
    <div class="dashboard-header">
        <h1><i class="fas fa-chart-line"></i> Admin Dashboard</h1>
        <p>Manage your EV charging network efficiently</p>
        <div class="admin-badge">
            <i class="fas fa-shield-alt"></i>
            <span>Administrator Access</span>
        </div>
    </div>

    <div class="stats-grid">
        <div class="stat-card stations">
            <div class="stat-icon"><i class="fas fa-charging-station"></i></div>
            <h3>Total Charging Stations</h3>
            <div class="stat-value">
                <%
                    int stationCount = 0;
                    try {
                        Connection con = Dbconnection.connect();
                        PreparedStatement ps = con.prepareStatement("SELECT COUNT(*) FROM charging_stationt");
                        ResultSet rs = ps.executeQuery();
                        if(rs.next()){
                            stationCount = rs.getInt(1);
                        }
                    } catch(Exception e) { out.println("Error: " + e); }
                %>
                <%= stationCount %>
            </div>
            <div class="stat-label">Active Stations</div>
        </div>

        <div class="stat-card users">
            <div class="stat-icon"><i class="fas fa-users"></i></div>
            <h3>Registered Users</h3>
            <div class="stat-value">
                <%
                    int userCount = 0;
                    try {
                        Connection con = Dbconnection.connect();
                        PreparedStatement ps = con.prepareStatement("SELECT COUNT(*) FROM user");
                        ResultSet rs = ps.executeQuery();
                        if(rs.next()){
                            userCount = rs.getInt(1);
                        }
                    } catch(Exception e) { out.println("Error: " + e); }
                %>
                <%= userCount %>
            </div>
            <div class="stat-label">Total Users</div>
        </div>
    </div>

    <div class="action-buttons">
        <a href="achargingstations.jsp" class="action-btn stations">
            <i class="fas fa-charging-station"></i> Manage Stations
        </a>
        <a href="evuser.jsp" class="action-btn users">
            <i class="fas fa-user-cog"></i> Manage Users
        </a>
    </div>
</div>

</body>
</html>
