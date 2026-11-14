package ac.dao;
import java.sql.Connection;
import ac.database.DBConnection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import ac.beans.Feedback;
import ac.beans.Hostel_pg;
import ac.beans.Owner;
import ac.beans.Room;
import ac.beans.User;
import ac.database.DBConnection;


public class OwnerDao 
{
	
	// METHOD FOR FETCHING A SINGLE HOSTEL/PG BY ID + verifying it belongs to logged-in owner
	public Hostel_pg viewHostelById(int hostelId)
	{
		Hostel_pg h = null;
		Connection con = DBConnection.createConnection();
		String selectQuery = "select * from hostel_pg_details where id=?";

		PreparedStatement ps = null;
		ResultSet rs = null;

		try {
			ps = con.prepareStatement(selectQuery);
			ps.setInt(1, hostelId);

			System.out.println("generated query is " + ps);
			rs = ps.executeQuery();

			if (rs.next())
			{
				h = new Hostel_pg();
				h.setId(rs.getInt("id"));
				h.setOwner_email(rs.getString("owner_email"));
				h.setName(rs.getString("name"));
				h.setPhone(rs.getString("phone"));
				h.setCity(rs.getString("city"));
				h.setAddress(rs.getString("address"));
				h.setType(rs.getString("type"));
				h.setPic(rs.getString("pic"));
				h.setFacilities(rs.getString("facilities"));
				h.setAbout_rooms(rs.getString("about_rooms"));
			}
		}
		catch (SQLException se)
		{
			se.printStackTrace();
		}
		finally
		{
			try {
				if (rs != null) rs.close();
				if (ps != null) ps.close();
				if (con != null) con.close();
			}
			catch (SQLException se)
			{
				se.printStackTrace();
			}
		}

		return h;
	}


	// METHOD FOR FETCHING ALL ROOMS OF A PARTICULAR HOSTEL (owner side)
	public ArrayList<Room> viewRooms(int hostelId)
	{
		ArrayList<Room> RoomList = new ArrayList<Room>();

		Room r = null;
		Connection con = DBConnection.createConnection();

		String selectQuery = "select * from room_details where id=?";
		PreparedStatement ps = null;
		ResultSet rs = null;

		try {
			ps = con.prepareStatement(selectQuery);
			ps.setInt(1, hostelId);
			System.out.println("generated query " + ps);
			rs = ps.executeQuery();

			while (rs.next())
			{
				int roomId = rs.getInt("room_id");
				int Id = rs.getInt("id");
				double charges = rs.getDouble("charges");
				String room_type = rs.getString("room_type");
				String room_facilities = rs.getString("room_facilities");
				String room_video = rs.getString("room_video");

				r = new Room(room_type, charges, room_facilities, room_video);
				r.setRoom_id(roomId);
				r.setId(Id);

				RoomList.add(r);
			}
		}
		catch (SQLException se)
		{
			se.printStackTrace();
		}
		finally
		{
			try {
				if (rs != null) rs.close();
				if (ps != null) ps.close();
				if (con != null) con.close();
			}
			catch (SQLException se)
			{
				se.printStackTrace();
			}
		}

		return RoomList;
	}


	// METHOD FOR ADDING ROOM DETAILS
		public int addDetails(Room r)
		{
			int rowStatus = 0;
			int id = r.getId();
			String room_type = r.getRoom_type();
			double charges = r.getCharges();
			String room_facilities = r.getRoom_facilities();
			String room_video = r.getRoom_video();

			
			Connection con = DBConnection.createConnection();
			PreparedStatement ps = null;

			String insertQuery = "insert into room_details(id, room_type, charges, room_facilities, room_video) values(?,?,?,?,?)";

			try {
				ps = con.prepareStatement(insertQuery);

				ps.setInt(1, id);
				ps.setString(2, room_type);
				ps.setDouble(3, charges);
				ps.setString(4, room_facilities);
				ps.setString(5, room_video);

				System.out.println("generated query is " + ps);

				rowStatus = ps.executeUpdate();
			}
			catch (SQLException se)
			{
				se.printStackTrace();
			}
			finally
			{
				try {
					if (ps != null) ps.close();
					if (con != null) con.close();
				}
				catch (SQLException se)
				{
					se.printStackTrace();
				}
			}

			return rowStatus;
		}
	

		// METHOD FOR OWNER TO VIEW HIS OWN REGISTERED HOSTELS/PGs
		public ArrayList<Hostel_pg> viewAccomdation(String owner_email)
		{
			ArrayList<Hostel_pg> list = new ArrayList<Hostel_pg>();

			Connection con = DBConnection.createConnection();
			String searchQuery = "select * from hostel_pg_details where owner_email=?";

			PreparedStatement ps = null;
			ResultSet rs = null;

			try {
				ps = con.prepareStatement(searchQuery);
				ps.setString(1, owner_email);

				System.out.println("generated query is " + ps);

				rs = ps.executeQuery();

				while (rs.next())
				{
					Hostel_pg h = new Hostel_pg();
					h.setId(rs.getInt("id"));
					h.setOwner_email(rs.getString("owner_email"));
					h.setName(rs.getString("name"));
					h.setPhone(rs.getString("phone"));
					h.setCity(rs.getString("city"));
					h.setAddress(rs.getString("address"));
					h.setType(rs.getString("type"));
					h.setPic(rs.getString("pic"));
					h.setFacilities(rs.getString("facilities"));
					h.setAbout_rooms(rs.getString("about_rooms"));

					list.add(h);
				}
			}
			catch (SQLException se)
			{
				se.printStackTrace();
			}
			finally
			{
				try {
					if (rs != null) rs.close();
					if (ps != null) ps.close();
					if (con != null) con.close();
				}
				catch (SQLException se)
				{
					se.printStackTrace();
				}
			}

			return list;
		}


		//--------METHOD END----------------//
	


	//--------OWNER EDIT-PROFILE-----//
	
		public int editProfile(String name, String phone, String password, String city,String email) 
		{
			
			 int updateStatus=0;
			Connection con=DBConnection.createConnection();
			String updateQuery="update owner set name=?,phone=? , password=?,city=? where email=?";
			PreparedStatement ps=null;
			try {
				ps=con.prepareStatement(updateQuery);
				ps.setString(1, name);
				ps.setString(2, phone);
				ps.setString(3, password);
				ps.setString(4, city);
				ps.setString(5, email);
				System.out.println("generated Query "+ps);
				updateStatus=ps.executeUpdate();
				
			}
			
			catch(SQLException se)
		    {
		    	se.printStackTrace();
		    }
		    	
		    finally
		    {
		    	
		    	try 
		    	{
		    	if(ps!=null)
		    	   ps.close();
		    	
		    	if(con!=null)
		           con.close();
		        }
		    	catch(SQLException se)
		    	{
		    		se.printStackTrace();
		    	}
		    }
		    
			return updateStatus;
			
		}//METHOD EDIT PROFILE ENDS---//



	
	
	//METHOD FOR STUDENT VIEW PROFILE//
	
	
			//bean classname as method name
			
			public Owner viewProfile(String ownerEmail)
			{
				Owner o=null;
				Connection con =DBConnection.createConnection();
				String selectQuery="select * from owner where email=?	";
				
					PreparedStatement ps=null;//eyes
				    ResultSet rs=null;//brain 
				    
				    try {
				    	ps=con.prepareStatement(selectQuery);
				    	
				    ps.setString(1, ownerEmail);
				    System.out.println("generated query"+ps);
				    rs=ps.executeQuery();
				    rs.next(); // places the cursor on that row that email exists
				    
				    String ownerName=rs.getString("name");
				    String ownerPhone=rs.getString("phone");
				    String ownerPassword=rs.getString("password");
				    //String ownerProfile_pic=rs.getString("profile_pic");
				    String ownerCity=rs.getString("city");
				    
				    
				    //Create object of Student Bean class
				    
				   o= new Owner();
				  
				   o.setEmail(ownerEmail);
				   o.setPhone(ownerPhone);
				   o.setName(ownerName);
				   o.setPassword(ownerPassword);
				   o.setCity(ownerCity);
				   //o.setProfile_pic(ownerProfile_pic);
				    
				    
				    
				    }
				    catch(SQLException se)
				    {
				    	
				    	se.printStackTrace();
				    	
				    }
				    	finally
				    	{
							
							try 
							{
								if(rs!=null) rs.close();
								if(ps!=null) ps.close();
								if(con!=null) con.close();
							}
							catch(SQLException se) 
							{
								se.printStackTrace();
							}
						}//finally close 
				    	
				    	
				    	return o;//student class object -> mapped with student table row
						
				    }//METHOD ENDS FOR VIEW PROFILE n go to student_home .jsp n import dao package and bean class

		
	
	
	//METHOD FOR OWNER LOGIN//

		public boolean studentLogin(String em,String pwd)
		{
			boolean status=false;
			Connection con=DBConnection.createConnection();
			
			
			String selectQuery="select * from owner where email=? and password=?";
			
			PreparedStatement ps=null;
			
			ResultSet rs=null;
			
			try {
				
				ps=con.prepareStatement(selectQuery);
				
				ps.setString(1,em); // coming from login form
				ps.setString(2,pwd);
				
				
				System.out.println("generated query"+ps);
				rs=ps.executeQuery();
				
				if(rs.next()==true)// check for email and password availability 
				{
					status=true;
					return status;
				}
				
				
			}
			catch(SQLException se)
			{
				
				se.printStackTrace();
			}
			finally {
				
				try {
					if(rs!=null) rs.close();
					if(ps!=null) ps.close();
					if(con!=null) con.close();
				}
				catch(SQLException se) {
					se.printStackTrace();
				}
			}//finally close 
			
			return status ; //false-> email and password does not match
			
			
		}// METHOD LOGIN CLOSES OR ENDS HERE 
		
		
		// METHOD for registration
		
public int registration(Owner o)
	
	{
		int rowStatus=1;
		String name=o.getName();
		String email=o.getEmail();
		String password=o.getPassword();
		String phone=o.getPhone();
		String city=o.getCity();
		
		
		System.out.println(name+email+password+phone+city);
		Connection con=DBConnection.createConnection();
		
        java.util.Date d =new java.util.Date();
		
		java.sql.Date sd= new java.sql.Date(d.getTime());//gives sql dates
		
		
		
		String insertQuery="insert into owner(name, email, password, phone, city) values(?,?,?,?,?)";
	    
		PreparedStatement ps=null;
	    try {
	    	
	    	ps=con.prepareStatement(insertQuery);
	    	
	    	//it passes the query to Rdbms and DB compiler->complie the query
	    	//complied query gets stored into buffer 
	    	//and the address of that buffer is assigned to ps
	    	
	    	//Data insertion task is carried by ps 
	    	
	    	ps.setString(1,name); // name is the value fetched from bean class
	    	ps.setString(2,email);
	    	ps.setString(3,password); 
	    	ps.setString(4,phone);
	    	ps.setString(5,city);
	    	
       System.out.println("generated query is"+ps);
	    	
	    	//final data insertion
	    	
	    	rowStatus=ps.executeUpdate();
	    	
	    }
	    catch(SQLException se)
	    {
	    	se.printStackTrace();
	    }
	    	
	    finally {
	    	
	    	try {
	    	if(ps!=null)
	    	   ps.close();
	    	
	    	if(con!=null)
	           con.close();
	    }
	    	catch(SQLException se)
	    	{
	    		se.printStackTrace();
	    	}
	    }
	    	
		
		return rowStatus;
		

	}

//ADD HOSTEL PG METHOD

public int addhostel_pg(Hostel_pg hp) {
	Connection con = DBConnection.createConnection();
	String insertQuery = "insert into hostel_pg_details( owner_email, name, phone, city, address, type, pic, facilities, about_rooms) values(?,?,?,?,?,?,?,?,?)";
	
	PreparedStatement ps=null;
	
	int rowStatus=0;
	try {
		
		ps=con.prepareStatement(insertQuery);
		
		ps.setString(1, hp.getOwner_email());
		ps.setString(2, hp.getName());
		ps.setString(3, hp.getPhone());
		ps.setString(4, hp.getCity());
		ps.setString(5, hp.getAddress());
		ps.setString(6, hp.getType());
		ps.setString(7, hp.getPic());
		ps.setString(8, hp.getFacilities());
		ps.setString(9, hp.getAbout_rooms());
		
		System.out.println("generated query is  "+ps);
		
		//final data insertion
		rowStatus=ps.executeUpdate();
		
		
	}
	
	catch(SQLException se)
	{
		se.printStackTrace();
	}
	
	
	finally {
		
		try {
			if(ps!=null)
		      ps.close();
			if(con!=null)
		      con.close();
	    }
		catch(SQLException se)
		
		{
			
			se.printStackTrace();
		}
	}
	

	return rowStatus;


}


}