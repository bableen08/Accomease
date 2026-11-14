package ac.servlets.user;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import ac.dao.UserDao;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import ac.beans.Contact;
import ac.beans.Feedback;
import ac.dao.CommonDao;
import ac.dao.UserDao;

/**
 * Servlet implementation class UserFeedback
 */
@WebServlet("/UserFeedback")
public class UserFeedback extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public UserFeedback() {

    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String userEmail=request.getParameter("email");//email is the name of input field 
		//fetch the value from email input field of jsp page
		String userRemark=request.getParameter("remark");
		String userName=request.getParameter("name");
		String userRating=request.getParameter("rating");
		
		int usRating =Integer.parseInt(userRating);
		
		
		
		System.out.println("Email is "+userEmail);
   	    System.out.println("Name is "+userName);
		System.out.println(" Remark is "+userRemark);
		System.out.println(" Rating is "+usRating);
		

		//creating object of Feedback Bean class 
		Feedback f= new Feedback(userName, userEmail, userRemark, usRating);
		
		//Creating object CommonDao class
		
		UserDao dao=new UserDao();
		int status=dao.addFeedback(f);
		
		if(status>0) 
		{
			int x=10;//local variable
			System.out.println("feedback ");
		  
		
			//data sent from servlet to JSP
			String message="Thank you for for the feedback";
			//request scope 
			
			request.setAttribute("successMsg", message);	
			
			
			//Book inside a bag 
			//bag-> key
			//book-value
			
			//I call You->take this bag n give it to ur HOD
			//servlet->RequestDispatcher->URL->uses its own method to transfer data on the given URL
			//RD works only in request scope
			
			
			RequestDispatcher rd=request.getRequestDispatcher("/user/user_feedback.jsp");
			//You->HOD URL using relative path 
			rd.forward(request, response);
			System.out.println("Feedback");
		   
		}
		
		else
		{
		    request.setAttribute("errorMessage","Feedback not saved");
		    RequestDispatcher rd=request.getRequestDispatcher("/user/user_feedback.jsp");
		    rd.forward(request,response);
		}
	}

}
