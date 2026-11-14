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
 * Servlet implementation class OwnerEditProfile
 */
@WebServlet("/OwnerEditProfile")
public class OwnerEditProfile extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    public OwnerEditProfile() {
        super();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		// khali chhod diya - yahan pehle "doGet(request, response);" likha tha jo khud ko hi baar baar call kar raha tha
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		HttpSession hs= request.getSession(false);
		String email=(String)hs.getAttribute("sessionEmail");
		
		String name=request.getParameter("name");
		String phone=request.getParameter("phone");
		String password=request.getParameter("password");
		String city=request.getParameter("city");
		
		
		System.out.println(name+" "+phone+" "+city);
		
		
		OwnerDao dao = new OwnerDao();
		int status=dao.editProfile(name,phone,password,city,email);
		 
		if (status>0)
		{
			response.sendRedirect("/AC/owner/owner_home.jsp");
		}
		else
		{
			request.setAttribute("errorMessage", "Profile update failed");
			RequestDispatcher rd = request.getRequestDispatcher("/owner/owner_edit_profile.jsp");
			rd.forward(request, response);
		}
	}

}