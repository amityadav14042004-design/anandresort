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
margin-top:15px;
margin-bottom:10px;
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
<div class="col-sm-6 mt-3" style="background-color:brown; border:10px; padding:15px; min-height:400px; margin:20px;">
<h1 class="text-center " style="color:black;"><u><b><i>Add gallery<i></i><b></b></u></h1>
<%
String s="";
if(request.getAttribute("msg")!=null)
{
     s=request.getAttribute("msg").toString();
}
%>
<p style="color:red; font-size:25px;"><%=s %></p>

<form action="savegallery" method="post" enctype="multipart/form-data">
<div class="row">
<div class="col-sm-12">
<input type="text" placeholder="title of the room" name="title" class="form-control"/>
</div>
<div>
<div class="col-sm-12">
Gallery Image <input type="file" name="gallerypic" class="form-control" value="gallery image" /><br>

</div>
</div>
<div class="row">
<div class="col-sm-12 text-center">
<input type="submit" value="add image" class="btn btn-success w-50" />
</div>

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