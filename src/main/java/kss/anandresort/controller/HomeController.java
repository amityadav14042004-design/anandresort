package kss.anandresort.controller;

import java.io.IOException;
import java.sql.ResultSet;

import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import kss.anandresort.modules.Cryptography;
import kss.anandresort.modules.DBmanager;
import kss.anandresort.modules.bookingmaster;
import kss.anandresort.modules.feedbackmaster;
import kss.anandresort.modules.mailer;

@Controller
public class HomeController {
    String result=null;
	@RequestMapping(value="/")
	public String test(Model md)
	{
		//to display updates
		DBmanager dm=new DBmanager();
		String cmd="select notimsg from notificationmaster order by id desc limit 3";
		ResultSet rs=dm.executeSelect(cmd);
		md.addAttribute("noti",rs);
		return "index";
	}
	@RequestMapping(value = "/about")
	public String openAboutus()
	{
		return "aboutus";
	}
	@RequestMapping(value = "/galary")
	public String openGalary()
	{
		return "galary";
	}
	
	@RequestMapping(value = "/rooms")
	public String openRooms( Model md)
	{
		try
		{
			DBmanager db=new DBmanager();
			String cmd="Select * from addroommaster order by roomid desc";
			
		}
		catch (Exception e)
		{
			System.out.print("Error:"+e.getMessage());
		}
		return "rooms";
	}
	@RequestMapping(value = "/contact")
	public String openContact()
	{
		return "contactus";
	}
	@RequestMapping(value = "/login")
	public String openLogin()
	{
		return "login";
	}
	
	@RequestMapping(value="/processlogin", method=RequestMethod.POST)
	public String checklogin(@RequestParam String adminid,@RequestParam String password,Model md,HttpSession ses)
	{
	Cryptography cg=new Cryptography();
	String epassword=cg.encryptMyPassword(password);
	String cmd="select * from loginmaster where adminid='"+adminid+"'and password='"+epassword+"'";
	DBmanager dm=new DBmanager();
	ResultSet rs=dm.executeSelect(cmd);
	try
	{
		if(rs.next()==true)
		{
			//create session and transefer into specific zone
		   ses.setAttribute("aid", adminid);
		   return "redirect:dashboard";
		}
		else
			result="invalid admin id or password";
	
	}
	catch (Exception e)
	{
		result="sorry! unable to process your request.";
		System.out.println("Error:"+result);
	}
	md.addAttribute("msg", result);
	return "login";
	}
	@RequestMapping(value = "/feedback")
	public String feedback()
	{
		return "feedback";
	}
	@RequestMapping(value = "/bookingform")
	public String bookingform()
	{
		return "bookingform";
	}
	@RequestMapping(value ="/booking",method = RequestMethod.POST)
	public String savebookingform(@ModelAttribute bookingmaster bm,Model md ,@RequestParam int ri)
	{   
		try
		{
	    DBmanager db=new DBmanager();
	  
	    System.out.print("ri");
		String cmd="insert into bookingmaster(roomid,name,mobno,email,adult,address,selectroom,price,roomtype,checkindate,checkoutdate) values('"+ri+"','"+bm.getName()+"','"+bm.getMobno()+"','"+bm.getEmail()+"','"+bm.getAdult()+"','"+bm.getAddress()+"','"+bm.getSelectroom()+"','"+bm.getPrice()+"','"+bm.getRoomtype()+"','"+bm.getCheckin()+"','"+bm.getCheckout()+"')";
	
		mailer mai=new mailer();
		String msg="Hii\n\n"+bm.getName()+"\n\nyour booking has been done.";
		mai.sendMyEmail(bm.getEmail(),"Room Booking",msg);
	    boolean res=db.executeInsertUpdateOrDelete(cmd);
	    
		result=res==true?"booking is saved successfully.":"sorry!uanble to save your booking.";
		String mycmd="Select * from addroommaster";
		ResultSet rs=db.executeSelect(mycmd);
		md.addAttribute("data",rs);
		}
		catch (Exception e)
		{
			//TODO: handle exception
			System.out.print("error on saving data of booking:"+e.getMessage());
			//sending email alert
			String mailmsg="Hi "+bm.getName()+",\n\nCongratulations! you "+" booking seccessfully in anad resort."+"thanks to join with us.\n\n\nForm-\nteam anand resort";
			mailer ml=new mailer();
		    ml.sendMyEmail(bm.getEmail(), "thankyou for booking",mailmsg);
		}
		md.addAttribute("msg", result);
		return "dynamicroom";
	}
	
	
	@RequestMapping(value="/saveSugg",method=RequestMethod.POST)
	public String saveNewUser(Model md,@RequestParam String CaptchaCode,@ModelAttribute feedbackmaster fm,HttpSession ses)
	{   
		String code=ses.getAttribute("CaptchaCode").toString();
		if(CaptchaCode.equals(code)==true)
		{
			try
			{
			//start database code
				
			String cmd="Insert into feedbackmaster(name,mobno,email,address,feedbackmsg) values('"+fm.getName()+"','"+fm.mobno+"','"+fm.email+"','"+fm.address+"','"+fm.feedbackmsg+"')";
			DBmanager dm=new DBmanager();
			boolean res=dm.executeInsertUpdateOrDelete(cmd);
			result=res==true?"Congratulations your feedback recieved successfully.":"sorry! unable to recieved your feedback.";
			
				
			// end database code	
				
			}
			catch(Exception e)
			{
				result="sorry unable to save your feedback please try again.";
				System.out.println("Error:"+e.getMessage());
			}
			
		}
		else
			result="invalid CaptchaCode. please try again.";
		md.addAttribute("msg",result);
		return "feedback";
	}
	
	@RequestMapping(value = "/SaveEnquiry")
	public String saveEnq(@RequestParam String Name, @RequestParam String EmailId,@RequestParam String MobileNo, @RequestParam String Query,Model md)
	
	{  
		String MyCommand="insert into enquirymaster(name,emailid,mobileno,"+"message)values('"+Name+"','"+EmailId+"','"+MobileNo+"','"+Query+"')";
	    DBmanager dm=new DBmanager();
	    boolean res=dm.executeInsertUpdateOrDelete(MyCommand);
	    result=res==true?"your enquiry saved successfuly.":"sorry! unable to save your enquiry,";
	    md.addAttribute("msg",result);
	    //sending email alert
	    String mailmsg="Hi"+Name+",\n\nThanks for your enquiry."+"our team will contact you shortly.\n\n\nForm-\nTeam ANAND Resort";
	    mailer ml=new mailer();
	    boolean b=ml.sendMyEmail(EmailId, "thankyou for enquiry",mailmsg);
	    System.out.println("Result: "+b);
	    // to show notification
	    //to display dynamic update
	    DBmanager db=new DBmanager();
		String cmd="select notimsg from notificationmaster order by id desc limit 3";
		ResultSet rs=dm.executeSelect(cmd);
		md.addAttribute("noti",rs);
		return "index";
	}
	
	@RequestMapping(value = "/dynamicgallery")
	public String opendynamicgallery(Model md)
	{
		try
		{
			DBmanager db=new DBmanager();
			String cmd="select*from gallerymaster";
			ResultSet rs=db.executeSelect(cmd);
			md.addAttribute("data",rs);
			
		}
		catch (Exception e)
		{
			//TODO : handle exception
			System.out.print("Error on gallery page:"+e.getMessage());
		}
		return "dynamicgallery";
	}
	@RequestMapping(value = "/dynamicroom")
	public String opendynamicroom(Model md)
	{ 
		try
		{
			DBmanager db=new DBmanager();
			String cmd="select * from addroommaster";
			ResultSet rs=db.executeSelect(cmd);
			md.addAttribute("data",rs);
		}
		catch (Exception e)
		{
			//TODO: handle exception
			System.out.print("Error on gallery page: "+e.getMessage());
		}
		
		return "dynamicroom";
	}
	@RequestMapping(value = "/developer")
	public String opendeveloper()
	{
		return "developer";
	}
}

