package ac.servlets.owner;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import ac.dao.OwnerDao;

/**
 * Servlet implementation class OwnerLogin
 */
@WebServlet("/OwnerLogin")
public class OwnerLogin extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public OwnerLogin() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
	
	
	
	String ownerEmail=request.getParameter("email");
	  
	  
	  
	  String ownerPassword=request.getParameter("password");
	  
	  System.out.println("email is "+ownerEmail);
	  
	   System.out.println("password is  "+ownerPassword);
	 
	 OwnerDao dao=new OwnerDao();
	 
	 boolean status =dao.studentLogin(ownerEmail,ownerPassword);
	 
	 
	 if(status==true)
	 {
		//creating session of logged in user or student
		 
		 HttpSession hs=request.getSession();//create a session if does not exists
		 System.out.println("Session Id is "+hs.getId());
		 
		 //setting values in the session 
		 hs.setAttribute("sessionEmail", ownerEmail);// key-value bind 
		 hs.setAttribute("role","owner");
		 
		 // now go to student_home page for writing scripplet after this
		 
		 
	 response.sendRedirect("/AC/owner/owner_home.jsp");
	 }
	 
	 else
	 {
		 
		 
	    request.setAttribute("errorMessage", "Invalid credentials");
		 RequestDispatcher rd=request.getRequestDispatcher("/owner/owner_login.jsp");

		 rd.forward(request, response);
		 
	 }
	}
	 
	 
	 
	  //skip bean class beacause we have only two values //create obj of
	  //StudentDao(chef)class object 
	  
	  }
	 


