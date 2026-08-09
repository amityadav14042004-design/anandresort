<%@page import="java.sql.ResultSet"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>notification page</title>
<jsp:include page="../common/common_links.jsp"></jsp:include>

</head>
<body>
<div class="container-fluid" style="background-color:skyblue;">
<!-- include header -->
<jsp:include page="../common/adminheader.jsp"></jsp:include>
<!-- end of header -->
<div class="row" >
<div class="col-sm-4"></div>
<div class="col-sm-4">
<div class="row" style="background-color: brown; padding:10px; margin-top:15px;">
<h1 class="text-center" style="color:red;" > Notification</h1>
 <%
            String message="";
 ResultSet rs=(ResultSet)request.getAttribute("data");
 int x=1;
 
            if(request.getAttribute("msg")!=null)
         {
        	  message=request.getAttribute("msg").toString();
         }
         %>
         
         <p><%=message %></p>
       

<form action="addnotification" method="post">
<textarea rows="" cols="" class="form-control" name="notificationmsg" placeholder="Add nitification message"></textarea>
<center><input type="submit" value="add notification" class="btn btn-success mt-3" /></center>
</form>
</div>
<table class="table table-striped mt-3" style="background-color:white;">
<tr>
<th>sno.</th>
<th>Message</th>
<th>Added on</th>
<th>Delete</th>
</tr>
<%
while(rs.next())
{
%>


<tr>
<td><%=x %></td>
<td><%=rs.getString("notimsg") %></td>
<td><%=rs.getString("addedon") %></td>
<td><a href="deletenoti?ni=<%= rs.getInt("id") %>">Delete</a></td>
</tr>
<%
x++;
}
%>
</table>


</div>
<div class="col-sm-4"></div>
</div>

<!-- start footer -->
<jsp:include page="../common/adminfooter.jsp"></jsp:include>
<!-- end footer -->

</div>
</body>
</html>