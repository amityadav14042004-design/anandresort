<%@page import="com.google.protobuf.Message"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">

<jsp:include page="common/common_links.jsp"></jsp:include>
<head>
    <title>Room Booking</title>
</head>
</head>
<body>
<div class="container-fluid">
<jsp:include page="common/header.jsp"></jsp:include>
<div class="col-sm-12"><center><h2 style="colr:red; margin-top:20px; ">Booking form</h2></center></div>
<div class="row" style="background-color:skyblue; background-size:cover; margin-top:0px; min-height:30px;">
<div class="col-sm-3"></div>
<div class="col-sm-6" style="background-color:white;">
         <%
            String message="";
            if(request.getAttribute("msg")!=null)
         {
        	  message=request.getAttribute("msg").toString();
         }
         %>
         
         <p><%=message %></p>
       
        <form action="booking" method="post" style="background-color:skyblue; background-size:cover; margin-top:0px;">
         &emsp; Name <input type="text" name="Name" placeholder="Enter your name"class="form-control"/><br>
         &emsp;phone <input type="number" name="mobno" placeholder="Enter your Mobile number"class="form-control"/><br>
        &emsp;Email  <input type="email" name="email" placeholder="Enter your emailId"class="form-control"/><br>
       &emsp; adult: <input type="text" name="adult" placeholder="are you adult??"class="form-control"/><br>
         &emsp;Address <textarea rows="3" class="form-control" name="address" placeholder="Address"></textarea><br>
         &emsp;Select Room: <input type="text" name="selectroom" placeholder="Select room"class="form-control"/><br>

         &emsp;Price: <input type="number" name="price" placeholder="Enter your price"class="form-control"/><br>
        &emsp; room type: 
        <select id="roomtype" name="roomtype" class="form-control">
                <option value="single">Single</option>
                <option value="double">Double</option>
                <option value="family">family</option>
                <option value="standard">standard</option>
                <option value="triplebed">triple bed</option>
                <option value="deluxe">deluxe</option>
                <option value="superdeluxe">superdeluxe</option>
            </select>
        <br/><br>
        <input type="hidden" name="ri"value="<%=request.getParameter("bi") %>"/>
         &emsp;Check-in Date: <input type="date" name="checkin" placeholder="dd-mm-yyyy"class="form-control" required/><br>
         &emsp;Check-out Date: <input type="date" name="checkout" placeholder="dd-mm-yyyy"class="form-control" required/><br> 
        
        <center> 
        
        <button type="submit"   style="font-size:30px; margin-bottom: 30px;" class="btn btn-success ">book now</button></center>
        </form>
       
        
       
       
        
        </div>
       <div class="col-sm-3"></div>
    </div>
    </div>
   



<jsp:include page="common/footer.jsp"></jsp:include>


</body>
</html>



<body>
    
</body>
</html>