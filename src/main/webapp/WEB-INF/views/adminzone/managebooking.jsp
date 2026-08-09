<%@page import="java.sql.ResultSet"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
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
<body>
<div class="container-fluid" style="background-color:skyblue;">
<!-- include header -->
<jsp:include page="../common/adminheader.jsp"></jsp:include>
<!-- end of header -->
<div class="row feed">

<div class="col-sm-12" style="padding-top:10px; padding-bottom:20px;">

<p style="color:red; font-size:25px;">${msg}</p>
<% ResultSet rs=(ResultSet)request.getAttribute("data");
int x=1;
%>
<h2 class="tect-center" style="color:red;"><center>Manage booking</center></h2>
<table class="tbl table table-striped table-hover " style="margin-left:5px; margin-right:5px;">
<tr>
<th style="background-color:navy;color:white">sno</th>
<th style="background-color:navy;color:white">Name</th>
<th style="background-color:navy;color:white">Mobile NO</th>
<th style="background-color:navy;color:white">Email</th>
<th style="background-color:navy;color:white">Adult</th>
<th style="background-color:navy;color:white">Address</th>
<th style="background-color:navy;color:white">Select room</th>
<th style="background-color:navy;color:white">price</th>
<th style="background-color:navy;color:white">Room type</th>
<th style="background-color:navy;color:white">Check in date</th>
<th style="background-color:navy;color:white">chacke out date</th>
<th style="background-color:navy;color:white">booking on date</th>
<th style="background-color:navy;color:white">booking_status</th>

</tr>
<%while (rs.next())
	{%>
<tr class="mainrow">
<td style="background-color:black;color:white"><%=x %></td>
<td style="background-color:black;color:white"><%=rs.getString("name") %></td>
<td style="background-color:black;color:white"><%=rs.getString("mobno") %></td>
<td style="background-color:black;color:white"><%=rs.getString("email") %></td>
<td style="background-color:black;color:white"><%=rs.getString("adult") %></td>
<td style="background-color:black;color:white"><%=rs.getString("address") %></td>
<td style="background-color:black;color:white"><%=rs.getString("selectroom") %></td>
<td style="background-color:black;color:white"><%=rs.getString("price") %></td>
<td style="background-color:black;color:white"><%=rs.getString("roomtype") %></td>
<td style="background-color:black;color:white"><%=rs.getString("checkindate") %></td>
<td style="background-color:black;color:white"><%=rs.getString("checkoutdate") %></td>
<td style="background-color:black;color:white"><%=rs.getString("bookingondate") %></td>
<td style="display:none; background-color:black;color:white""><%=rs.getString("booking_status") %></td>
<td style="background-color:black;color:white"><a href="updatebooking?ui=<%= rs.getInt("booking_id")%>">confirm booking status</a></td>
</tr>

<% x++;
} %>
</table>
</div>

</div>

<!-- start footer -->
<jsp:include page="../common/adminfooter.jsp"></jsp:include>
<!-- end footer -->

</div>
</body>
</html>