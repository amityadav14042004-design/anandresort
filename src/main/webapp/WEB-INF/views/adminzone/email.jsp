<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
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
<!-- end of header -->
<div class="row">
<div class="col-sm-4"></div>
<div class="col-sm-4 text-center" style="background-color:brown; margin-top:5%;margin-bottom:5%;padding-bottom: 10px; ">
<h1 class="text-center">Send email</h1>

<%
String res="";
if(request.getAttribute("msg")!=null)
	res=request.getAttribute("msg").toString();
%>
<p class="text-center bg-light text-danger h5"><%=res %></p>

<form action="sendemail" method="post">
<input type="email" placeholder="send to"  name="sendto" class="form-control mt-3"/><br>
<input type="text" placeholder="subject of the email" name="subject" class="form-control" /><br>
<textarea rows="" cols="" placeholder="message of the email" name="message" class="form-control"></textarea><br>
<input type="submit "  value="send Email" class="btn btn-primary">
</form>
</div>
<div class="col-sm-4"></div>
</div>
<!-- start footer -->
<jsp:include page="../common/adminfooter.jsp"></jsp:include>
<!-- end footer -->
</div>
</body>
</html>