package ac.servlets.user;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import ac.beans.Hostel_pg;
import ac.dao.UserDao;

/**
 * Servlet implementation class Search
 */
@WebServlet("/Search")
public class Search extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Search() {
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
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
	{
		String city = request.getParameter("city");   // name of dropdown in jsp
		String type = request.getParameter("type");    
		System.out.println("City selected is " + city);
		System.out.println("Type selected is " + type);

		UserDao dao = new UserDao();
		ArrayList<Hostel_pg> hostelList = dao.searchHostelPg(city, type);

		// send list back to jsp in request
		request.setAttribute("hostelList", hostelList);

		//selected dropdown values so jsp can show them selected again
		request.setAttribute("selectedCity", city);
		request.setAttribute("selectedType", type);

		RequestDispatcher rd = request.getRequestDispatcher("/user/user_search.jsp");
		rd.forward(request, response);
		
	}

}
