package ac.servlets.user;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import ac.dao.UserDao;


/**
 * Servlet implementation class UserEditProfile
 */
@WebServlet("/UserEditProfile")
public class UserEditProfile extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UserEditProfile() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		doGet(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
	{
		HttpSession hs= request.getSession(false);
		String email=(String)hs.getAttribute("sessionEmail");
		
		String name=request.getParameter("name");
		String phone=request.getParameter("phone");
		String password=request.getParameter("password");
		
		
		System.out.println(name+phone);
		
		
		UserDao dao = new UserDao();
		 int status=dao.editProfile(name,phone,password,email);
		 
		 if (status>0)
		 {
			 response.sendRedirect("/AC/user/user_home.jsp");
		 }
			 
			 
		 //GO TO STUDENT DAO FOR METHOD//
	}

}
