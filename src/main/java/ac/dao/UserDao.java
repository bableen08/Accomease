package ac.dao;
import java.sql.Connection;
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

public class UserDao
{
	
	// METHOD FOR FETCHING A SINGLE HOSTEL/PG BY ID (to show hostel details on about_room.jsp)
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


	// METHOD FOR FETCHING ALL ROOMS OF A SPECIFIC HOSTEL/PG (used by about_room.jsp)
	public ArrayList<Room> viewRooms(int hostelId)
	{
		ArrayList<Room> list = new ArrayList<Room>();

		Connection con = DBConnection.createConnection();
		String selectQuery = "select * from room_details where id=?";

		PreparedStatement ps = null;
		ResultSet rs = null;

		try {
			ps = con.prepareStatement(selectQuery);
			ps.setInt(1, hostelId);

			System.out.println("generated query is " + ps);
			rs = ps.executeQuery();

			while (rs.next())
			{
				Room r = new Room();
				r.setRoom_id(rs.getInt("room_id"));
				r.setId(rs.getInt("id"));
				r.setRoom_type(rs.getString("room_type"));
				r.setCharges(rs.getDouble("charges"));
				r.setRoom_facilities(rs.getString("room_facilities"));
				r.setRoom_video(rs.getString("room_video"));

				list.add(r);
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
	
	
	// METHOD FOR SEARCHING HOSTEL-PG BY CITY AND TYPE
	public ArrayList<Hostel_pg> searchHostelPg(String city, String type)
	{
		ArrayList<Hostel_pg> list = new ArrayList<Hostel_pg>();

		Connection con = DBConnection.createConnection();
		String searchQuery = "select * from hostel_pg_details where city=? and type=?";

		PreparedStatement ps = null;
		ResultSet rs = null;

		try {
			ps = con.prepareStatement(searchQuery);
			ps.setString(1, city);
			ps.setString(2, type);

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

				list.add(h); // add each row as object into the list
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
		    
	
	//--------USER EDIT-PROFILE-----//
	
	public int editProfile(String name, String phone, String password, String email) 
	{
		
		 int updateStatus=0;
		Connection con=DBConnection.createConnection();
		String updateQuery="update user set name=?,phone=? , password=? where user_email=?";
		PreparedStatement ps=null;
		try {
			ps=con.prepareStatement(updateQuery);
			ps.setString(1, name);
			ps.setString(2, phone);
			ps.setString(3, password);
			ps.setString(4, email);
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
		
		public User viewProfile(String userEmail)
		{
			User u=null;
			Connection con =DBConnection.createConnection();
			String selectQuery="select * from user where user_email=?	";
			
				PreparedStatement ps=null;//eyes
			    ResultSet rs=null;//brain 
			    
			    try {
			    	ps=con.prepareStatement(selectQuery);
			    	
			    ps.setString(1, userEmail);
			    System.out.println("generated query"+ps);
			    rs=ps.executeQuery();
			    rs.next(); // places the cursor on that row that email exists
			    
			    String userName=rs.getString("name");
			    String userPhone=rs.getString("phone");
			    String userPassword=rs.getString("password");
			    
			    
			    //Create object of Student Bean class
			    
			   u= new User();
			  
			   u.setEmail(userEmail);
			   u.setPhone(userPhone);
			   u.setName(userName);
			   u.setPassword(userPassword);
			    
			    
			    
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
			    	
			    	
			    	return u;//student class object -> mapped with student table row
					
			    }//METHOD ENDS FOR VIEW PROFILE n go to student_home .jsp n import dao package and bean class

	
	
	
	//METHOD FOR USER LOGIN//

			public boolean UserLogin(String em,String pwd)
			{
				boolean status=false;
				Connection con=DBConnection.createConnection();
				
				
				String selectQuery="select * from user where user_email=? and password=?";
				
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
			
			public int registration(User u)
				
				{
					int rowStatus=1;
					
					String email=u.getEmail();
					String password=u.getPassword();
					String name=u.getName();
					String phone=u.getPhone();
					
					
					
					System.out.println(name+email+password+phone);
					Connection con=DBConnection.createConnection();
					
			        java.util.Date d =new java.util.Date();
					
					java.sql.Date sd= new java.sql.Date(d.getTime());//gives sql dates
					
					
					
					String insertQuery="insert into user(user_email, password,name, phone,date) values(?,?,?,?,?)";
				    
					PreparedStatement ps=null;
				    try {
				    	
				    	ps=con.prepareStatement(insertQuery);
				    	
				    	//it passes the query to Rdbms and DB compiler->complie the query
				    	//complied query gets stored into buffer 
				    	//and the address of that buffer is assigned to ps
				    	
				    	//Data insertion task is carried by ps 
				    	
				    	// name is the value fetched from bean class
				    	ps.setString(1,email);
				    	ps.setString(2,password); 
				    	ps.setString(3,name);
				    	ps.setString(4,phone);
				    	ps.setDate(5, sd);
				    	
				    	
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



			
			
			
			
			
	//METHOD FOR FEEDBACK
public int addFeedback(Feedback f)
	
	{
		int rowStatus=0;
		String name=f.getName();
		String email=f.getEmail();
		String remark=f.getRemark();
		int rating=f.getRating();
		
		System.out.println(name+email+remark+rating);
		
		
		Connection con=DBConnection.createConnection();
		
		PreparedStatement ps=null;
		// email checking to overwrite the feedback if same email 
		
		boolean emailStatus=checkEmail(email);
		
		if(emailStatus==false)//  email not present in feedback table
		{
		
        java.util.Date d =new java.util.Date();
		
		java.sql.Date sd= new java.sql.Date(d.getTime());//gives sql dates
		
		
		
		String insertQuery="insert into feedback(name,email, rating, remark) values(?,?,?,?)";
	    
		
	    try {
	    	
	    	ps=con.prepareStatement(insertQuery);
	    	
	    	//it passes the query to Rdbms and DB compiler->complie the query
	    	//complied query gets stored into buffer 
	    	//and the address of that buffer is assigned to ps
	    	
	    	//Data insertion task is carried by ps 
	    	
	    	 // name is the value fetched from bean class
	    	ps.setString(1,name);
	    	ps.setString(2,email);
	    	ps.setInt(3,rating); 
	    	ps.setString(4,remark);
	    	
	    	
	    	
	    	
	    	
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
	    	
	    	/*if(con!=null)
	           con.close();*/
	    }
	    	catch(SQLException se)
	    	{
	    		se.printStackTrace();
	    	}
	    }
		}//if close for email checking
	    	
		else //email present so just update the feedback in table when status is true
		{
		
			String updateFeedback="update feedback set rating=?,remark=? where email=?";
			
			java.util.Date d =new java.util.Date();
			java.sql.Date sd= new java.sql.Date(d.getTime());//gives sql dates
			
			try {
				
				ps=con.prepareStatement(updateFeedback);
				
				ps.setInt(1,rating);
				ps.setString(2,remark);
				ps.setString(3, email);
				
				System.out.println("generated query is"+ps);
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
		    	
				
				  if(con!=null) con.close();
				 
		    }
		    	catch(SQLException se)
		    	{
		    		se.printStackTrace();
		    	}
		    }
		    	
			

		}
		 	
		
  return rowStatus;
	}

//METHOD FOR EMAIL CHECKING IN FEEDBACK TABLE 

	public boolean checkEmail(String email)
	{
		
		Connection con=DBConnection.createConnection();
		String searchQuery="select email from feedback  where email =?";
			PreparedStatement ps=null;
		ResultSet rs=null;
		
		try {
			ps=con.prepareStatement(searchQuery);
			ps.setString(1, email);
			
			rs=ps.executeQuery();
			
			if(rs.next()==true)
				return true;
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
		
	
	return false;
	}
}