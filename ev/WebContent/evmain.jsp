<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="ev.Dbconnection" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>EV Charging Station Finder</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
    /* CSS Variables for Consistent Theming */
    :root {
        --primary: #1a7f4c;
        --primary-dark: #0d6e3d;r
        --primary-light: #2ecc71;
        --secondary: #3498db;
        --accent: #f39c12;
        --light: #f8f9fa;
        --dark: #2c3e50;
        --gray: #95a5a6;
        --danger: #e74c3c;
        --success: #27ae60;
        --shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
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
        overflow-x: hidden;
    }

    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #1a7f4c 0%, #0d6e3d 100%);
        color: white;
        min-height: 100vh;
    }

    /* Navigation Bar */
    .navbar {
        background: rgba(0, 0, 0, 0.8);
        backdrop-filter: blur(10px);
        padding: 15px 5%;
        display: flex;
        justify-content: space-between;
        align-items: center;
        position: fixed;
        width: 100%;
        top: 0;
        z-index: 1000;
        border-bottom: 1px solid rgba(255, 255, 255, 0.1);
    }

    .logo {
        display: flex;
        align-items: center;
        gap: 10px;
        font-size: 1.5rem;
        font-weight: 700;
        color: white;
        text-decoration: none;
    }

    .logo i {
        color: var(--primary-light);
    }

    .nav-links {
        display: flex;
        gap: 20px;
    }

    .nav-link {
        color: white;
        text-decoration: none;
        padding: 8px 16px;
        border-radius: 20px;
        transition: var(--transition);
        font-weight: 500;
    }

    .nav-link:hover {
        background: rgba(255, 255, 255, 0.1);
    }

    /* Hero Section */
    .hero {
        height: 100vh;
        background: linear-gradient(rgba(0, 0, 0, 0.5), rgba(0, 0, 0, 0.7)), 
                    url('https://img.freepik.com/premium-photo/electric-vehicle-charging-station-ai-generated_547674-1600.jpg');
        background-size: cover;
        background-position: center;
        background-attachment: fixed;
        display: flex;
        flex-direction: column;
        justify-content: center;
        align-items: center;
        text-align: center;
        padding: 0 20px;
        position: relative;
    }

    .hero-content {
        max-width: 800px;
        z-index: 2;
    }

    .hero h1 {
        font-size: 3.5rem;
        margin-bottom: 20px;
        font-weight: 700;
        text-shadow: 2px 2px 8px rgba(0, 0, 0, 0.6);
        line-height: 1.2;
    }

    .hero p {
        font-size: 1.3rem;
        margin-bottom: 40px;
        opacity: 0.9;
        text-shadow: 1px 1px 4px rgba(0, 0, 0, 0.6);
    }

    .cta-buttons {
        display: flex;
        gap: 20px;
        justify-content: center;
        flex-wrap: wrap;
    }

    .btn {
        padding: 16px 32px;
        border: none;
        border-radius: 30px;
        font-size: 1.1rem;
        font-weight: 600;
        cursor: pointer;
        transition: var(--transition);
        text-decoration: none;
        display: inline-flex;
        align-items: center;
        gap: 10px;
        min-width: 200px;
        justify-content: center;
    }

    .btn-primary {
        background: linear-gradient(135deg, var(--primary), var(--primary-dark));
        color: white;
        box-shadow: 0 4px 15px rgba(26, 127, 76, 0.4);
    }

    .btn-primary:hover {
        transform: translateY(-3px);
        box-shadow: 0 8px 25px rgba(26, 127, 76, 0.6);
    }

    .btn-secondary {
        background: rgba(255, 255, 255, 0.1);
        backdrop-filter: blur(10px);
        color: white;
        border: 2px solid rgba(255, 255, 255, 0.3);
    }

    .btn-secondary:hover {
        background: rgba(255, 255, 255, 0.2);
        transform: translateY(-3px);
    }

    /* Search Section */
    .search-section {
        background: white;
        color: var(--dark);
        padding: 80px 20px;
        min-height: 100vh;
        display: flex;
        flex-direction: column;
        align-items: center;
    }

    .search-container {
        max-width: 1000px;
        width: 100%;
        text-align: center;
    }

    .search-header {
        margin-bottom: 50px;
    }

    .search-header h2 {
        font-size: 2.5rem;
        color: var(--dark);
        margin-bottom: 15px;
        font-weight: 700;
    }

    .search-header p {
        color: var(--gray);
        font-size: 1.1rem;
    }

    .search-form {
        background: var(--light);
        padding: 40px;
        border-radius: var(--radius);
        box-shadow: var(--shadow);
        margin-bottom: 40px;
    }

    .search-input {
        width: 100%;
        max-width: 600px;
        padding: 18px 25px;
        border: 2px solid #e1e5e9;
        border-radius: 50px;
        font-size: 1.1rem;
        margin-bottom: 20px;
        transition: var(--transition);
        outline: none;
    }

    .search-input:focus {
        border-color: var(--primary);
        box-shadow: 0 0 0 3px rgba(26, 127, 76, 0.1);
    }

    .search-btn {
        padding: 16px 40px;
        background: linear-gradient(135deg, var(--primary), var(--primary-dark));
        color: white;
        border: none;
        border-radius: 50px;
        font-size: 1.1rem;
        font-weight: 600;
        cursor: pointer;
        transition: var(--transition);
        box-shadow: 0 4px 15px rgba(26, 127, 76, 0.3);
        display: inline-flex;
        align-items: center;
        gap: 10px;
    }

    .search-btn:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 20px rgba(26, 127, 76, 0.4);
    }

    /* Results Table */
    .results-table {
        width: 100%;
        background: white;
        border-radius: var(--radius);
        overflow: hidden;
        box-shadow: var(--shadow);
        margin-top: 30px;
        display: none;
    }

    .results-table.active {
        display: table;
    }

    .results-table table {
        width: 100%;
        border-collapse: collapse;
    }

    .results-table th {
        background: linear-gradient(135deg, var(--primary), var(--primary-dark));
        color: white;
        padding: 18px 15px;
        text-align: left;
        font-weight: 600;
        font-size: 0.95rem;
    }

    .results-table td {
        padding: 15px;
        border-bottom: 1px solid #e1e5e9;
        color: var(--dark);
        font-size: 0.9rem;
    }

    .results-table tr:hover {
        background: #f8f9fa;
    }

    .results-table tr:last-child td {
        border-bottom: none;
    }

    .no-results {
        text-align: center;
        color: var(--danger);
        padding: 40px;
        font-size: 1.1rem;
        font-weight: 500;
        background: rgba(231, 76, 60, 0.1);
        border-radius: var(--radius);
        margin-top: 20px;
        display: none;
    }

    .no-results.active {
        display: block;
    }

    /* Responsive Design */
    @media (max-width: 768px) {
        .navbar {
            flex-direction: column;
            gap: 15px;
            padding: 15px;
        }

        .hero h1 {
            font-size: 2.5rem;
        }

        .hero p {
            font-size: 1.1rem;
        }

        .cta-buttons {
            flex-direction: column;
            align-items: center;
        }

        .btn {
            width: 100%;
            max-width: 300px;
        }

        .search-form {
            padding: 30px 20px;
        }

        .search-header h2 {
            font-size: 2rem;
        }

        .results-table {
            overflow-x: auto;
        }

        .results-table table {
            min-width: 800px;
        }
    }

    @media (max-width: 480px) {
        .hero h1 {
            font-size: 2rem;
        }

        .search-header h2 {
            font-size: 1.8rem;
        }

        .search-input {
            padding: 15px 20px;
            font-size: 1rem;
        }
    }
</style>
</head>
<body>

    <!-- Navigation Bar -->
    <nav class="navbar">
        <a href="#" class="logo">
            <i class="fas fa-charging-station"></i>
            <span>EV Charging Finder</span>
        </a>
        <div class="nav-links">
            <a href="#search" class="nav-link">Find Stations</a>
            <a href="evlogin.jsp" class="nav-link">Login</a>
            <a href="evregister.jsp" class="nav-link">Register</a>
        </div>
    </nav>

    <!-- Hero Section -->
    <section class="hero">
        <div class="hero-content">
            <h1>Find EV Charging Stations Near You</h1>
            <p>Discover the perfect charging solution for your electric vehicle with our comprehensive network of stations</p>
            <div class="cta-buttons">
                <a href="#search" class="btn btn-primary">
                    <i class="fas fa-search"></i>
                    <span>Find Stations Now</span>
                </a>
                <a href="evregister.jsp" class="btn btn-secondary">
                    <i class="fas fa-user-plus"></i>
                    <span>Join Us Now</span>
                </a>
            </div>
        </div>
    </section>

    <!-- Search Section -->
    <section id="search" class="search-section">
        <div class="search-container">
            <div class="search-header">
                <h2>Search Charging Stations</h2>
                <p>Find stations by name, city, taluka, or district</p>
            </div>

            <form class="search-form" method="get" action="">
                <input type="text" name="search" class="search-input" 
                       placeholder="Enter station name, city, taluka, or district..." 
                       value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>"
                       required>
                <button type="submit" class="search-btn">
                    <i class="fas fa-search"></i>
                    <span>Search Stations</span>
                </button>
            </form>

            <!-- Results will be displayed here -->
            <div id="results-container">
                <%
                Connection con = Dbconnection.connect();
                String search = request.getParameter("search");

                if (search != null && !search.trim().isEmpty()) {
                    try {
                        String sql = "SELECT * FROM charging_stationt WHERE station_name LIKE ? OR city LIKE ? OR taluka LIKE ? OR district LIKE ?";
                        
                        PreparedStatement pstmt = con.prepareStatement(sql);
                        String searchPattern = "%" + search + "%";
                        pstmt.setString(1, searchPattern);
                        pstmt.setString(2, searchPattern);
                        pstmt.setString(3, searchPattern);
                        pstmt.setString(4, searchPattern);
                        
                        ResultSet rs = pstmt.executeQuery();
                        boolean found = false;
                %>
                        <div class="results-table active">
                            <table>
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Station Name</th>
                                        <th>Address</th>
                                        <th>City</th>
                                        <th>Taluka</th>
                                        <th>District</th>
                                        <th>Open Time</th>
                                        <th>Close Time</th>
                                        <th>Mobile</th>
                                        <th>Power</th>
                                        <th>Status</th>
                                    </tr>
                                </thead>
                                <tbody>
                <%
                        while(rs.next()){ 
                            found = true;
                %> 
                            <tr>
                                <td><%= rs.getInt("id") %></td>
                                <td><%= rs.getString("station_name") %></td>
                                <td><%= rs.getString("address") %></td>
                                <td><%= rs.getString("city") %></td>
                                <td><%= rs.getString("taluka") %></td>
                                <td><%= rs.getString("district") %></td>
                                <td><%= rs.getString("open_time") %></td>
                                <td><%= rs.getString("close_time") %></td>
                                <td><%= rs.getString("mobile") %></td>
                                <td><%= rs.getString("power") %> kW</td>
                                <td>
                                    <span style="color: <%= "Available".equals(rs.getString("status")) ? "var(--success)" : "var(--danger)" %>;">
                                        <%= rs.getString("status") %>
                                    </span>
                                </td>
                            </tr>
                <% 
                        } 
                %>
                                </tbody>
                            </table>
                        </div>
                <% 
                        if (!found) {
                %>
                            <div class="no-results active">
                                <i class="fas fa-exclamation-circle" style="font-size: 2rem; margin-bottom: 15px;"></i>
                                <p>No charging stations found matching "<%= search %>"</p>
                                <p style="margin-top: 10px; font-size: 0.9rem; opacity: 0.8;">Try searching with different keywords</p>
                            </div>
                <%
                        }
                    } catch(Exception e) {
                %>
                        <div class="no-results active">
                            <i class="fas fa-exclamation-triangle" style="font-size: 2rem; margin-bottom: 15px;"></i>
                            <p>Error searching for stations: <%= e.getMessage() %></p>
                        </div>
                <%
                        e.printStackTrace();
                    } 
                }
                %>
            </div>
        </div>
    </section>

    <script>
        // Smooth scrolling for navigation links
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function (e) {
                e.preventDefault();
                const target = document.querySelector(this.getAttribute('href'));
                if (target) {
                    target.scrollIntoView({
                        behavior: 'smooth',
                        block: 'start'
                    });
                }
            });
        });

        // Add loading state to search form
        document.querySelector('.search-form').addEventListener('submit', function() {
            const btn = this.querySelector('.search-btn');
            btn.innerHTML = '<i class="fas fa-spinner fa-spin"></i><span>Searching...</span>';
            btn.disabled = true;
        });

        // Show/hide results based on search
        window.addEventListener('load', function() {
            const searchParam = new URLSearchParams(window.location.search).get('search');
            if (searchParam) {
                document.getElementById('search').scrollIntoView({
                    behavior: 'smooth'
                });
            }
        });
    </script>

</body>
</html>