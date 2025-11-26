<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="ev.Dbconnection" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
    <title>Station Owner Dashboard - EV Charging Finder</title>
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
            --success: #27ae60;
            --shadow: 0 8px 25px rgba(0,0,0,0.15);
            --radius: 16px;
            --transition: all 0.3s ease;
        }

        * { 
            margin:0; 
            padding:0; 
            box-sizing:border-box; 
        }
        
        html, body { 
            height:100%; 
            overflow:hidden; 
        }
        
       body {
    font-family:'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background:linear-gradient(135deg, #1a7f4c 0%, #0d6e3d 100%);
    min-height:100vh;
    display:flex;
    flex-direction: column; /* stack navbar and container vertically */
    align-items: center;    /* optional: keeps content centered horizontally */
    padding:20px;
    position:relative;
}
       

        body::before {
            content:"";
            position:absolute;
            top:0; left:0; right:0; bottom:0;
            background:url('https://images.unsplash.com/photo-1578662996442-48f60103fc96?fit=crop&w=1950&q=80') no-repeat center center;
            background-size:cover;
            opacity:0.1;
            z-index:-1;
        }
            /* Navbar */
    .navbar {
        width: 100%;
        max-width: 12000px;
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
            width:90%;
            max-width:1200px;
            max-height:95vh;
            background:rgba(255,255,255,0.95);
            backdrop-filter:blur(20px);
            padding:40px;
            border-radius:var(--radius);
            box-shadow:var(--shadow);
            text-align:center;
            color:var(--dark);
            border:1px solid rgba(255,255,255,0.2);
            overflow-y:auto;
        }

        /* Custom scrollbar */
        .dashboard-container::-webkit-scrollbar {
            width: 6px;
        }

        .dashboard-container::-webkit-scrollbar-track {
            background: #f1f1f1;
            border-radius: 10px;
        }

        .dashboard-container::-webkit-scrollbar-thumb {
            background: var(--primary);
            border-radius: 10px;
        }

        .dashboard-container::-webkit-scrollbar-thumb:hover {
            background: var(--primary-dark);
        }

        .dashboard-header {
            margin-bottom:30px;
            position:relative;
        }

        .dashboard-header h1 {
            font-size:2.5rem;
            color:var(--dark);
            margin-bottom:10px;
            font-weight:700;
            display:flex;
            align-items:center;
            justify-content:center;
            gap:15px;
        }

        .dashboard-header p { 
            color:var(--gray); 
            font-size:1rem; 
            font-weight:500; 
        }

        .owner-badge {
            position:absolute;
            top:-10px;
            right:-10px;
            background:linear-gradient(135deg, var(--primary), var(--primary-dark));
            color:white;
            padding:8px 16px;
            border-radius:20px;
            font-size:0.8rem;
            font-weight:600;
            display:flex;
            align-items:center;
            gap:6px;
            box-shadow:0 4px 12px rgba(26,127,76,0.3);
        }

        .stats-grid {
            display:grid;
            grid-template-columns:repeat(auto-fit, minmax(220px,1fr));
            gap:20px;
            margin-bottom:30px;
        }

        .stat-card {
            background:linear-gradient(135deg, #ffffff 0%, #f8f9fa 100%);
            padding:25px;
            border-radius:var(--radius);
            box-shadow:0 4px 15px rgba(0,0,0,0.08);
            border:1px solid rgba(0,0,0,0.05);
            transition:var(--transition);
            position:relative;
            overflow:hidden;
        }

        .stat-card:hover { 
            transform:translateY(-3px); 
            box-shadow:0 6px 20px rgba(0,0,0,0.12); 
        }

        .stat-card::before { 
            content:""; 
            position:absolute; 
            top:0; 
            left:0; 
            right:0; 
            height:4px; 
        }
        
        .stat-card.total-stations::before { 
            background:linear-gradient(135deg, var(--primary), var(--primary-light)); 
        }
        
        .stat-card.active-stations::before { 
            background:linear-gradient(135deg, var(--success), #2ecc71); 
        }
        
        .stat-card.pending-stations::before { 
            background:linear-gradient(135deg, var(--accent), #e67e22); 
        }
        
        .stat-card.revenue::before { 
            background:linear-gradient(135deg, var(--secondary), #2980b9); 
        }

        .stat-icon {
            width:60px; 
            height:60px; 
            border-radius:50%;
            display:flex; 
            align-items:center; 
            justify-content:center;
            margin:0 auto 15px;
            color:white;
            font-size:1.5rem;
            box-shadow:0 4px 15px rgba(0,0,0,0.2);
        }

        .total-stations .stat-icon { 
            background:linear-gradient(135deg, var(--primary), var(--primary-dark)); 
        }
        
        .active-stations .stat-icon { 
            background:linear-gradient(135deg, var(--success), #27ae60); 
        }
        
        .pending-stations .stat-icon { 
            background:linear-gradient(135deg, var(--accent), #f39c12); 
        }
        
        .revenue .stat-icon { 
            background:linear-gradient(135deg, var(--secondary), #3498db); 
        }

        .stat-card h3 { 
            font-size:1rem; 
            color:var(--gray); 
            margin-bottom:12px; 
            font-weight:600; 
            text-transform:uppercase; 
            letter-spacing:0.5px; 
        }
        
        .stat-value { 
            font-size:2.2rem; 
            font-weight:700; 
            color:var(--dark); 
            line-height:1; 
            margin-bottom:8px; 
        }
        
        .stat-label { 
            color:var(--gray); 
            font-size:0.85rem; 
            font-weight:500; 
        }

        .action-buttons {
            display:grid;
            grid-template-columns:repeat(auto-fit, minmax(250px,1fr));
            gap:20px;
            margin-top:30px;
        }

        .action-card {
            background:linear-gradient(135deg, #ffffff 0%, #f8f9fa 100%);
            padding:30px 25px;
            border-radius:var(--radius);
            box-shadow:0 4px 15px rgba(0,0,0,0.08);
            border:1px solid rgba(0,0,0,0.05);
            transition:var(--transition);
            text-align:center;
        }

        .action-card:hover { 
            transform:translateY(-3px); 
            box-shadow:0 6px 20px rgba(0,0,0,0.12); 
        }

        .action-icon {
            width:70px; 
            height:70px;
            border-radius:50%;
            display:flex; 
            align-items:center; 
            justify-content:center;
            margin:0 auto 20px;
            color:white;
            font-size:1.8rem;
            box-shadow:0 4px 15px rgba(26,127,76,0.3);
        }

        .add-station .action-icon { 
            background:linear-gradient(135deg, var(--success), #27ae60); 
        }
        
        .view-stations .action-icon { 
            background:linear-gradient(135deg, var(--secondary), #3498db); 
        }
        
        .analytics .action-icon { 
            background:linear-gradient(135deg, var(--accent), #f39c12); 
        }

        .action-card h3 { 
            font-size:1.2rem; 
            color:var(--dark); 
            margin-bottom:12px; 
            font-weight:600; 
        }
        
        .action-card p { 
            color:var(--gray); 
            margin-bottom:20px; 
            line-height:1.5; 
            font-size:0.9rem;
        }

        .action-btn {
            display:inline-flex; 
            align-items:center; 
            gap:8px;
            padding:12px 24px;
            border-radius:50px;
            font-size:0.9rem; 
            font-weight:600;
            border:none; 
            cursor:pointer;
            text-decoration:none; 
            color:white;
            transition:var(--transition);
            box-shadow:0 3px 12px rgba(26,127,76,0.3);
        }

        .add-station .action-btn { 
            background:linear-gradient(135deg, var(--success), #27ae60); 
        }
        
        .view-stations .action-btn { 
            background:linear-gradient(135deg, var(--secondary), #3498db); 
        }
        
        .analytics .action-btn { 
            background:linear-gradient(135deg, var(--accent), #f39c12); 
        }

        .action-btn:hover { 
            transform:translateY(-2px); 
            box-shadow:0 5px 15px rgba(26,127,76,0.4); 
            color:white; 
            text-decoration:none; 
        }

        .quick-actions {
            display:flex; 
            justify-content:center; 
            gap:15px; 
            margin-top:30px; 
            flex-wrap:wrap;
        }

        .quick-action-btn {
            display:inline-flex; 
            align-items:center; 
            gap:6px;
            padding:10px 20px;
            background:rgba(26,127,76,0.1);
            color:var(--primary);
            text-decoration:none;
            border-radius:50px;
            font-size:0.85rem; 
            font-weight:600;
            transition:var(--transition);
            border:1px solid rgba(26,127,76,0.2);
        }

        .quick-action-btn:hover {
            background:var(--primary); 
            color:white; 
            transform:translateY(-1px); 
            text-decoration:none;
        }

        @media (max-width:768px) {
            .dashboard-container { 
                padding:25px 20px; 
                max-height:98vh;
            }
            
            .dashboard-header h1 { 
                font-size:2rem; 
            }
            
            .stats-grid, .action-buttons { 
                grid-template-columns:1fr; 
                gap:15px; 
            }
            
            .owner-badge { 
                position:relative; 
                top:0; 
                right:0; 
                margin:0 auto 15px; 
                width:fit-content; 
            }
            
            .quick-actions { 
                flex-direction:column; 
                align-items:center; 
                gap:10px;
            }
            
            .quick-action-btn { 
                width:100%; 
                max-width:200px; 
                justify-content:center; 
            }
        }

        @media (max-width:480px) {
            body { 
                padding:10px; 
            }
            
            .dashboard-container { 
                padding:20px 15px; 
            }
            
            .dashboard-header h1 { 
                font-size:1.6rem; 
                flex-direction:column; 
                gap:8px; 
            }
            
            .stat-card { 
                padding:20px 15px; 
            }
            
            .stat-value { 
                font-size:1.8rem; 
            }
            
            .action-card { 
                padding:25px 15px; 
            }
            
            .action-btn { 
                padding:10px 20px; 
                font-size:0.85rem; 
            }
            
            .stat-icon, .action-icon {
                width:50px;
                height:50px;
                font-size:1.2rem;
            }
        }

        @media (max-height: 700px) {
            .dashboard-container {
                max-height: 98vh;
                padding: 25px 20px;
            }
            
            .stats-grid {
                gap: 15px;
            }
            
            .action-buttons {
                gap: 15px;
            }
            
            .stat-card, .action-card {
                padding: 20px 15px;
            }
        }
    </style>
</head>
<body>
<!-- Navbar -->
<div class="navbar">
    <h2>EV Charging Finder - Station</h2>
    <a href="evlogin.jsp"><i class="fas fa-sign-out-alt"></i> Logout</a>
</div>

<%
    int totalStations = 0, approvedStations = 0, pendingStations = 0;
    try {
        Connection con = Dbconnection.connect();
        PreparedStatement psTotal = con.prepareStatement("SELECT COUNT(*) FROM charging_stationt");
        ResultSet rsTotal = psTotal.executeQuery();
        if(rsTotal.next()) totalStations = rsTotal.getInt(1);

        PreparedStatement psActive = con.prepareStatement("SELECT COUNT(*) FROM charging_stationt WHERE status='Approved'");
        ResultSet rsActive = psActive.executeQuery();
        if(rsActive.next()) approvedStations = rsActive.getInt(1);

        PreparedStatement psPending = con.prepareStatement("SELECT COUNT(*) FROM charging_stationt WHERE status='Pending'");
        ResultSet rsPending = psPending.executeQuery();
        if(rsPending.next()) pendingStations = rsPending.getInt(1);
    } catch(Exception e) { 
        e.printStackTrace(); 
    }
%>

<div class="dashboard-container">
    <div class="dashboard-header">
        <h1><i class="fas fa-charging-station"></i> Station Owner Dashboard</h1>
        <p>Manage your EV charging stations efficiently</p>
        <div class="owner-badge"><i class="fas fa-user-check"></i> Station Owner Access</div>
    </div>

    <div class="stats-grid">
        <div class="stat-card total-stations">
            <div class="stat-icon"><i class="fas fa-charging-station"></i></div>
            <h3>Total Stations</h3>
            <h1><div class="stat-value"><%= totalStations %></div></h1>
            <div class="stat-label">Your Stations</div>
        </div>
        <div class="stat-card active-stations">
            <div class="stat-icon"><i class="fas fa-play-circle"></i></div>
            <h3>Active Stations</h3>
           <div class="stat-value"><%= approvedStations %></div>
            <div class="stat-label">Currently Active</div>
        </div>

        <div class="stat-card pending-stations">
            <div class="stat-icon"><i class="fas fa-clock"></i></div>
            <h3>Pending Approval</h3>
            <div class="stat-value"><%= pendingStations %></div>
            <div class="stat-label">Awaiting Approval</div>
        </div>

        <div class="stat-card revenue">
            <div class="stat-icon"><i class="fas fa-chart-line"></i></div>
            <h3>Monthly Revenue</h3>
            <div class="stat-value">₹<%= String.format("%.2f", 12500.75) %></div>
            <div class="stat-label">This Month</div>
        </div>
    </div>

    <div class="action-buttons">
        <div class="action-card add-station">
            <div class="action-icon"><i class="fas fa-plus-circle"></i></div>
            <h3>Add New Station</h3>
            <p>Register a new charging station to your network and start serving EV customers</p>
            <a href="addstation.jsp" class="action-btn"><i class="fas fa-plus"></i> Add Station</a>
        </div>

        <div class="action-card view-stations">
            <div class="action-icon"><i class="fas fa-list"></i></div>
            <h3>View Stations</h3>
            <p>Manage your existing charging stations, update information, and monitor performance</p>
            <a href="achargingstations.jsp" class="action-btn"><i class="fas fa-eye"></i> View Stations</a>
        </div>

        <div class="action-card analytics">
            <div class="action-icon"><i class="fas fa-chart-bar"></i></div>
            <h3>Analytics</h3>
            <p>View detailed analytics, usage patterns, and revenue reports for your stations</p>
            <a href="stationanalytics.jsp" class="action-btn"><i class="fas fa-chart-pie"></i> View Analytics</a>
        </div>
    </div>

   

</body>
</html>