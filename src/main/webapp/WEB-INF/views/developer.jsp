<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
<jsp:include page="common/common_links.jsp"></jsp:include>
<style>
    .box {
        background-image: linear-gradient(to right top, #110e10, #191417,
        #21191e, #291e24, #31232a, #3f2f35, #4e3b41, #5d474d, #766063, #8f7979, #a99491, #c3b0ab);
        padding: 20px;
        margin: 20px;
        border: 1px solid black;
        height: 500px;
        margin: 0px 0px 0px 0px;
        box-shadow: inset -5px -5px rgba(0, 0, 0, 0.5);
        border-radius: 25px;
        color: white;
        margin-left:450px;
    }

.feed
{
background-image: url('resources/images/familyroom.jpg');
background-size: cover;
}
       
</style>
</head>
<body>
<div class="row feed">
<jsp:include page="common/header.jsp"></jsp:include>
<div class="col-sm-2">
    <div class="col-sm-8 box " style="background-color:cadetblue; padding:20px; width:400px;">
        <h2 class="text-center text-decoration-underline"> Developer</h2>
        <hr />  
          <div class="row" style="min-height:100px;">
                <div class="col-sm-10" >
                    <img src="resources/images/amitphoto.jpg" style="border-radius:50px; margin-left: 130px; height:90px; width:90px;"/><br /><br />
                  <b> Name</b> : Amit yaduvanshi <br /><br />
                  <b>College Name</b> : MJPGP Kaushambi <br /><br />
                    <b>Email </b> :  amityaduvanshi2402@gmail.com <br /><br />
                    <b>Project Name </b> :  ANAND RESORT <br /><br />

                   <b>Description </b> : "beleive in yourself and everything is possible dont giveup" 
                  


                  
                </div>
            </div>
        
        </div>
   
    </div>
    </div>
    <jsp:include page="common/footer.jsp"></jsp:include>
    </body>
    </html>