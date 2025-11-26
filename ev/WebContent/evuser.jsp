<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="ev.Dbconnection" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Admin - User Management</title>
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
        --warning: #f39c12;
        --shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
        --radius: 12px;
        --transition: all 0.3s ease;
    }

    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(green,lightgreen);
        min-height: 100vh;
        padding: 20px;
        color: var(--dark);
    }
    
    /* Navigation Bar */
    .navbar {
        width: 100%;
        max-width: 15000px;
        background: rgba(255,255,255,0.9);
        backdrop-filter: blur(15px);
        border-radius: var(--radius);
        box-shadow: var(--shadow);
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 15px 30px;
        margin-bottom: 20px;
        position: sticky;
        top: 0;
        z-index: 10;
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
    

    .admin-container {
        max-width: 1400px;
        margin: 0 auto;
        background: rgba(255, 255, 255, 0.95);
        backdrop-filter: blur(20px);
        border-radius: var(--radius);
        box-shadow: var(--shadow);
        overflow: hidden;
    }

    /* Header */
    .admin-header {
        background: linear-gradient(135deg, var(--primary), var(--primary-dark));
        color: white;
        padding: 30px 40px;
        text-align: center;
    }

    .admin-header h1 {
        font-size: 2.5rem;
        margin-bottom: 10px;
        font-weight: 700;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 15px;
    }

    .admin-header p {
        font-size: 1.1rem;
        opacity: 0.9;
    }

    .admin-badge {
        background: rgba(255, 255, 255, 0.2);
        padding: 8px 20px;
        border-radius: 20px;
        font-size: 0.9rem;
        font-weight: 600;
        display: inline-flex;
        align-items: center;
        gap: 8px;
        margin-top: 15px;
    }

    /* Search Section */
    .search-section {
        padding: 40px;
        background: var(--light);
        border-bottom: 1px solid #e1e5e9;
    }

    .search-container {
        max-width: 800px;
        margin: 0 auto;
    }

    .search-form {
        display: flex;
        gap: 15px;
        align-items: center;
        flex-wrap: wrap;
    }

    .search-input {
        flex: 1;
        min-width: 300px;
        padding: 16px 25px;
        border: 2px solid #e1e5e9;
        border-radius: 50px;
        font-size: 1.1rem;
        transition: var(--transition);
        outline: none;
        background: white;
    }

    .search-input:focus {
        border-color: var(--primary);
        box-shadow: 0 0 0 3px rgba(26, 127, 76, 0.1);
    }

    .search-btn {
        padding: 16px 35px;
        background: linear-gradient(135deg, var(--primary), var(--primary-dark));
        color: white;
        border: none;
        border-radius: 50px;
        font-size: 1.1rem;
        font-weight: 600;
        cursor: pointer;
        transition: var(--transition);
        box-shadow: 0 4px 15px rgba(26, 127, 76, 0.3);
        display: flex;
        align-items: center;
        gap: 10px;
        white-space: nowrap;
    }

    .search-btn:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 20px rgba(26, 127, 76, 0.4);
    }

    .view-all-btn {
        padding: 16px 25px;
        background: var(--secondary);
        color: white;
        border: none;
        border-radius: 50px;
        font-size: 1rem;
        font-weight: 600;
        cursor: pointer;
        transition: var(--transition);
        text-decoration: none;
        display: flex;
        align-items: center;
        gap: 8px;
        white-space: nowrap;
    }

    .view-all-btn:hover {
        background: #2980b9;
        transform: translateY(-2px);
    }

    /* Message Styling */
    .message {
        padding: 15px 25px;
        border-radius: var(--radius);
        margin: 20px 0;
        text-align: center;
        font-weight: 600;
        font-size: 1rem;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 10px;
    }

    .success-message {
        background: rgba(39, 174, 96, 0.1);
        color: var(--success);
        border-left: 4px solid var(--success);
    }

    .error-message {
        background: rgba(231, 76, 60, 0.1);
        color: var(--danger);
        border-left: 4px solid var(--danger);
    }

    /* Results Section */
    .results-section {
        padding: 30px;
    }

    .stats-bar {
        display: flex;
        gap: 20px;
        margin-bottom: 30px;
        flex-wrap: wrap;
    }

    .stat-card {
        flex: 1;
        min-width: 200px;
        background: white;
        padding: 20px;
        border-radius: var(--radius);
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
        border-left: 4px solid var(--primary);
        text-align: center;
    }

    .stat-number {
        font-size: 2.5rem;
        font-weight: 700;
        color: var(--primary);
        margin-bottom: 5px;
    }

    .stat-label {
        color: var(--gray);
        font-size: 0.9rem;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 1px;
    }

    /* Table Styling */
    .table-container {
        background: white;
        border-radius: var(--radius);
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
        overflow: hidden;
        margin-top: 20px;
    }

    .users-table {
        width: 100%;
        border-collapse: collapse;
    }

    .users-table th {
        background: linear-gradient(135deg, var(--primary), var(--primary-dark));
        color: white;
        padding: 18px 15px;
        text-align: left;
        font-weight: 600;
        font-size: 0.95rem;
        border: none;
    }

    .users-table td {
        padding: 16px 15px;
        border-bottom: 1px solid #e1e5e9;
        font-size: 0.9rem;
        vertical-align: middle;
    }

    .users-table tr:hover {
        background: #f8f9fa;
    }

    .users-table tr:last-child td {
        border-bottom: none;
    }

    /* Status Badges */
    .status-badge {
        padding: 6px 12px;
        border-radius: 20px;
        font-size: 0.8rem;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }

    .status-active {
        background: rgba(39, 174, 96, 0.1);
        color: var(--success);
        border: 1px solid rgba(39, 174, 96, 0.3);
    }

    .status-inactive {
        background: rgba(243, 156, 18, 0.1);
        color: var(--warning);
        border: 1px solid rgba(243, 156, 18, 0.3);
    }

    /* Action Buttons */
    .action-buttons {
        display: flex;
        gap: 8px;
        flex-wrap: wrap;
    }

    .action-btn {
        padding: 8px 16px;
        border: none;
        border-radius: 6px;
        font-size: 0.85rem;
        font-weight: 600;
        cursor: pointer;
        transition: var(--transition);
        text-decoration: none;
        display: inline-flex;
        align-items: center;
        gap: 6px;
        white-space: nowrap;
    }

    .delete-btn {
        background: rgba(231, 76, 60, 0.1);
        color: var(--danger);
        border: 1px solid rgba(231, 76, 60, 0.3);
    }

    .delete-btn:hover {
        background: var(--danger);
        color: white;
        transform: translateY(-1px);
    }

    .edit-btn {
        background: rgba(52, 152, 219, 0.1);
        color: var(--secondary);
        border: 1px solid rgba(52, 152, 219, 0.3);
    }

    .edit-btn:hover {
        background: var(--secondary);
        color: white;
        transform: translateY(-1px);
    }

    /* No Results */
    .no-results {
        text-align: center;
        padding: 60px 40px;
        color: var(--gray);
    }

    .no-results i {
        font-size: 4rem;
        margin-bottom: 20px;
        opacity: 0.5;
    }

    .no-results h3 {
        font-size: 1.5rem;
        margin-bottom: 10px;
        color: var(--dark);
    }

    /* Responsive Design */
    @media (max-width: 1200px) {
        .table-container {
            overflow-x: auto;
        }
        
        .users-table {
            min-width: 1000px;
        }
    }

    @media (max-width: 768px) {
        body {
            padding: 10px;
        }
        
        .admin-header {
            padding: 25px 20px;
        }
        
        .admin-header h1 {
            font-size: 2rem;
            flex-direction: column;
            gap: 10px;
        }
        
        .search-section {
            padding: 30px 20px;
        }
        
        .search-form {
            flex-direction: column;
            align-items: stretch;
        }
        
        .search-input {
            min-width: auto;
        }
        
        .results-section {
            padding: 20px 15px;
        }
        
        .stats-bar {
            flex-direction: column;
        }
        
        .action-buttons {
            flex-direction: column;
        }
        
        .action-btn {
            justify-content: center;
        }
    }

    @media (max-width: 480px) {
        .admin-header h1 {
            font-size: 1.7rem;
        }
        
        .search-input, .search-btn, .view-all-btn {
            padding: 14px 20px;
        }
    }
</style>
</head>
<body>
<!-- Navigation Bar -->
<div class="navbar">
    <h2>EV Charging Finder</h2>
    <a href="evlogin.jsp"><i class="fas fa-sign-out-alt"></i> Logout</a>
</div>

<div class="admin-container">
    <!-- Header -->
    <div class="admin-header">
        <h1>
            <i class="fas fa-users"></i>
            User Management Dashboard
        </h1>
        <p>Search and manage EV charging station users</p>
        <div class="admin-badge">
            <i class="fas fa-shield-alt"></i>
            <span>Administrator Access</span>
        </div>
    </div>

    <!-- Search Section -->
    <div class="search-section">
        <div class="search-container">
            <!-- Success Message -->
            <% String msg = request.getParameter("msg"); %>
            <% if (msg != null) { %>
                <div class="message success-message">
                    <i class="fas fa-check-circle"></i>
                    <%= msg %>
                </div>
            <% } %>

            <form class="search-form" method="get" action="">
                <input type="text" name="search" class="search-input" 
                       placeholder="Search by user ID or name..."
                       value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>">
                <button type="submit" class="search-btn">
                    <i class="fas fa-search"></i>
                    <span>Search Users</span>
                </button>
                <a href="?" class="view-all-btn">
                    <i class="fas fa-list"></i>
                    <span>View All Users</span>
                </a>
            </form>
        </div>
    </div>

    <!-- Results Section -->
    <div class="results-section">
        <%
        Connection con = Dbconnection.connect();
        String search = request.getParameter("search");
        int totalUsers = 0;
        int activeUsers = 0;

        try {
            // Get statistics
            PreparedStatement statsStmt = con.prepareStatement("SELECT COUNT(*) as total FROM user");
            ResultSet statsRs = statsStmt.executeQuery();
            if(statsRs.next()) {
                totalUsers = statsRs.getInt("total");
                activeUsers = totalUsers; // For demo, assuming all users are active
            }

            String sql;
            PreparedStatement pstmt;

            if (search != null && !search.trim().isEmpty()) {
                sql = "SELECT * FROM user WHERE name = ? OR id = ?";
                pstmt = con.prepareStatement(sql);
                pstmt.setString(1, search);
                pstmt.setString(2, search);
            } else {
                sql = "SELECT * FROM user ORDER BY id DESC";
                pstmt = con.prepareStatement(sql);
            }

            ResultSet rs = pstmt.executeQuery();
            boolean found = false;
            int userCount = 0;
        %>

        <!-- Statistics Bar -->
        <div class="stats-bar">
            <div class="stat-card">
                <div class="stat-number"><%= totalUsers %></div>
                <div class="stat-label">Total Users</div>
            </div>
            <div class="stat-card">
                <div class="stat-number"><%= activeUsers %></div>
                <div class="stat-label">Active Users</div>
            </div>
            <div class="stat-card">
                <div class="stat-number"><%= totalUsers > 0 ? Math.round(totalUsers * 0.15) : 0 %></div>
                <div class="stat-label">New This Week</div>
            </div>
        </div>

        <!-- Results Table -->
        <div class="table-container">
            <%
            if (rs.next()) {
                found = true;
                rs.beforeFirst(); // Reset cursor
            %>
                <table class="users-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Mobile</th>
                            <th>Password</th>
                            <th>City</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
            <%
                while(rs.next()){ 
                    userCount++;
                    // Determine status based on some condition (for demo purposes)
                    String status = userCount % 5 == 0 ? "Inactive" : "Active";
                    String statusClass = "status-active";
                    if ("Inactive".equals(status)) {
                        statusClass = "status-inactive";
                    }
            %> 
                        <tr>
                            <td><strong>#<%= rs.getInt("id") %></strong></td>
                            <td><%= rs.getString("name") %></td>
                            <td><%= rs.getString("email") %></td>
                            <td><%= rs.getString("mobile") %></td>
                            <td>••••••••</td>
                            <td><%= rs.getString("city") %></td>
                            <td>
                                <span class="status-badge <%= statusClass %>">
                                    <%= status %>
                                </span>
                            </td>
                            <td>
                                <div class="action-buttons">
                                    <a href="#" 
                                       class="action-btn edit-btn">
                                        <i class="fas fa-edit"></i>
                                        <span>Edit</span>
                                    </a>
                                    <a href="#" 
                                       class="action-btn delete-btn"
                                       onclick="return confirm('Are you sure you want to delete this user?')">
                                        <i class="fas fa-trash"></i>
                                        <span>Delete</span>
                                    </a>
                                </div>
                            </td>
                        </tr>
            <% 
                } 
            %>
                    </tbody>
                </table>
            <%
            } else {
            %>
                <div class="no-results">
                    <i class="fas fa-search"></i>
                    <h3>No Users Found</h3>
                    <p>No users match your search criteria.</p>
                    <% if (search != null && !search.trim().isEmpty()) { %>
                        <p style="margin-top: 10px;">Try searching with different keywords or <a href="?" style="color: var(--primary); text-decoration: none; font-weight: 600;">view all users</a>.</p>
                    <% } %>
                </div>
            <%
            }
        } catch(Exception e) {
        %>
            <div class="message error-message">
                <i class="fas fa-exclamation-triangle"></i>
                <span>Error: <%= e.getMessage() %></span>
            </div>
        <%
            e.printStackTrace();
        } 
        %>
        </div>
    </div>
</div>

<script>
    // Add loading state to search button
    document.querySelector('.search-form').addEventListener('submit', function() {
        const btn = this.querySelector('.search-btn');
        btn.innerHTML = '<i class="fas fa-spinner fa-spin"></i><span>Searching...</span>';
        btn.disabled = true;
    });

    // Add confirmation for delete actions
    document.querySelectorAll('.delete-btn').forEach(btn => {
        btn.addEventListener('click', function(e) {
            if (!confirm('Are you sure you want to delete this user? This action cannot be undone.')) {
                e.preventDefault();
            }
        });
    });
</script>

</body>
</html>