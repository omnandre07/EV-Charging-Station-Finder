<%@ page import="ev.Dbconnection" %>
<%@ page import="java.sql.*" %>
<%
String stationId = request.getParameter("stationId");
String newPower = request.getParameter("power");

try {
    Connection con = Dbconnection.connect();
    PreparedStatement ps = con.prepareStatement("UPDATE charging_stationt SET power=? WHERE id=?");
    ps.setString(1, newPower);
    ps.setString(2, stationId);
    int updated = ps.executeUpdate();
    if (updated > 0) {
        response.sendRedirect("evstationmain.jsp?stationId=" + stationId);
    } else {
        out.println("<p style='color:red;'>Failed to update power.</p>");
    }
    ps.close();
    con.close();
} catch(Exception e) {
    out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
    e.printStackTrace();
}
%>
>