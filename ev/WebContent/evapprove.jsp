<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="ev.Dbconnection" %>
<%@ page import="java.sql.*" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    try {
        Connection con = Dbconnection.connect();
        String sql = "UPDATE charging_stationt SET status='approved' WHERE id=?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, id);
        int updated = ps.executeUpdate();
        if (updated > 0) {
            response.sendRedirect("achargingstations.jsp?msg=Station+approved+successfully");
        } else {
            out.println("<p style='color:red;'>Update failed.</p>");
        }
    } catch(Exception e) {
        out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
        e.printStackTrace();
    }
%>
