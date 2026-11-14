package ac.servlets.user;
  
import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException; 
import javax.servlet.annotation.WebServlet; 
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest; 
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import ac.beans.User;
import ac.dao.UserDao; 



	 // Servlet implementation class AdminLogin
	 
		  @WebServlet("/UserLogin") 
		  public class UserLogin extends HttpServlet {
		  private static final long serialVersionUID = 1L;
		  
		  
		  public UserLogin() 
		  {
			  super(); // TODO Auto-generated constructor stub }
		  }
		  
		  protected void doGet(HttpServletRequest request, HttpServletResponse
		  response) throws ServletException, IOException 
		  {
		  }
		  
		  protected void doPost(HttpServletRequest request, HttpServletResponse
		  response) throws ServletException, IOException {
		  
		  String userEmail=request.getParameter("email");
		  
		  
		  
		  String userPassword=request.getParameter("password");
		  
		  System.out.println("email is "+userEmail);
		  
		   System.out.println("password is  "+userPassword);
		 
		 UserDao dao=new UserDao();
		 
		 boolean status =dao.UserLogin(userEmail,userPassword);
		 
		 
		 if(status==true)
		 {
       //creating session of logged in user or student
			 
			 HttpSession hs=request.getSession();//create a session if does not exists
			 System.out.println("Session Id is "+hs.getId());
			 
			 //setting values in the session 
			 hs.setAttribute("sessionEmail", userEmail);// key-value bind 
			 hs.setAttribute("role","user");
			 
			 // now go to student_home page for writing scripplet after this
			 
		 response.sendRedirect("/AC/user/user_home.jsp");
		 }
		 
		 else
		 {
			 
			 
		    request.setAttribute("errorMessage", "Invalid credentials");
			 RequestDispatcher rd=request.getRequestDispatcher("/user/user_login.jsp");
			 rd.forward(request, response);
		 }
		 
		 
		  //skip bean class beacause we have only two values //create obj of
		  //StudentDao(chef)class object 
		  
		  }
		 
		 }
		 