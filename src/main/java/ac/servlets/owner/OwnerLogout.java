package ac.servlets.owner;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * Servlet implementation class OwnerLogout
 */
@WebServlet("/OwnerLogout")
public class OwnerLogout extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public OwnerLogout() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		doPost(request,response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
	{
		HttpSession hs=request.getSession(false);//Return the reference of existing session we keep it false
		System.out.println("in logoutservlet"+hs.getId());//1234
		
		if(hs!=null)
			hs.removeAttribute("sessionEmail");//key value from studentlogin servlet
		    hs.removeAttribute("role");
		    hs.invalidate();//it will destroy the session object frm memory
		    request.setAttribute("errorMessage", "Successfully Logged out");
		    RequestDispatcher rd=request.getRequestDispatcher("/owner/owner_login.jsp");
		    rd.forward(request, response);
	}

}
