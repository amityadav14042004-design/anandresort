package kss.anandresort.modules;

import java.util.Properties;

import org.springframework.mail.MailSender;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSenderImpl;

public class mailer
{
	private String myEmailId="amityadav14042004@gmail.com";
	private String MyAppPassword="avor oobj ufdt xkbn";
	public boolean sendMyEmail(String SendTo,String Subject,String MessageBody)
	{
		try
		{
			//step 1: setting email protocol 
			Properties p=new Properties();
			p.put("mail.smtp.host","smtp.gmail.com");
			p.put("mail.smtp.port", 465);
			p.put("mail.smtp.socketFactory.class","javax.net.ssl.SSLSocketFactory");
			p.put("mail.smtp.auth","true");
			
			//step 2: setting email and password in mailsender
			JavaMailSenderImpl jmi=new JavaMailSenderImpl();
			jmi.setJavaMailProperties(p);
			jmi.setUsername(myEmailId);
			jmi.setPassword(MyAppPassword);
			MailSender ms=jmi;
			
			//step3: setting mail messaage
			SimpleMailMessage smi=new SimpleMailMessage();
			smi.setTo(SendTo);
			smi.setSubject(Subject);
			smi.setFrom(myEmailId);
			smi.setText(MessageBody);
			//step4:send email
			ms.send(smi);
			return true;
		}
		catch (Exception e)
		{
			System.out.print("Error in mail Sending:" +e.getMessage());
			return false;
		}
		
	}

}
