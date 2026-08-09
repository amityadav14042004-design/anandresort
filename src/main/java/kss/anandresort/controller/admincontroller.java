package kss.anandresort.controller;

import java.io.FileOutputStream;
import java.sql.Array;
import java.sql.ResultSet;
import java.util.List;

import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.commons.CommonsMultipartFile;

import com.mysql.cj.protocol.Resultset;

import kss.anandresort.modules.Cryptography;
import kss.anandresort.modules.DBmanager;
import kss.anandresort.modules.addroommaster;
import kss.anandresort.modules.bookingmaster;
import kss.anandresort.modules.feedbackmaster;
import kss.anandresort.modules.mailer;

@Controller
public class admincontroller 

{    
	DBmanager dm= new DBmanager();
	String CommandText=null;
	String Result="",aid=null;

	@RequestMapping(value= "/dashboard")
	public String opendashboard( Model md,HttpSession ses)
	{ 
		//add below 2 line in all serviceRequest methods
		if(ses.getAttribute("aid")==null)
	    return "redirect:/login";
		return "adminzone/dashboard";
	}
	
	@RequestMapping(value = "/updatepassword",method=RequestMethod.POST)
	public String updateNewPass(@RequestParam String curpass,@RequestParam String newpass,
			@RequestParam String confpass,HttpSession ses,Model md)
	{
		if(newpass.equals(confpass)==true)
		{
			Cryptography cg=new Cryptography();
			String epass=cg.encryptMyPassword(curpass);
			//reading id of current user from session
			aid=ses.getAttribute("aid").toString();
			CommandText="select * from loginmaster where adminid='"+aid+"' and password='"+epass+"' ";
			try
			{
				ResultSet rs=dm.executeSelect(CommandText);
				if(rs.next()==true)
				{
					epass=cg.encryptMyPassword(newpass);
					CommandText="update loginmaster set password='"+epass+"' where adminid='"+aid+"'";
					boolean r=dm.executeInsertUpdateOrDelete(CommandText);
					if(r==true)	
						Result="your password updated successfully.";
					else
						Result="sorry! unable to update your password.";
				}
				else 
					Result="invalid current password.please try again";
			}
			catch (Exception e)
			{
				System.out.println("Error:"+e.getMessage());
				Result="sorry! unable to update your password";
			}
		}
		else
			Result="new password and confirm password must be same.";
		md.addAttribute("msg", Result);
		return "adminzone/changepassword";
	}
	@RequestMapping(value= "/changepassword")
	public String openchangepassword(Model md,HttpSession ses)
	{   
		//add below 2 line in all serviceRequest methods
				if(ses.getAttribute("aid")==null)
			    return "redirect:/login";
		return "adminzone/changepassword";
	}
	
	@RequestMapping(value= "/addgallery")
	public String openaddgallery(Model md,HttpSession ses)
	{ 
		//add below 2 line in all serviceRequest methods
		if(ses.getAttribute("aid")==null)
	    return "redirect:/login";
		return "adminzone/addgallery";
	}

	@RequestMapping(value= "/savegallery",method=RequestMethod.POST)
	public String savegallery( Model md,HttpSession ses,@RequestParam CommonsMultipartFile gallerypic,@RequestParam String title)
	{ 
		//add below 2 line in all serviceRequest methods
		if(ses.getAttribute("aid")==null)
			return "redirect:/login";
		// for uploading
		
		//uploading file on server..
		if(gallerypic!=null)
		{
			long fsize= gallerypic.getSize();
			if(fsize>0)
			{
				String fname=gallerypic.getOriginalFilename();
				String ext=fname.substring(fname.lastIndexOf('.')).toUpperCase();
				if(ext.equals(".JPG") || ext.equals(".PNG") || ext.equals(".JPEG"))
				{    
					try
					{
						byte []fileBytes=gallerypic.getBytes();
						String FolderPath=ses.getServletContext().getRealPath("/")+"resources/gallerypics";
						FileOutputStream fos=new FileOutputStream(FolderPath+"/"+fname);
						fos.write(fileBytes);
						fos.close();
						// DB insertion
						Result="sorry! unable to process your request..";
						
						CommandText="insert into gallerymaster(title,picname) values('"+title+"','"+fname+"')";
						boolean b=dm.executeInsertUpdateOrDelete(CommandText);
						Result=b==true?"image uploaded succesfully":"sorry! unable to upload picture";

					}
					catch (Exception e)
					{
						System.out.print("Error:"+e.getMessage());
						Result="sorry! due to some technical error we are unable to  process your request.";
					}
				
				}
				
				else
					Result="invalid file type. please choose an image";
			}
			else
			{
				Result="please choose a picture";
			}
		}
		else 
		{
			Result="sorry! unable to process your request";
		}
	
			md.addAttribute("msg",Result);
		return "adminzone/addgallery";
	}
	
	
	@RequestMapping(value= "/addroom")
	public String openaddroom(Model md,HttpSession ses)
	{   
		//add below 2 line in all serviceRequest methods
				if(ses.getAttribute("aid")==null)
				return "redirect:/login";
		return "adminzone/addroom";
	}
	@RequestMapping(value= "/addmyroom",method = RequestMethod.POST)
	public String updatemyroom(@ModelAttribute addroommaster arm,@RequestParam CommonsMultipartFile roompic,Model md,HttpSession ses)
	{   
		String filename=roompic.getOriginalFilename();
		try
		{   
			byte[] filesize=roompic.getBytes();
			long sizeoffile=roompic.getSize();
			if(sizeoffile>0)
			{
			
			String FolderPath=ses.getServletContext().getRealPath("/")+"resources/userpics";
			byte []fileBytes= roompic.getBytes();
			FileOutputStream fos=new FileOutputStream(FolderPath+"/"+filename);
			fos.write(fileBytes);
			fos.close();
			arm.setUpic(filename);
			
			CommandText="insert into addroommaster(roomtype,title,roompic,totalrooms,adult,bed,bathroom,specification,description,price,status)"
					+ " values('"+arm.getRoomtype()+"','"+arm.getTitle()+"','"+arm.getUpic()+"','"+arm.getTotalrooms()+"','"+arm.getAdult()+"','"+arm.getBeds()+"','"+arm.getBathroom()+"','"+arm.getSpecifications()+"','"+arm.getDescription()+"','"+arm.getPrice()+"','"+arm.getStatus()+"')";
			DBmanager db=new DBmanager();
			boolean res=db.executeInsertUpdateOrDelete(CommandText);
			Result=res==true?" your Room added successfully.":"sorry! unable to add your room.";
			}
			else
			{
				System.out.print("please choose your file");
			}
		}
		catch (Exception e)
		{
			// TODO: handle exception
			System.out.print("error on adding room: "+e.getMessage());
		}
		md.addAttribute("msg",Result);
		return "adminzone/addroom";
	}
	
	
	@RequestMapping(value= "/managebooking")
	public String openmanagebooking(Model md,HttpSession ses)
	{   
		//add below 2 line in all serviceRequest methods
		if(ses.getAttribute("aid")==null)
		return "redirect:/login";
		
		try
		{
			
		DBmanager db=new DBmanager();
		CommandText="select * from bookingmaster";
		ResultSet rs = db.executeSelect(CommandText);
		md.addAttribute("data",rs);
		}
		catch (Exception e)
		{
			System.out.print("Error:" +e.getMessage());
		}
		return "adminzone/managebooking";
	}
	@RequestMapping(value ="/updatebooking")
	public String updatemanagebooking(Model md,@RequestParam int ui,HttpSession ses)
	{   
		try
		{
		String aid=ses.getAttribute("aid").toString();
		DBmanager db=new DBmanager();
		CommandText="update bookingmaster set booking_status='"+true+"' where booking_id='"+ui+"'";
		boolean res = db.executeInsertUpdateOrDelete(CommandText);
		Result=res==true?"Booking Status updates successfully":"sorry! unable to update your booking.";
	
		md.addAttribute("msg",Result);
		
		CommandText="select * from bookingmaster";
		ResultSet rs=db.executeSelect(CommandText);
		md.addAttribute("data",rs);
		}
		catch (Exception e)
		{
			System.out.print("Error:" +e.getMessage());
		}
		
		return "adminzone/managebooking";
		
	}
	
	
	
	@RequestMapping(value= "/managefeedback")
	public String openmanagefeedback(Model md,HttpSession ses)
	{   
		Array arr[];
		//add below 2 line in alll serviceRequest methods
		if(ses.getAttribute("aid")==null)
		return "redirect:/login";
		try
		{
			CommandText="select * from feedbackmaster order by fid desc";
			DBmanager db=new DBmanager();
			ResultSet rs=db.executeSelect(CommandText);
			md.addAttribute("data",rs); 
			
		}
		catch (Exception e)
		{
			// TODO : handle exception
			System.out.print("Error :"+e.getMessage());
			
		}
		
		
		return "adminzone/managefeedback";
	}
	
	
	
	
	
	@RequestMapping(value= "/notification")
	public String opennotification(Model md,HttpSession ses)
	{   
		//add below 2 line in alll serviceRequest methods
    	if(ses.getAttribute("aid")==null)
		return "redirect:/login";
    	DBmanager db=new DBmanager();
    	CommandText=" select * from notificationmaster";
    	ResultSet rs=db.executeSelect(CommandText);
    	md.addAttribute("data",rs);
    	
		return "adminzone/notification";
	}
	
	@RequestMapping(value= "/addnotification",method = RequestMethod.POST)
	public String addnoti(@RequestParam String notificationmsg,Model md,HttpSession ses)
	{   
		
		//add below 2 line in alll serviceRequest methods
		if(ses.getAttribute("aid")==null)
		return "redirect:/login";
		
		try
		{
			DBmanager db=new DBmanager();
			CommandText="insert into notificationmaster(notimsg) values('"+notificationmsg+"')";
			boolean res=db.executeInsertUpdateOrDelete(CommandText);
			Result=res==true?"Notification added successfully. ":"sorry! unable to add your notification.";
		}
		catch (Exception e)
		{
			//TODO: handle exception
			System.out.print("Error :"+e.getMessage());
		}
		md.addAttribute("msg",Result);
		return "adminzone/notification";
	}
	
	@RequestMapping( value="/deletenoti")
	public String deletenoti(@RequestParam int ni,Model md)
	{
		DBmanager db=new DBmanager();
		CommandText="delete from notificationmaster where id ='"+ni+"'";
		boolean res=db.executeInsertUpdateOrDelete(CommandText);
		Result=res==true?"notification deleted successfully.":"sorry unable to delete your notificatin.";
		md.addAttribute("msg",Result);
		CommandText=" select * from notificationmaster";
    	ResultSet rs=db.executeSelect(CommandText);
    	md.addAttribute("data",rs);
		return "adminzone/notification";
	}
	
	@RequestMapping(value= "/manageEnquiry")
	public String openmanageEnquiry(Model md,HttpSession ses)
	{   
		//add below 2 line in alll serviceRequest methods
		if(ses.getAttribute("aid")==null)
		return "redirect:/login";
		CommandText="select * from enquirymaster order by enquiryid desc";
		ResultSet rs=dm.executeSelect(CommandText);
		md.addAttribute("enquiry",rs);
		return "adminzone/manageEnquiry";
	}

	@RequestMapping(value= "/email")
	public String openemail(Model md,HttpSession ses)
	{   
		//add below 2 line in alll serviceRequest methods
		if(ses.getAttribute("aid")==null)
		return "redirect:/login";
		return "adminzone/email";
	}
	
	@RequestMapping(value= "/sendemail",method=RequestMethod.POST)
		public String sending(@RequestParam String sendto,@RequestParam String subject,@RequestParam String message,Model md)
		{
			mailer m=new mailer();
			boolean res=m.sendMyEmail(sendto, subject, message);
			Result =res==true?"Email send successfully.":"sorry! unable to send your email";
			md.addAttribute("msg",Result);
		return "adminzone/email";
		}
	
	@RequestMapping(value= "/logout")
	public String openlogout(Model md,HttpSession ses)
	{   
		//add below 2 line in alll serviceRequest methods
		
		ses.removeAttribute("aid");      //removing user data from session
		ses.invalidate();
		return "redirect:/login";
	}
	
	
}
