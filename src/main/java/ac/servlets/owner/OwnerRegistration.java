package ac.servlets.owner;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import ac.dao.OwnerDao;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import ac.beans.Contact;
import ac.beans.Feedback;
import ac.beans.Owner;
import ac.dao.CommonDao;
import ac.dao.OwnerDao;

/**
 * Servlet implementation class StudentFeedback
 */
@WebServlet("/OwnerRegistration")
public class OwnerRegistration extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public OwnerRegistration() {

    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String ownerName=request.getParameter("name");
		String ownerEmail=request.getParameter("email");//email is the name of input field 
		//fetch the value from email input field of jsp page
		String ownerPassword=request.getParameter("password");
		String ownerPhone=request.getParameter("phone");
		String ownerCity=request.getParameter("city");
		
		
		
		
		
		System.out.println("Email is "+ownerEmail);
   	    System.out.println("Name is "+ownerName);
		System.out.println(" Password is "+ownerPassword);
		System.out.println(" Phone is "+ownerPhone);
		System.out.println(" City is "+ownerCity);
		
		

		//creating object of Feedback Bean class 
		Owner o= new Owner(ownerName, ownerEmail, ownerPassword, ownerPhone,ownerCity);
		
		//Creating object CommonDao class
		
		OwnerDao dao=new OwnerDao();
		int status=dao.registration(o);
		
		if(status>0) 
		{
			System.out.println("registration successful");
		    //response.sendRedirect("/ac/jsp/message.jsp");
			String message="Registartion done ";
			request.setAttribute("successful",message);
			RequestDispatcher rd =request.getRequestDispatcher("/owner/owner_registration.jsp");
			rd.forward(request, response);
		}
	}

}
