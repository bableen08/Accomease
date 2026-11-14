package ac.servlets.owner;

import java.io.File;
import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import ac.beans.Hostel_pg;
import ac.dao.OwnerDao;

@WebServlet("/AddHostel_pg")
@MultipartConfig
public class AddHostel_pg extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public AddHostel_pg() {
		super();
		// TODO Auto-generated constructor stub
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
	{
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
	{
		Part p=request.getPart("profilePic");

		String fileName=p.getSubmittedFileName();
		long size=p.getSize();
		System.out.println("File Name and size is  "+fileName+ " "
				+ " "+size);

		ServletContext sc=getServletContext();//GenericServlet

		String serverPath=sc.getRealPath("");//return the path of the hosted(deployed,running) website
		System.out.println("Path is  "+serverPath);

		String folderName="hostel_pg pic";
		String fullPath=serverPath+folderName;

		File f=new File(fullPath);//creating object

		String picPath="";
		String dbPath="";//store the image path that for database table

		if(!f.exists())
		{
			f.mkdir();//for creating directory on that path
			System.out.println("Directory/folder created");
		}

		long t=System.currentTimeMillis();    // this is used for adding current time before the file name to ensure non match

		String uniqueFileName = t + "_" + fileName;  //566777_user1.jpg
		picPath=fullPath+File.separator+uniqueFileName;
		//ACMFinder/staffPic/uniqueFileName

		dbPath=folderName+File.separator+uniqueFileName;

		//profileImages/abc.png

		System.out.println(picPath);
		System.out.println(dbPath);
		p.write(picPath);    //photo get copied in the folder

		//code for fetching remaining data

		String owner_email =request.getParameter("owner_email");
		String name =request.getParameter("name");
		String phone =request.getParameter("phone");
		String city =request.getParameter("city");
		String address =request.getParameter("address");
		String type =request.getParameter("type");
		String facilities =request.getParameter("facilities");
		String about_rooms =request.getParameter("about_rooms");

		//creating object of hostel_pg bean class

		Hostel_pg hp = new Hostel_pg(owner_email, name, phone, city, address, type, dbPath, facilities, about_rooms);
		
		System.out.println("Owner Email = " + owner_email);
		System.out.println("Name = " + name);
		System.out.println("Phone = " + phone);
		System.out.println("City = " + city);
		System.out.println("Address = " + address);
		System.out.println("Type = " + type);
		System.out.println("Facilities = " + facilities);
		System.out.println("About Rooms = " + about_rooms);
		System.out.println("DB Path = " + dbPath);
		OwnerDao dao= new OwnerDao();
		int status=dao.addhostel_pg(hp);
		System.out.println("Status = " + status);

		if(status>0)
		{
			request.setAttribute("successMsg", "Details added successfully!");
			RequestDispatcher rd= request.getRequestDispatcher("/owner/hostel_pg.jsp");
			rd.forward(request, response);
		}
	}
}