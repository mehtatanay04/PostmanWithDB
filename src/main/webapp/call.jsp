<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="com.java.db.DbConnection"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
String un=request.getParameter("un");
String pwd=request.getParameter("pwd");

try
{
Connection connection=DbConnection.getConnection();
System.out.println("1");
Statement statement=connection.createStatement();
System.out.println("2");
ResultSet set=statement.executeQuery("select * from user");
System.out.println("3");
int flag=11;
System.out.println("flag="+flag+" un="+un);
while(set.next())
{
if(un.equals(set.getString(2)) && pwd.equals(set.getString(3)) )
{
 flag=12;
}
}
System.out.println("flag="+flag);
if(flag==12)
{
	response.sendRedirect("Welcome.jsp");
}
else
{
	response.sendRedirect("index.html");
}
}
catch(Exception e)
{
	out.println(e);
}











%>









</body>
</html>