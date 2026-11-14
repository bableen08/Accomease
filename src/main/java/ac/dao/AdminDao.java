package ac.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import ac.beans.Contact;
import ac.beans.Feedback;
import ac.beans.Hostel_pg;
import ac.beans.Owner;
import ac.beans.User;
import ac.database.DBConnection;



public class AdminDao 
{
	/*
	 * pulic int totalHostelPG {
	 * 
	 * select count(*) from hostel_pg_details; }
	 * 
	 */
	//method for admin login //
	
	
	public boolean login (String email,String password)
	{
		
		if(email.equalsIgnoreCase("admin@gmail.com") && password.equals("1234"))
			return true;
		else
			return false;
				
	}
	
	
	//------Method for all_contacts-----
		public ArrayList<Contact> allContacts()
		{
			//object creation of Arraylist(Basket) that will hold the object of contact bean 
			ArrayList<Contact> contactList=new ArrayList<Contact>();//generics or generalised form
			
			Contact c=null;
			Connection con=DBConnection.createConnection();
			
			String selectQuery="select * from contact order by date desc";
			PreparedStatement ps=null;
			ResultSet rs=null;
			
			try {
				
				ps=con.prepareStatement(selectQuery);
				rs=ps.executeQuery(); //only for select
				//rs is used to hold the address of the dataset returned by select query 
			while (rs.next()) //it is used to check whether there is data and if data is present, it will put the cursor at that row.
			{
				
				String userName=rs.getString("Name"); //name is the column name of table
				String userEmail=rs.getString("Email");
				String userPhone=rs.getString("Phone");
				String userQuestion=rs.getString("Question");
				System.out.println(userName+userEmail+userPhone+userQuestion);
				
				//object creation of contact bean with filling the value that is coming from table now
				c=new Contact(userName, userEmail, userPhone, userQuestion);
				c.setId(rs.getInt("id"));
				
				//add this object into a collection (data structure) Arraylist->Growable array
				//HashMap,TreeMap,HashSet,TreeSet,ArrayList->Collection Framework
				
				contactList.add(c);//adding object of Contact bean into basket
			}
				
		}
			
			catch(SQLException se) {
				
				se.printStackTrace();
			}
			//it is used to check whether there is data ,if yes it will put the cursor on that row
			
			
			
			finally {
				try {
					
					if(rs!=null)
						rs.close();
					if(ps!=null)
						ps.close();
					if(con!=null)
						con.close();
					
				}
				catch(SQLException se) {
					se.printStackTrace();
				}
			}
			return contactList;
		}//method ends





//---------Method for all_feedbacks-------

	public ArrayList<Feedback> allFeedbacks()
	{
		//object creation of Arraylist(Basket) that will hold the object of contact bean 
				ArrayList<Feedback> feedbackList=new ArrayList<Feedback>();//generics or generalised form
				
				Feedback f=null;
		Connection con=DBConnection.createConnection();
		
		String selectQuery="select * from feedback";
		PreparedStatement ps=null;
		ResultSet rs=null;
		
		try {
			
			ps=con.prepareStatement(selectQuery);
			rs=ps.executeQuery(); //only for select
			//rs is used to hold the address of the dataset returned by select query 
		while (rs.next()) //it is used to check whether there is data and if data is present, it will put the cursor at that row.
		{
			
			String userName=rs.getString("Name"); //name is the column name of table
			String userEmail=rs.getString("Email");
			String userRemark=rs.getString("Remark");
			int userRating=rs.getInt("Rating");
			System.out.println(userName+userEmail+userRemark+userRating);
			//object creation of contact bean with filling the value that is coming from table now
			f=new Feedback(userName, userEmail, userRemark, userRating);
			//((Feedback) f).setId(rs.getInt("id"));
			
			
			//add this object into a collection (data structure) Arraylist->Growable array
			//HashMap,TreeMap,HashSet,TreeSet,ArrayList->Collection Framework
			
			feedbackList.add(f);//adding object of Contact bean into basket
			
			
		}
			
	}
		
		catch(SQLException se) {
			
			se.printStackTrace();
		}
		
		//it is used to check whether there is data ,if yes it will put the cursor on that row
		
		
		finally {
			try {
				
				if(rs!=null)
					rs.close();
				if(ps!=null)
					ps.close();
				if(con!=null)
					con.close();
				
			}
			catch(SQLException se) {
				se.printStackTrace();
			}
		}
		return feedbackList;
}
	
	
	
	
	/*--------method for all_owners--------*/
	
	
	public ArrayList<Owner> allOwners()
	{
		
        ArrayList<Owner>ownerList=new ArrayList<Owner>();
		
		Owner o=null; //Bean class reference variable
		Connection con=DBConnection.createConnection();
		
		String selectQuery="select * from owner order by date desc";
		PreparedStatement ps=null;
		ResultSet rs=null;
		
		try {
			
			ps=con.prepareStatement(selectQuery);
			rs=ps.executeQuery(); //only for select
			//rs is used to hold the address of the dataset returned by select query 
		while (rs.next()) //it is used to check whether there is data and if data is present, it will put the cursor at that row.
		{
			
			String userEmail = rs.getString("email");
			String userPassword = rs.getString("password");
			String userName = rs.getString("name");
			String userPhone = rs.getString("phone");
			String userCity = rs.getString("city");
			
			
			System.out.println(userEmail+userPassword+userName+userPhone+userCity);
			
			
			o = new Owner(userEmail, userPassword, userName, userPhone, userCity);

			ownerList.add(o);
			
		}
			
	}
		
		catch(SQLException se) {
			
			se.printStackTrace();
		}
		
		finally {
			try {
				
				if(rs!=null)
					rs.close();
				if(ps!=null)
					ps.close();
				if(con!=null)
					con.close();
			}
			catch(SQLException se) {se.printStackTrace();}
			}
		
		
		return ownerList;
	}
	
	
/*--------method for all_users--------*/
	
	
	public ArrayList<User> allUsers()
	{
		
        ArrayList<User>userList=new ArrayList<User>();
		
        User u=null; //Bean class reference variable
		Connection con=DBConnection.createConnection();
		
		String selectQuery="select * from user order by date desc";
		PreparedStatement ps=null;
		ResultSet rs=null;
		
		try {
			
			ps=con.prepareStatement(selectQuery);
			rs=ps.executeQuery(); //only for select
			//rs is used to hold the address of the dataset returned by select query 
		while (rs.next()) //it is used to check whether there is data and if data is present, it will put the cursor at that row.
		{
			
			String userEmail = rs.getString("user_email");
			String userPassword = rs.getString("password");
			String userName = rs.getString("name");
			String userPhone = rs.getString("phone");
			
			
			
			System.out.println(userEmail+userPassword+userName+userPhone);
			
			
			u = new User(userEmail, userPassword, userName, userPhone);

			userList.add(u);
			
		}
			
	}
		
		catch(SQLException se) {
			
			se.printStackTrace();
		}
		
		finally {
			try {
				
				if(rs!=null)
					rs.close();
				if(ps!=null)
					ps.close();
				if(con!=null)
					con.close();
			}
			catch(SQLException se) {se.printStackTrace();}
			}
		
		
		return userList;
	}

	// Method for Delete contacts by admin from all contacts//


	public int deleteContact(String[] idArray)
	{
		  int status=0;
		
		    Connection con = DBConnection.createConnection();
		    PreparedStatement ps = null;

		    String deleteQuery ="delete from contact where id=?";
		    
		    //BATCH PROCESSING 	

		
		    try {
		    	con.setAutoCommit(false);// keeping false so that half data doesn't get deleted either all or none 

		        ps = con.prepareStatement(deleteQuery);
		        
		        for(int i=0;i<idArray.length;i++)
		        {
		        	int id=Integer.parseInt(idArray[i]);
		        	
		        	ps.setInt(1, id);
		        	ps.addBatch();//keep inside a buffer
		        	System.out.println("generated queries "+ps);

		        }
		        
		        //batch execution
		        int[] rowStatus=ps.executeBatch();
		        
		        int flag=0;
		        for(int data:rowStatus)
		        {
		        	//System.out.println(data);
		        	if (data<0)
		        	{
		        		flag=1;
		        		break;
		        	}
		        
		        }
		        // TO CHECK FOR SUCCESSFUL BATCH EXCUTION
		        
		        if(flag==0)
		        {
		        	status=1;
		        	con.setAutoCommit(true); //con.commit() is a function used for same .
		        }
		        
		        
		        
		    }
		        catch (SQLException se) 
		        {
		            se.printStackTrace();
		        } finally {

		            try {

		                if (ps != null)
		                    ps.close();

		                if (con != null)
		                    con.close();

		            } catch (SQLException se) {
		                se.printStackTrace();
		            }
		        }

		       
		
		return status;

	}



	//Method for Delete feedbacks by admin from all feedbacks//


	public int deleteFeedback(String[] idArray)
	{
		  int status=0;
		
		    Connection con = DBConnection.createConnection();
		    PreparedStatement ps = null;

		    String deleteQuery ="delete from feedback where id=?";
		    
		    //BATCH PROCESSING 	

		
		    try {
		    	con.setAutoCommit(false);// keeping false so that half data doesn't get deleted either all or none 

		        ps = con.prepareStatement(deleteQuery);
		        
		        for(int i=0;i<idArray.length;i++)
		        {
		        	int id=Integer.parseInt(idArray[i]);
		        	
		        	ps.setInt(1, id);
		        	ps.addBatch();//keep inside a buffer
		        	System.out.println("generated queries "+ps);

		        }
		        
		        //batch execution
		        int[] rowStatus=ps.executeBatch();
		        
		        int flag=0;
		        for(int data:rowStatus)
		        {
		        	//System.out.println(data);
		        	if (data<0)
		        	{
		        		flag=1;
		        		break;
		        	}
		        
		        }
		        // TO CHECK FOR SUCCESSFUL BATCH EXCUTION
		        
		        if(flag==0)
		        {
		        	status=1;
		        	con.setAutoCommit(true); //con.commit() is a function used for same .
		        }
		        
		        
		        
		    }
		        catch (SQLException se) 
		        {
		            se.printStackTrace();
		        } finally {

		            try {

		                if (ps != null)
		                    ps.close();

		                if (con != null)
		                    con.close();

		            } catch (SQLException se) {
		                se.printStackTrace();
		            }
		        }

		       
		
		return status;

	}
	
	
}