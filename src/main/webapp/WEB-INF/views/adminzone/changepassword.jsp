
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
.form-control
{
margin-top:2%;
}
</style>
</head>
<body>
<div class="container-fluid" style="background-color:skyblue;">
<jsp:include page="../common/adminheader.jsp"></jsp:include>
<!-- start change password -->
<div class="row" style="min-height:700px;">
<div class=" col-sm-4"></div>
<div class=" col-sm-4 text-center text-light" style="background-color:chocolate ; padding:2%; border-radius:10px; max-height:350px;margin:20px;">
<h1 style="color:black;"><u><b><i>Change Password</i></b></u></h1><br>
<form action="updatepassword" method="post">
<input type="password" placeholder="enter your old password" class="form-control" name="curpass" />
<input type="password" placeholder="enter your new password" class="form-control" name="newpass" />
<input type="password" placeholder="Re-enter your new password" class="form-control" name="confpass" />
<input type="submit" value="change password" class="btn btn-success w-50 mt-3" />
</form>
<%
String res="";
if(request.getAttribute("msg")!=null)
	res=request.getAttribute("msg").toString();
%>
<p class="text-center bg-light text-success h5" style="margin:15px"><%=res %></p>

</div>
<div class=" col-sm-4">

</div>

</div>
<!-- end change password -->
<jsp:include page="../common/adminfooter.jsp"></jsp:include>
</div>
</body>
</html>