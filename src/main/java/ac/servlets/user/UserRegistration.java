package ac.servlets.user;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;



import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import ac.beans.Contact;
import ac.beans.Feedback;
import ac.beans.User;
import ac.dao.CommonDao;
import ac.dao.UserDao;

/**
 * Servlet implementation class StudentFeedback
 */
@WebServlet("/UserRegistration")
public class UserRegistration extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public UserRegistration() {

    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String userEmail=request.getParameter("email");//email is the name of input field 
		//fetch the value from email input field of jsp page
		String userPassword=request.getParameter("password");
		String userName=request.getParameter("name");
		String userPhone=request.getParameter("phone");
		
		
		
		
		
		
		System.out.println("Email is "+userEmail);
		System.out.println(" Password is "+userPassword);
		 System.out.println("Name is "+userName);
		System.out.println(" Phone is "+userPhone);
		
		
		

		//creating object of Feedback Bean class 
		User u= new User(userEmail, userPassword, userName,userPhone);
		
		//Creating object CommonDao class
		
		UserDao dao=new UserDao();
		int status=dao.registration(u);
		
		if(status>0) 
		{
			System.out.println("registration successful");
		    //response.sendRedirect("/ac/jsp/message.jsp");
			String message="Registartion done ";
			request.setAttribute("successful",message);
			RequestDispatcher rd =request.getRequestDispatcher("/user/user_registration.jsp");
			rd.forward(request, response);
		}
	}

}
