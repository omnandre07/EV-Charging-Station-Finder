<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="ev.Dbconnection" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<form action="evdelete.jsp">
<% 
Connection con=Dbconnection.connect();
String rid=request.getParameter("id");
try{
PreparedStatement pstmt=con.prepareStatement("delete from charging_stationt where id=?");
pstmt.setString(1,rid);
int i=pstmt.executeUpdate();
if(i>0){
	response.sendRedirect("achargingstations.jsp?msg=Station+approved+successfully");
}
}
catch(Exception e){
	e.printStackTrace();

}
%>
</form>
</body>
</html>
