package ac.servlets.admin;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import ac.dao.AdminDao;


@WebServlet("/AdminLogin")
public class AdminLogin extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public AdminLogin() {
        super();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		String adminEmail=request.getParameter("email");
		String adminPassword=request.getParameter("password");

		System.out.println("email is "+adminEmail);
		System.out.println("password is  "+adminPassword);

		AdminDao ad=new AdminDao();
		boolean status=ad.login(adminEmail, adminPassword);

		if (status==true)
		{
			HttpSession hs=request.getSession();
			System.out.println("Session Id is "+hs.getId());

			hs.setAttribute("sessionEmail", adminEmail);
			hs.setAttribute("role","admin");   
			response.sendRedirect("/AC/admin/admin_home.jsp");   // 
		}
		else
		{
			request.setAttribute("errorMessage", "Invalid credentials");   

			RequestDispatcher rd = request.getRequestDispatcher("/admin/admin_login.jsp");
			rd.forward(request, response);
		}
	}

}