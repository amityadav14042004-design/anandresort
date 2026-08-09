<%@page import="java.sql.ResultSet"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Welcome to Anand Resort</title>
<%@ taglib prefix ="c" uri ="http://java.sun.com/jsp/jstl/core"%>
<jsp:include page="common/common_links.jsp"></jsp:include>
</head>
<body>

<div class="container-fluid">

<jsp:include page="common/header.jsp"></jsp:include>
<!-- start main div -->
<div class="row main">
<div class="col-sm-12">

<!-- Start News section -->
<div class="row news" style="background-color:#2471a3;">
<div class="col-sm-12" style="color:white;">
<%
ResultSet rs=null;
int x=1;
if(request.getAttribute("noti")!=null)
{
	rs=(ResultSet)request.getAttribute("noti");
}
%>
<marquee direction="left" onmouseover="stop()" onmouseout="strat()" scrollamount="15">
<%
while(rs.next())
{
%>
<i class="bi bi-bullseye"></i> <%=rs.getString("notimsg") %>
<%
if(x==1)
{
	
%>
<img src="<c:url value="/resources/images/resortlogo.png"/>" width="40px" height="35px"/>
<%
    x++;
  }
}
%>
</marquee>
</div>
</div>
<!-- End News Section -->

<!-- Start Slider -->
<div class="row slider">
<div class="col-sm-12 m-0 p-0">

<div id="carouselExampleIndicators" class="carousel slide" data-bs-ride="carousel">
  <div class="carousel-indicators">
    <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="0" class="active" aria-current="true" aria-label="Slide 1"></button>
    <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="1" aria-label="Slide 2"></button>
    <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="2" aria-label="Slide 3"></button>
     <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="3" aria-label="Slide 4"></button>
      <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="4" aria-label="Slide 5"></button>
      <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="5" aria-label="Slide 6"></button>
      <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="6" aria-label="Slide 7"></button>
      
  </div>
  <div class="carousel-inner">
    <div class="carousel-item active">
      <img src="<c:url value="/resources/images/building3.jpg"/>" class="d-block w-100" alt="..." height="600px" >
     <div class="carousel-caption d-none d-md-block">
        <h1 style="font-size:40px;font-style:italic;"><u>Our building</u></h1>
        <h4>night wiew of our anand resort chitrakoot.</h4>
      </div>
    </div>
    <div class="carousel-item">
      <img src="<c:url value="/resources/images/resort3.jpg"/>" class="d-block w-100" alt="..." height="600px">
         <div class="carousel-caption d-none d-md-block">
        <h1 style="font-size:40px;font-style:italic;"><u>Lobby</u></h1>
        <h6>Our hotel lobby is the large, open area at the entrance of a hotel where guests can check in and out, ask questions, and wait for transportation. It's often the first thing guests see when they arrive at a hotel, and 
        it can have a big impact on their overall experience. </h6>
      </div>
    </div>
    <div class="carousel-item">
      <img src="<c:url value="/resources/images/familyroom.jpg"/>" class="d-block w-100" alt="..." height="600px">
         <div class="carousel-caption d-none d-md-block">
        <h1 style="font-size:40px;font-style:italic;"><u>Our third floor view </u></h1>
        <h6>our anand resort chitrakoot provides a Third Floor in india, here is a modern take on a traditional hotel lobby restaurant and bar. It's a vibrant space 
        for locals and travelers to gather, with a restaurant, lounge, and terrace:</h6>
      </div>
    </div>
    <div class="carousel-item">
      <img src="<c:url value="/resources/images/hotel3.jpg"/>" class="d-block w-100" alt="..." height="600px">
         <div class="carousel-caption d-none d-md-block">
        <h1 style="font-size:40px;font-style:italic;"><u>Hotel Room</u></h1>
        <h6>Here we provides different types of hotel rooms:
Standard room
A room with a bedroom and a separate bathroom area, often marketed by the type of sleeping arrangement, such as a king room, queen room, or double room
Quadruple room
A larger room that can accommodate four guests, which may be arranged with two double beds, one double bed and two singles, or four single beds
Presidential suite
A luxurious and spacious suite with special amenities, such as multiple bedrooms and bathrooms, and often located on the top floor 
        </h6>
      </div>
    </div>
    <div class="carousel-item">
      <img src="<c:url value="/resources/images/jaimala2.jpg"/>" class="d-block w-100" alt="..." height="600px">
         <div class="carousel-caption d-none d-md-block">
        <h1 style="font-size:40px;font-style:italic; color:yellow;"><u>Jaimala Stage</u></h1>
        <H6> ANAND RESORT provides A Jaimala stage is a key element in Indian weddings, symbolizing the union of the bride and groom. Preparing for this stage involves several steps.
        The Jaimala Ceremony is truly a symbol of love and strong bond. The best wedding planners are the connoisseurs of creativity and amazing ideas.
        </H6>
      </div>
    </div>
    <div class="carousel-item">
      <img src="<c:url value="/resources/images/kitchen.jpg"/>" class="d-block w-100" alt="..." height="600px">
         <div class="carousel-caption d-none d-md-block">
        <h1 style="font-size:40px;font-style:italic;"><u>Our Kitchen</u></h1>
        <h6>A hotel kitchen is a complex food service operation that can handle a variety of needs, including room service, breakfast, all-day dining, 
        and more. Here are some things to know about hotel kitchens:</h6>
      </div>
    </div>
    <div class="carousel-item">
      <img src="<c:url value="/resources/images/resort4.jpg"/>" class="d-block w-100" alt="..." height="600px">
         <div class="carousel-caption d-none d-md-block">
        <h1 style="font-size:40px;font-style:italic;"><u>Our Hotel</u></h1>
        <p>our hotel is a commercial establishment that offers lodging and other services to travelers and tourists. Some things to consider when describing a hotel include:
Room descriptions
Keep descriptions short and to the point, and consider every word to make sure it's useful. For example, you can describe the views, seating area, storage, and amenities of each room.
Hotel features
Some hotels offer services like room service, laundry, and concierge.
Hotel type
There are many types of hotels, including convention hotels, boutique hotels, and extended-stay hotels.
Hotel location
Some hotels are located in beautiful settings, such as near a volcano or surrounded by gardens. </p>
      </div>
    </div>
  </div>
  <button class="carousel-control-prev" type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide="prev">
    <span class="carousel-control-prev-icon" aria-hidden="true"></span>
    <span class="visually-hidden">Previous</span>
  </button>
  <button class="carousel-control-next" type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide="next">
    <span class="carousel-control-next-icon" aria-hidden="true"></span>
    <span class="visually-hidden">Next</span>
  </button>
</div>

</div>
</div>
<!-- End Slider -->



<!-- start our services content -->
<div class="row content" style="min-height: 100px;">
	<div class="col-sm-6 m-0 p-0" style="background-color: white;">
	<div class="row">
	<div class="col-sm-1"></div>
	<div class="col-sm-10">
	<h3 style="text-align: center; margin-top: 30px; color:red;"  ><b><i><u>Hotel Room</u></i></b></h3>
	<p style="margin:15px; background-color: white;" >
	 hotel rooms are a portion of space within a building or other structure, separated by walls or partitions
	  from other parts: a dining room. rooms, lodgings or quarters, as in a house or building.
	  It's essential to paint a picture that accurately reflects a hotel, and keep it up to date, while also highlighting what makes it unique and special. A few factors to keep in mind when describing a hotel are to pay attention to how you showcase the location, amenities, rooms, service, and overall experience.
	  <br><br>
	
	<b>steps for book our hotel room in your budget</b><br>
	Step 1: Choose our hotel for best facilities and services. ...<br>
Step 2: Enter details. ...<br>
Step 3: Make payment. ...<br>
Step 4: Receive a booking confirmation. ...<br>
Step 5: Arrive & check in. ...<br>
Step 6: Checkout and post-stay engagement.<br>
Step 7: Rate us <br>
step 8: Thanks for giving us chance to serving you.<br>
</p>
	</div>
	<div class="col-sm-1"></div>
	
	</div>
	</div>
	<div class="col-sm-6 m-0 p-0" style="background-color: white;">
	<img src="resources/images/hotelroom.jpg" width="100%" class="img-fluid h-100" alt="..." style="padding:20px;">
	
	</div>
	
</div>

<div class="row content" style="min-height: 100px;">
	<div class="col-sm-6 m-0 p-0" style="background-color: white;">
	       <img src="resources/images/sitinghall.jpg" class="img-fluid h-100" alt="..."style="padding:20px;">
	</div>
	<div class="col-sm-6 m-0 p-0" style="background-color: white;">
	    <div class="row">
	    <div class="col-sm-1"></div>
	    <div class="col-sm-10">
	    <h3 style="text-align: center; margin-top: 30px; color:red;"><b><i><u>Siting Facilities</u></i></b></h3>
	    <p style="margin:15px; background-color: white;">Our  Popular Hotel Facilities<br><br>
(1) Food & Beverage Hotel Facilities.<br>
(2) Meals at a hotel restaurant are often the high spot of a guest's stay. ...<br>
(3) Swimming Pool.<br>
(4) Hotel facilities are often a major factor in a guest's decision to stay at a hotel. ...<br>
(5) Spa Facilities. ...<br>
(6) Conference Rooms. ...<br>
(7) Fitness Facilities. ...<br>
(8) Open Spaces/Coworking Areas.<br>
(9) Meeting Rooms<br>
(10) Garden<br>
(11) Kitchen<br>
(12) Bar room <br>
ETC...
	    </p>
	    </div>
	    <div class="col-sm-1"></div>
	    
	    </div>
	</div>
</div>

<div class="row content" style="min-height: 100px;">
	<div class="col-sm-6 m-0 p-0" style="background-color: white;">
	<div class="row">
	<div class="col-sm-1"></div>
	<div class="col-sm-10">
	<h3 style="text-align: center; margin-top: 30px; color:red;"><b><i><u>Dining hall</u></i></b></h3>
	<p style="margin:15px; background-color: white;"><B><I>Anand Resort </I></B>provides  set meals, the table is also a workstation, study table, sewing table, and other household tasks. Considering that the role of the dining room table has evolved with time, it has become all the more necessary for 
	people to think of investing in this piece of furniture.<b>We provides below facilities for you</b><br>(1) A table especially one seating several persons..
	 where meals are served and eaten<br> especially the major or more formal meals.
	<br>
Greet Your Guests Within 2 Minutes. ...<br>
Take a Drink Order and Deliver Promptly. ...<br>
Next, Take an Order for Appetizers! ...<br>
Introduce Restaurant Specials and Take Food Order. ...<br>
Deliver The Meal. ...<br>
Go for The 2-Bite-Check. ...<br>
Clear The Table. ...<br>
Desserts, Tea, or Coffee?
	</p>
	
	</div>
	<div class="col-sm-1"></div>
	
	</div>
	</div>
	<div class="col-sm-6 m-0 p-0" style="background-color: white;">
	<img src="resources/images/diningtable.jpg" class="img-fluid h-100" alt="..." style="padding:20px;">
	
	</div>
	
</div>

<div class="row content" style="min-height: 100px;">
	<div class="col-sm-6 m-0 p-0" style="background-color: white;">
	       <img src="resources/images/meetingroom.jpg" class="img-fluid h-100" alt="..." style="padding:20px;">
	</div>
	<div class="col-sm-6 m-0 p-0" style="background-color: white;">
	    <div class="row">
	    <div class="col-sm-1"></div>
	    <div class="col-sm-10">
	    <h3 style="text-align: center; margin-top: 30px; color:red;"><b><i><u>Meeting Room</u></i></b></h3>
	    <p style="margin:15px; background-color: white;"> Our Hotel meeting rooms are spaces within a hotel that are designed for hosting events such as meetings, seminars, and workshops. They are usually equipped with modern amenities and can be configured to suit the needs of the event. 
Here are some features of hotel meeting rooms: 

Some hotel meeting rooms offer catering services. 
Size
Meeting rooms can range in size from small rooms for interviews to large conference venues. 
Location
Hotels often offer meeting rooms to cater to the needs of their guests and local businesses. <br>our weekly meeting discussion topics<br>    
Work wins. ...<br>
Predictions. ...<br>
Customer stories. ...<br>
Strategic initiatives. ...
Ambitions and goals. ...
Organizational culture. ...
Remote work. ...<br>
Customer segmentation.</p>
	    </div>
	    <div class="col-sm-1"></div>
	    
	    </div>
	</div>
</div>

<div class="row content" style="min-height: 100px; ">
	<div class="col-sm-6 m-0 p-0" >
	<div>
	<div class="row">
	<div class="col-sm-1"></div>
	<div class="col-sm-10">
	<h3 style="text-align: center; margin-top: 30px; color:red;"><b><i><u>Fitness Room</u></i></b></h3>
	<p style="margin:15px; background-color: white;"> Fitness training balances five elements of good health. <br>
	Our hotel fitness room, also known as a gym or fitness center, is a space for guests to exercise and improve their physical and mental wellbeing. Hotel fitness rooms typically include:
	<br>
	Make sure your routine includes<br><br>
	(1) aerobic fitness....<br>
	 (2) strength training....<br>
	   (3)core exercises....<br>
	    (4)balance training....<br>
	      (5)flexibility....<br>
	       (6) stretching...<br><br>
	        You may only be starting to take the first steps on the road to fitness.
	 </p>
	</div>
	<div class="col-sm-1"></div>
	</div>
	</div>

	</div>
	<div class="col-sm-6 m-0 p-0" style="background-color: white;">
	<img src="resources/images/fitnessroom.jpg" class="img-fluid h-100" alt="..." style="padding:20px;">
	
	</div>
	
</div>

<div class="row content" style="min-height: 100px;">
	<div class="col-sm-6 m-0 p-0" style="background-color: white;">
	       <img src="resources/images/swimmingpool.jpg" class="img-fluid h-100" alt="..." style="padding:20px;">
	</div>
	<div class="col-sm-6 m-0 p-0" style="background-color: white;">
	  <div class="row">
	  <div class="col-sm-1"></div>
	  <div class="col-sm-10">
	    <h3 style="text-align: center; margin-top: 30px; color:red;"><b><i><u>Swimming Pool</u></i></b></h3>
	    <p style="margin:15px; background-color: white;"> we provides a safe swimming area and a well-maintained pool.<br><br>
	    our swimming  pools is a source of relaxation, entertainment, and recreation for guests. They can also be a place for exercise, 
			    such as swimming, which can help with cardiovascular health, flexibility, and muscle strength.<br> we provides daily testing the water chemistry..<br>
			      fixing minor drips..<br><br>
	       skimming debris from the surface and emptying the skimmers must be performed in order to keep swimmers safe and save you from costly repair problems.9 Jan 2023
	    </p>
	  </div>
	  <div class="col-sm-1"></div>
	  
	  </div>
	</div>
</div>





<div class="row content" style="min-height: 100px;">
	<div class="col-sm-6 m-0 p-0" style="background-color: white;">
	<div class="row">
		<div class="col-sm-1"></div>
		<div class="col-sm-10">
			<h3 style="text-align: center; margin-top: 30px; color:red;"><b><i><u>Kitchen</u></i></b></h3>
	<p style="margin:15px; background-color: white;">  ANAND RESORT provides many all types of indian and chinies food with best prices for you..<br>
	Here are few such popular Indian dishes that has made their mark all across the globe:<br>
(1) Chicken Tikka Masala. This delicious charcoal burnt, clay oven-cooked chicken was firstly cooked in delhi. ...<br>
(2) Murg Makhni (Butter chicken) ...<br>
(3) Tandoori Chicken. ...<br>
(4) Biryani. ...<br>
(5) Dal Makhni. ...<br>
(6) Samosa. ...<br>
(7) Chaat. ...<br>
(8) Pani puri.<br>
(9) chhole bhature<br>
(10) pudi sabji paratha
	
	 </p>
		</div>
		<div class="col-sm-1"></div>
	</div>
	</div>
	<div class="col-sm-6 m-0 p-0" style="background-color: white;">
	<img src="resources/images/kitchen.jpg" class="img-fluid h-100" alt="..." style="padding:20px;">
	
	</div>
	
</div>

<div class="row content" style="min-height: 100px;">
	<div class="col-sm-6 m-0 p-0" style="background-color: white;">
	       <img src="resources/images/jaimala.jpg" width="100%" class="img-fluid h-100" alt="..." style="padding:20px;">
	</div>
	<div class="col-sm-6 m-0 p-0" style="background-color: white;">
	    <div class="row">
	    <div class="col-sm-1"></div>
	    <div class="col-sm-10">
	    <h3 style="text-align: center; margin-top: 30px; color:red;"><b><i><u>Jaimala</u></i></b></h3>
	    <p style="margin:15px; background-color: white;">The jaimala, also known as the varmala,
	     is a garland of fresh flowers that the bride and groom 
	    exchange during a Hindu wedding
	     ceremony. The jaimala is a symbol of the couple's acceptance 
	     of each other and their commitment to respect one another..Varmala marks the beginning of an 
	     Indian Wedding;the point at which the Bride and Groom come in contact to kick off the wedding rites. 
	     In the vivid tapestries of Indian weddings, the Varmala ceremony stands as a fascinating spectacle, 
	     symbolizing the union of two souls.
	     <br>
	     <b><i>Importance of jaimala in Hindu Weddings</i></b><br>The jaimala also had a
	      great impact on the marriage rites of Goddess Lakshmi-Narayan and Goddess Parvati-Lord Shiva. Often,
	       the bride is the one to place the garland on the groom first. She demonstrates her approval of the 
	       marriage proposal in this way. 
	     The marriage ceremony then starts.13
	     </p>
	</div>
	    </div>
	    <div class="col-sm-1"></div>
	    
	    </div>
</div>

<div class="row content" style="min-height: 100px;">
	<div class="col-sm-6 m-0 p-0" style="background-color: white;">
	
	<div class="row">
	<div class="col-sm-1"></div>
	<div class="col-sm-10">
		    <h3 style="text-align: center; margin-top: 30px; color:red;"><b><i><u>Mandap</u></i></b></h3>
	    <p style="margin:15px;background-color: white;">The mandap is the 'sanctum sanctorum' of hindu wedding rituals. It is the central 
	    element in wedding decorations. A great mandap design is not just about pleasing aesthetics but also about the meaning behind 
	    putting up a canopy with four pillars
	     that marks the auspiciousness of a fruitful married life.<br>
	     Four Pillars of a mandap:-<br> The pillars that support the mandap symbolize the fundamental pillars of a successful marriage: Dharma (duty and righteousness),
	      Artha (prosperity and wealth), Kama (desire and love), and Moksha (spiritual liberation).Bear in mind that our average mandap has a 'footprint' of approx 3m x 3m or with a stage you'll need approx 3.5m x 3.5m. You'll also need to allow for an area of maybe at least 1m around the mandap/stage so that the guests chairs aren't right up against the mandap or stage.
	      The bride is escorted by her maternal uncle(s) to the Mandap. Once the bride is in the mandap, verses (Manglashtak) are chanted as the veil is lowered and the couple exchanges flower garlands (Jai-Malas). The bride offers the first garland declaring that she has chosen the groom on her own free will.
	      
	     </p>
	
	</div>
	<div class="col-sm-1"></div>
	</div>
	
</div>
	<div class="col-sm-6 m-0 p-0" style="background-color: white;">
	       <img src="resources/images/jaimala1.jpg" width="100%" class="img-fluid h-100" alt="..." style="padding:20px;">
	</div>
</div>

<div class="row content" style="min-height: 100px; background-color: white;">
	<div class="col-sm-6" >
	       <img src="resources/images/garden.jpeg" width="100%" class="img-fluid h-100" alt="..." style="padding:20px;">
	</div>
	<div class="col-sm-6 ">
	    <h3 style="text-align: center; margin-top: 30px; color:red;"><b><i><u>Garden</u></i></b></h3>
	   <div class="row">
	   <div class="col-sm-1"></div>
	   <div class="col-sm-10">
	    <p style="margin:15px;">IN our resort here is a beautyfull garden for you..<br>
	    Hotel gardens are landscaping and planting of flowers, grass, shrubs, trees, and other plants around a hotel. They can be designed to provide 
 unforgettable experience for guests, and can help a hotel maintain a high occupancy rate. <br>
	    some are given below..<br>
	    Light...<br>
	    water...<br>
	     temperature...<br>
	      humidity..<br>
	       ventilation...<br> 
	       fertilization... <br><br>
	        soil are chief factors affecting plant growth, and any one of these factors in incorrect proportions will prevent proper plant growth indoors.
	      </p>
	   </div>
	   <div class="col-sm-1"></div>
	   </div>
	</div>
</div>
<!-- end our services content -->

<div class="row content" style="min-height:100px;">
       <div class="col-sm-12 m-0 p-0" style="background-color:white;">
           <img src="resources/images/ourservices.png" width="100%" class="img-fluid h-100" alt="..." style="padding:20px;">
       </div>
</div>


<!-- members of project -->
<div class="column" style="min-height:100px; margin-top:20px;">
<center> <h3 style="color:red;"><b><i>Rooms <I>and</I> Suits</i></b></h3>
 <h6><i>pic a room that best suits your taste and budget</i></h6><br></center>
 

</div>
<div class="row" style="min-height: 100px;">
	<div class="col-sm-4" >
	         
	         <div class="card" style="width="100%";">
             <img src="resources/images/familyroom1.jpg" class="card-img-top" alt="...">
             <div class="card-body">
                  <h5 class="card-title" style="color:red;"><i>family rooms</i></h5>
                  <p class="card-text">A Family Room in <B><I>ANAND RESORT </I></B> normally refers to a. Double/Twin with an additional sofa bed or camp bed.our  Hotels in karwi road chitrakoot uttar pradesh india and the Caribbean often consider a Family Room to be a room
                   with two double beds..</p>
                  <h2><i><b><u>price-&#8377;6000</u></b></i></h2>&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;<a href="bookingform" class="btn btn-primary">BOOK THIS ROOM</a>
                   </div>
             </div>
	</div>
	<div class="col-sm-4">
	        
	           <div class="card" style="width="100%";">
                    <img src="resources/images/deluxroom.jpg"  class="card-img-top" alt="...">
                    <div class="card-body">
                    <h5 class="card-title" style="color:red;"><i><b>Delux rooms</b></i></h5>
                    <p class="card-text">In our <b><i><u>ANAND RESORT</u></i></b> Deluxe rooms are usually larger than their standard counterparts, 
                    may include a bathtub and a shower in the bathroom, and include more high-end amenities.
                    Each room contains a large bed which can either be double bed or twin beds.</p>
                    <h2><i><b><u>price-&#8377;7000</u></b></i></h2>&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;<a href="bookingform" class="btn btn-primary">BOOK THIS ROOM</a>
                   </div>
              </div>
	         
	</div>
	<div class="col-sm-4">
	        
	            <div class="card" style="width="100%";">
                      <img src="resources/images/superdeluxroom.jpg" class="card-img-top" alt="...">
                      <div class="card-body">
                      <h5 class="card-title" style="color:red;"><i><b>Super Delux Rooms</b></i></h5>
                      <p class="card-text">In our <b><i><u>ANAND RESORT</u></i></b>Super deluxe rooms provide 
                      modern amenities and can accommodate 3 guests. Airconditioning, 24-hour room service, 
                      Wi-fi access, luggage racks and 24-hour hot water and essential toiletries are some of the 
                      facilities provided by our hotel. 
                      </p>
                      <h2><i><b><u>price-&#8377;8000</u></b></i></h2>&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;<a href="dynamicroom" class="btn btn-primary">BOOK THIS ROOM</a>
                      </div>
               </div>
	</div>


</div>


<div class="column" style="min-height:100px; margin-top:30px;">
<center> <h3 style="color:red;"><b><i>Our<I>best</I> Offers</i></b></h3>
 <h6><i>we provides best offers and best discounts  for any special festival, events to our visitors and costumers </i></h6><br></center>
</div>
<div class="row content" style="min-height:100px;">
       <div class="col-sm-12 m-0 p-0" style="background-color:yellow;">
           <img src="resources/images/resortoffers.png" width="100%" class="img-fluid" alt="...">
       </div>
</div>

<!-- location -->
<div class="row" style="background-image: url(resources/images/hotel3.jpg); background-size:cover; margin-top:20px;">
<div class="col-sm-6">
<h3 style="color:red;margin-top:20px; "><u><i><b>Connect with Us:-</b></i></u></h3>
<i class="bi bi-geo-alt" style="font-size: 22px; color:white;">&nbsp;Anand resort near ramayan mela sitapur chitrakoot uttar pradesh india.(212205).</i><br>
<i class="bi bi-envelope-at-fill" style="font-size:22px;color:white;">&nbsp;amityadav2402@gmail.com</i><br>
<i class="bi bi-telephone" style="font-size: 22px; color:white;"> &nbsp;9452086765&emsp;8979436272<br>&emsp;8707837200&emsp;9305363400&emsp;7572814700</i>
<iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d451.2743628646999!2d80.86070274382963!3d25.19664888246552!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3984a89ecf3920b9%3A0x9a51c7387c2ab2c4!2sAnand%20Resorts!5e0!3m2!1sen!2sin!4v1726554735621!5m2!1sen!2sin" width="100%" height="300" style="border:0px;" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>
</div>

<!-- location close -->

<!--  Start book page-->

<div class="col-sm-5">
<center><h3 style="color:red; margin-top:20px;"><u><b><i>Contact Us</i></b></u></h3></center><br>
<fieldset>
<legend ><h3 style="color:white;text-align:center;">Sign up for news letters</h3></legend>
<form action="">

<div class="row-sm-1 "><input type="text" name="Name" placeholder="Enter your name"class="form-control"/><br/></div>
<div class="row-sm-1"><input type="number" name="mobno" placeholder="Enter your Mobile number"class="form-control"/><br/></div>
<div class="row-sm-1"><input type="email" name="email" placeholder="Enter your emailId"class="form-control"/><br/></div>
<div class="row-sm-3"><textarea rows="3" class="form-control" name="address" placeholder="Address"></textarea><br/></div>
<center><a href="#" class="btn btn-success">Send</a></center>
</form>
</fieldset>
</div>
<div class="col-sm-1"></div>
</div>

<div class="col-sm-12"  style=" margin-top:20px;"><h3 style="color:red; margin-top:20px;"><center><b><i><u> Take a tour of our <b>wonderful resort</b></u></i></b></center></h3></div>
<br>
<div class="container-fluid">
<div class="row">
<div class="col-sm-6 m-0 ">
<iframe width="100%" height="315" src="https://www.youtube.com/embed/YbK38Zvd3hY?si=RSKh8IdcHJzRGao7" title="YouTube video player" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>
</div>
<div class="col-sm-6 m-0 ">
<iframe width="100%" height="315" src="https://www.youtube.com/embed/powB5eFq4IM?si=SfnUrnRAVPWuRboM" title="YouTube video player" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>
</div>
</div>
</div>
<!-- End book page -->

<!-- end of members of project -->

<jsp:include page="common/footer.jsp"></jsp:include>
</div>
</div>
</div>
<!-- end main div -->

</body>
</html>

<!-- start: enquary modal -->

<div class="modal" tabindex="-1" id="exampleModal" aria-labelledby="exampleModalLable" aria-hidden="true">
  <div class="modal-dialog">
    <div class="modal-content" style="background-color:skyblue;">
      <div class="modal-header">
        <h5 class="modal-title">how may i help you</h5>
        <button type="button" class="btn-close bg-danger" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body">
        <form action="SaveEnquiry" method="post">
        <input type="text" name="Name" placeholder="type your name here" class="form-control"/><br>
        <input type="email" name="EmailId" placeholder="type your email-id" class="form-control"/><br>
        <input type="number" name="MobileNo" placeholder="type your mobilenumber" class="form-control"/><br>
        <textarea name="Query" placeholder="type your query" class="form-control" rows="4"></textarea><br>
        <button type="submit" class="btn btn-primary">save enquiry</button>
        </form>
      </div>
 
    </div>
  </div>
</div>
<!-- end: enquary modal-->
<%
   if(request.getAttribute("msg")!=null)
   { %>
     <script>
           alert("<%=request.getAttribute("msg").toString()%>");
     </script>
	   
  <%  }
%>
<!-- Button trigger modal -->
<button type="button" class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#exampleModal" style="position:fixed; top:195px; right:0px; transform: rotate(270deg); z-index:1;">
  ENQUIRY
</button>

