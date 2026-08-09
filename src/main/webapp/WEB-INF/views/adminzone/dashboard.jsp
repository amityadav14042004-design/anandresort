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
<div class="col-sm-12 m-0 p-0">
<!-- dashboard start -->
<div class="row" style="background-color:skyblue;padding-top:15px;padding-bottom:15px;">
<div class="col-sm-1"></div>
<div class="col-sm-10">
<div class="row">
<div class="col-sm-4 d-flex justify-content-center text-center" style="padding: 1%; ">
<div class="card" style="width: 18rem; background-color:lime;">
<i class="bi bi-house-add-fill" style="font-size:60px;  color:red;"></i>
  <div class="card-body">
    <p class="card-text">
    <a href="dashboard" style="text-decoration: none;font-size:30px; font-weight: 600; color:white;">Home</a>
    </p>
  </div>
</div>
</div>
<div class="col-sm-4 d-flex justify-content-center text-center" style="padding: 1%;">
<div class="card" style="width: 18rem; background-color: orange;">
<i class="bi bi-image-fill" style="font-size:60px; color:white;"></i>
  <div class="card-body">
    <p class="card-text">
    <a href="addgallery" style="text-decoration: none;font-size:30px; font-weight: 600;">add gallery</a>
    </p>
  </div>
</div>
</div>
<div class="col-sm-4 d-flex justify-content-center text-center" style="padding: 1%;">
<div class="card" style="width: 18rem; ">
<i class="bi bi-cloud-plus-fill" style="font-size:60px;color:red; "></i>
  <div class="card-body">
    <p class="card-text">
    <a href="logout" style="text-decoration: none;font-size:30px; font-weight: 600; color:red;">Log Out</a>
    </p>
  </div>
</div>
</div>
</div>


<div class="row">
<div class="col-sm-4 d-flex justify-content-center text-center" style="padding: 1%;">
<div class="card" style="width: 18rem; background-color:cyan;">
<i class="bi bi-plus-square-fill" style="font-size:60px;  color:white;"></i>
  <div class="card-body">
    <p class="card-text">
    <a href="addroom" style="text-decoration: none;font-size:30px; font-weight: 600; color:white;">add room</a>
    </p>
  </div>
</div>
</div>
<div class="col-sm-4 d-flex justify-content-center text-center" style="padding: 1%;">
<div class="card" style="width: 18rem; background-color:yellow;">
<i class="bi bi-bag-plus-fill" style="font-size:60px; color:white;"></i>
  <div class="card-body">
    <p class="card-text">
    <a href="managebooking" style="text-decoration: none;font-size:30px; font-weight: 600; color:white;">Manage booking</a>
    </p>
  </div>
</div>
</div>
<div class="col-sm-4 d-flex justify-content-center text-center" style="padding: 1%;">
<div class="card" style="width: 18rem; background-color:pink;">
<i class="bi bi-chat-left-heart-fill" style="font-size:60px;  color:white;"></i>
  <div class="card-body">
    <p class="card-text">
    <a href="managefeedback" style="text-decoration: none;font-size:30px; font-weight: 600; color:white;">Manage feedback</a>
    </p>
  </div>
</div>
</div>
</div>


<div class="row">
<div class="col-sm-4 d-flex justify-content-center text-center" style="padding: 1%;">
<div class="card" style="width: 18rem; background-color:blue;">
<i class="bi bi-bell-slash-fill" style="font-size:60px;  color:red;"></i>
  <div class="card-body">
    <p class="card-text">
    <a href="notification" style="text-decoration: none;font-size:30px; font-weight: 600; color:white;">Notification</a>
    </p>
  </div>
</div>
</div>
<div class="col-sm-4 d-flex justify-content-center text-center" style="padding: 1%;">
<div class="card" style="width: 18rem; background-color:brown;">
<i class="bi bi-bag-dash-fill" style="font-size:60px;  color:red;"></i>
  <div class="card-body">
    <p class="card-text">
    <a href="manageEnquiry" style="text-decoration: none;font-size:30px; font-weight: 600; color:white;">Manage Enquiery</a>
    </p>
  </div>
</div>
</div>

<div class="col-sm-4 d-flex justify-content-center text-center" style="padding: 1%;">
<div class="card" style="width: 18rem; background-color:chocolate;">
<i class="bi bi-pencil-square" style="font-size:60px;  color:red;"></i>
  <div class="card-body">
    <p class="card-text">
    <a href="changepassword" style="text-decoration: none;font-size:30px; font-weight: 600; color:white;">Change Password</a>
    </p>
  </div>
</div>
</div>
</div>




</div>
<div class="col-sm-1"></div>
</div>

<!-- dashboard end -->
</div>
</div>

<!-- start footer -->
<jsp:include page="../common/adminfooter.jsp"></jsp:include>
<!-- end footer -->
</div>
</body>
</html>