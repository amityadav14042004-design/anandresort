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
</head>
<body>
<div class="container-fluid" style="background-color:skyblue;">
<!-- include header -->
<jsp:include page="../common/adminheader.jsp"></jsp:include>
<style>
.feed
{
background-image: url('resources/images/familyroom.jpg');
background-size: cover;
}
</style>

<!-- end of header -->

<div class="row feed" style="min-height:500px;">
<div class="col-sm-1"></div>
<div class="col-sm-10">
<%
ResultSet rs=(ResultSet)request.getAttribute("enquiry");
%>
<p class="text-center h4 text-info" style=" margin:15px; color:red;"><center><h2 style="color:white;"><u>Manage Enquiry</u></h2></center></p>
<table class="tbl table table-striped  " style="margin-top:30px; margin-bottom:30px;">
<tr>
<th style="background-color:navy; color:white;">Enquiryid</th>
<th style="background-color:navy; color:white;"> name</th>
<th style="background-color:navy; color:white;">emailid</th>
<th style="background-color:navy; color:white;">mobile number</th>
<th style="background-color:navy; color:white;">message</th>
<th style="background-color:navy; color:white;">date & time</th>
</tr>
<%
  while(rs.next())
  {%>
  <tr>
  <td style="background-color:black;color:white"><%=rs.getInt("enquiryid") %></td>
  <td style="background-color:black;color:white"><%=rs.getString("name") %></td>
  <td style="background-color:black;color:white"><%=rs.getString("emailid") %></td>
  <td style="background-color:black;color:white"><%=rs.getString("mobileno") %></td>
  <td style="background-color:black;color:white"><%=rs.getString("message") %></td>
  <td style="background-color:black;color:white"><%=rs.getString("enquiry_dt") %></td>
  </tr>
	<%
  }
	%>  
  
</table>

</div>

</div>
<!-- start footer -->
<jsp:include page="../common/adminfooter.jsp"></jsp:include>
<!-- end footer -->
</div>
</body>
</html>