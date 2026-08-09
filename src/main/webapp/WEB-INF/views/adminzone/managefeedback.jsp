<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page import="java.sql.ResultSet"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<jsp:include page="../common/common_links.jsp"></jsp:include>
<style>
.feed
{
background-image: url('resources/images/familyroom.jpg');
background-size: cover;
}
</style>
</head>
<body bgcolor="skyblue"> 
<div class="container-fluid">
<!-- include header -->
<jsp:include page="../common/adminheader.jsp"></jsp:include>
<!-- end of header -->
<div class="row feed">
<div class="col-sm-2"></div>
<div class="col-sm-8" style="min-height:400px; margin:20px;">
<%
ResultSet rs=(ResultSet)request.getAttribute("data");
%>
<h2 class="tect-center" style="color:red;"><center>Manage Feedback</center></h2>
<table class="tbl table table-striped table-hover " style="margin-top: 30px; margin-bottom: 30px;">
<tr>
<th style="background-color:navy;color:white">s no.</th>
<th style="background-color:navy;color:white">name</th>
<th style="background-color:navy;color:white">mobno</th>
<th style="background-color:navy;color:white">email</th>
<th style="background-color:navy;color:white">address</th>
<th style="background-color:navy;color:white">feedbackmsg</th>
</tr>
<tr>
<%
int x=1;
while(rs.next())
{
%>
<tr>
<td style="background-color:black;color:white">
<%=x %>
</td>
<td style="background-color:black;color:white">
<%=rs.getString("name")%>
</td>
<td style="background-color:black;color:white">
<%=rs.getString("mobno")%>
</td>
<td style="background-color:black;color:white">
<%=rs.getString("email")%>
</td>
<td style="background-color:black;color:white">
<%=rs.getString("address")%>
</td>
<td style="background-color:black;color:white">
<%=rs.getString("feedbackmsg")%>
</td>
</tr>
<%x++; %>
<%
}%>


</table>

</div>
<div class="col-sm-2"></div>
</div>
<jsp:include page="../common/adminfooter.jsp"></jsp:include>
</div>

</body>
</html>