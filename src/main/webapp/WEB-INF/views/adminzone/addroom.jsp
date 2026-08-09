<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<jsp:include page="../common/common_links.jsp"></jsp:include>
<style type="text/css">
.form-control
{
margin-top:2%;
}
</style>
</head>
<body>
<div class="container-fluid" style="background-color:skyblue;">
<!-- include header -->
<jsp:include page="../common/adminheader.jsp"></jsp:include>
<!-- end of header -->
<div class="row" style="paddin-bottom:15px;">
<div class="col-sm-3"></div>
<div class="col-sm-6 mt-3" style="background-color:black; border:10px; padding:15px; min-height:400px; margin:20px;">
<h1 class="text-center " style="color:white;"><u>Add Room</u></h1>
<%
String message="";
if(request.getAttribute("msg")!=null)
{
	message=request.getAttribute("msg").toString();
}
%>
<p style="color:red; font-size:25px;"><%=message %></p>

<form action="addmyroom" method="post" enctype="multipart/form-data">
<div class="row">
<div class="col-sm-6">
<input type="number" placeholder="enter your price" class="form-control" name="price" >
</div>
<div class="col-sm-6">
<select class="form-control" name="status">
<option value="">--Room Availability</option>
<option value="yes">Yes</option>
<option value="no">No</option>

</select>
</div>
</div>

<div class="row">
<div class="col-sm-6">
<select class="form-control" name="roomtype">
<option value="">--Room type--</option>
                <option value="single">Single</option>
                <option value="double">Double</option>
                <option value="family">family</option>
                <option value="standard">standard</option>
                <option value="triplebed">triple bed</option>
                <option value="deluxe">deluxe</option>
                <option value="superdeluxe">superdeluxe</option>
</select>
</div>
<div class="col-sm-6">
<input type="text" placeholder="title of the room" name="title" class="form-control"/>
</div>
</div>
<div class="row">
<div class="col-sm-6">
<input type="file" name="roompic" class="form-control" />
</div>
<div class="col-sm-6">
<input type="number" placeholder="total rooms" name="totalrooms" class="form-control" />
</div>
</div>

<div class="row">
<div class="col-sm-6">
<select class="form-control" name="adult">
<option value="">--Are you Adult?</option>
<option value="yes">yes</option>
<option value="no">No</option>
</select>
</div>
<div class="col-sm-6">
<input type="number" placeholder="number of beds" name="beds"class="form-control" >
</div>
</div>

<div class="row">
<div class="col-sm-6">
<select class="form-control" name="bathroom">
<option value="">--Available bathroom--</option>
<option value="yes">Yes</option>
<option value="no">No</option>
</select>
</div>
<div class="col-sm-6">
<input type="text" placeholder="enter your specifications"  class="form-control" name="specifications" />
</div>
</div>

<div class="row">
<textarea rows="" cols="" placeholder="Description of rooms" class="form-control" name="description"></textarea>
</div>
<div class="row mt-3">
<div class="col-sm-12 text-center">
<input type="submit" value="add room" class="btn btn-success w-50" />
</div>
</div>
</form>
</div>
<div class="col-sm-3"></div>
</div>
<!-- start footer -->
<jsp:include page="../common/adminfooter.jsp"></jsp:include>
<!-- end footer -->

</div>

</body>
</html>