<%@page import="java.sql.ResultSet"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<jsp:include page="common/common_links.jsp"></jsp:include>
<style>
.feed
{
background-image: url('resources/images/familyroom.jpg');
background-size: cover;
}
</style>
</head>
<body>
<div class="container-fluid">
<jsp:include page="common/header.jsp"></jsp:include>
<div class="row feed" style="padding-bottom:15px;">
<div class="col-sm-1"></div>
<div class="col-sm-10">
<h2 class="text-center mt-3"style="color:white;">All Rooms</h2>
<div class="table-responsive">
<%
ResultSet rs=(ResultSet)request.getAttribute("data");
%>

<table class="table table-striped" style="background-color:white;">
<tr>
<th>Room type</th>
<th>title</th>
<th>room pic</th>
<th>total rooms</th>
<th>price</th>
<th>Beds</th>
<th>Bathroom</th>
<th>Specifications</th>
<th>description</th>
<th>booking</th>
</tr>

<%
while(rs.next())
{
%>
<tr>
<td><%=rs.getString("roomtype") %></td>
<td><%=rs.getString("title") %></td>
<td>
<img src="resources/userpics/<%=rs.getString("roompic") %>" height="35px" width="35px" style="border-radius: 50%"/></td>
<td><%=rs.getString("totalrooms") %></td>
<td><%=rs.getString("price") %></td>
<td><%=rs.getString("bed") %></td>
<td><%=rs.getString("bathroom") %></td>
<td><%=rs.getString("specification") %></td>
<td><%=rs.getString("description") %></td>
<td><a href="bookingform?bi=<%=rs.getString("roomid") %>">Book Now</a></td>
</tr>
<%
}
%>
</table>
</div>
</div>
<div class="col-sm-1"></div>
</div>
</div>
</body>
<jsp:include page="common/footer.jsp"></jsp:include>
</html>