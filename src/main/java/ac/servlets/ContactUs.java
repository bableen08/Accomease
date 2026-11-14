package ac.servlets;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import ac.beans.Contact;
import ac.dao.CommonDao;

@WebServlet("/ContactUs")
public class ContactUs extends HttpServlet {
	private static final long serialVersionUID = 1L;
       

    public ContactUs() {

    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

	}


	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String userEmail=request.getParameter("email");//email is the name of input field 
		//fetch the value from email input field of jsp page
		String userPhone=request.getParameter("phone");
		String userName=request.getParameter("name");
		
		String userQuestion=request.getParameter("question");
		/*
		 * System.out.println("Name is "+studentName);
		 * System.out.println("Password is "+studentPhone);
		 * System.out.println("Email is "+studentEmail);
		 * 
		 * 
		 * 
		 * System.out.println("Question is "+studentQuestion);
		 */
		
		
		//creating object of Contact Bean class 
		Contact c= new Contact(userName, userEmail,userPhone, userQuestion);
		
		//Creating object CommonDao class
		
		CommonDao dao=new CommonDao();
		int status=dao.addContact(c);
		
		if(status>0) 
			
		{
			int x=10;//local variable
			System.out.println("Contact Added");
		  
		
			//data sent from servlet to JSP
			String message="Thank you for Contacting us";
			//request scope 
			
			request.setAttribute("successMsg", message);	
			
			
			//Book inside a bag 
			//bag-> key
			//book-value
			
			//I call You->take this bag n give it to ur HOD
			//servlet->RequestDispatcher->URL->uses its own method to transfer data on the given URL
			//RD works only in request scope
			
			
			RequestDispatcher rd=request.getRequestDispatcher("/jsp/contactus.jsp");
			//You->HOD URL using relative path 
			rd.forward(request, response);
			
			
		}
		
		
	}

}
