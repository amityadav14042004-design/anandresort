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
.saveSugg
{
margin-top:20px;
margin-bottom:30px;
}

.feed
{
background-image: url('resources/images/familyroom.jpg');
background-size: cover;
}
</style>
<script>
$(document).ready(function(){
	$("#ImgRefresh").click(function(){
		$.get("captchagenerator" ,null,function(){
			$("#ImgCaptcha").attr("src","captchagenerator");
		})
	});
});
</script>

</head>
<body>
<div class="container-fluid">
<jsp:include page="common/header.jsp"></jsp:include>
<!-- Start main div -->
<div class="row feed">
<div class="col-sm-12" style="background-image:url(resources/images/standardroom.jpg);">
<p class="text-center"><h2 style="color:black;margin-top:35;"><center>Feedback form</center></h2></p>
<div class="row m-0 p-0">
<div class="col-sm-3"></div>
<div class="col-sm-6 suggform" style="background-color: #76d7c4;padding:20px;margin:15px;">
<%
String message="";
if(request.getAttribute("msg")!=null)
	message=request.getAttribute("msg").toString();
%>
<p class="text-center bg-primary text-white h3"><%=message %></p>
<form action="saveSugg" method="post">
<input type="text" name="Name" placeholder="Enter your name"class="form-control"/><br/><br>
<input type="number" name="mobno" placeholder="Enter your Mobile number"class="form-control"/><br/><br>
<input type="email" name="email" placeholder="Enter your emailId"class="form-control"/><br/><br>
<textarea rows="3" class="form-control" name="address" placeholder="Address"></textarea><br/>
<textarea rows="5" name="feedbackmsg" placeholder="Give your feedback in detail.." class="form-control"></textarea><br/>

<div class="row">
<div class="col-sm-6">
<span class="form-control">
Captcha Code:<img src="captchagenerator" id="ImgCaptcha" width="140px" height="30px"/>
<img src="<c:url value="/resources/images/refresh.png"/>"id="ImgRefresh" width="30px"height="30px" title="Refresh Code" style="cursor:pointer;"/>
</span>
</div>
<div class="col-sm-6">
<input type="text" name="CaptchaCode" placeholder="Type Captcha code here"class="form-control"/>
</div>
</div>
<br/>
<center>
<input type="submit" name="btn"  style="background-color:cyan;" value="send feedback">
</center>
</form>

</div>


</div>
</div>


<!-- End main div -->
<jsp:include page="common/footer.jsp"></jsp:include>
</div>
</body>
</html>