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
.form-control
{
margin-top: 2%;
}
</style>
</head>
<body>
<div class="container-fluid">
<jsp:include page="common/header.jsp"></jsp:include>

<!-- login start -->
<div class="row">
<div class="col-sm-12" style=" padding-top:15px; padding-bottom:20px; ">
<div class="row">
<div class="col-sm-4"></div>
<div class="col-sm-4" style="background-color: brown; padding:10px;">
<form action="processlogin" method="post">
<h3 class="text-center" style="color:white;"> Admin Login</h3>
<hr style="height:5px; color:red; background-color:black;"/>

<input type="email" name="adminid" placeholder="admin id" class="form-control" />

<input type="password" name="password" placeholder="password" class="form-control" /><br>
<a href="#" style="text-decoration: none; margin-left: 250px; color:white;">Forget password?</a><br>
<center><input type="submit" value="login" class="btn btn-success mt-3 w-50" style="height:40px;" /></center>

<%
String res="";
if(request.getAttribute("msg")!=null)
	res=request.getAttribute("msg").toString();
%>
<p class="text-center bg-light text-success h5" style="margin:15px"><%=res %></p>

</form>
</div>
</form>
<div class="col-sm-4"></div>

</div>

</div>
</div>

<!-- login end -->
<jsp:include page="common/footer.jsp"></jsp:include>
</div>
</body>
</html>