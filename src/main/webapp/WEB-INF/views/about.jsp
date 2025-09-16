<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<p>This is About page</p>
<% 
String user=(String)request.getAttribute("name");
String userr=(String)request.getAttribute("Address");
String users=(String)request.getAttribute("Email");
Integer use=(Integer)request.getAttribute("phoneNo");
String u=(String)request.getAttribute("Username");
String s=(String)request.getAttribute("password");
%>
<%=user%><br><br>
<%=userr %><br><br>
<%=users %><br><br>
<%=use %><br><br>
<%=u %><br><br>
<%=s %><br><br>
</body>
</html>