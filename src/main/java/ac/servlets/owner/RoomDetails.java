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

import ac.beans.Room;
import ac.dao.OwnerDao;

@WebServlet("/RoomDetails")
@MultipartConfig
public class RoomDetails extends HttpServlet {

	private static final long serialVersionUID = 1L;

	public RoomDetails() {
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String hId = request.getParameter("hostelId");            //FK hidden id 
		String room_type = request.getParameter("roomtype");
		String chargesStr = request.getParameter("charges");
		String room_facilities = request.getParameter("facilities");

		int id = Integer.parseInt(hId);
		double charges = Double.parseDouble(chargesStr);

		System.out.println("Id is " + id);
		System.out.println("Room type is " + room_type);
		System.out.println("Charges is " + charges);
		System.out.println("Facilities is " + room_facilities);

		// ---- VIDEO UPLOAD PART (same pattern as picture upload) ----

		Part p = request.getPart("room_video");

		String fileName = p.getSubmittedFileName();
		long size = p.getSize();
		System.out.println("File Name and size is  " + fileName + " " + " " + size);

		ServletContext sc = getServletContext(); // GenericServlet

		String serverPath = sc.getRealPath(""); // return the path of the hosted
		System.out.println("Path is  " + serverPath);

		String folderName = "room_video";
		String fullPath = serverPath + folderName;

		File f = new File(fullPath); // creating object

		String picPath = "";
		String dbPath = ""; // store the video path that for database table

		if (!f.exists())
		{
			f.mkdir(); // for creating directory on that path
			System.out.println("Directory/folder created");
		}

		long t = System.currentTimeMillis(); // this is used for adding current time before the file name to ensure non matching of file name

		String uniqueFileName = t + "_" + fileName;
		picPath = fullPath + File.separator + uniqueFileName;

		dbPath = folderName + File.separator + uniqueFileName;

		System.out.println(picPath);
		System.out.println(dbPath);
		p.write(picPath); // video gets copied in the folder

		String room_video = dbPath; // this is what gets stored in DB

		Room r = new Room(room_type, charges, room_facilities, room_video);

		OwnerDao dao = new OwnerDao();
		int status = dao.addDetails(r);

		if (status > 0)
		{
			String message = "Room details added successfully";
			request.setAttribute("successMsg", message);

			RequestDispatcher rd = request.getRequestDispatcher("/owner/room_details.jsp");
			rd.forward(request, response);
		}
		
	}
}