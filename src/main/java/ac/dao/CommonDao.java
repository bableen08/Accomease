package ac.dao;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import ac.beans.Contact;
import ac.database.DBConnection;

public class CommonDao 
{

	public int addContact(Contact c)
	{
		
		int rowStatus=0;
		String name=c.getName();
		String email=c.getEmail();
		String phone=c.getPhone();
		String question=c.getQuestion();
		
		System.out.println(name+email+phone+question);
		
		Connection con = DBConnection.createConnection();

		java.util.Date d = new java.util.Date();
		java.sql.Date sd = new java.sql.Date(d.getTime());

		String insertQuery = "insert into contact( email, name, phone, question,date) values (?,?,?,?,?)";

		PreparedStatement ps = null;

		try {

			ps = con.prepareStatement(insertQuery);

			ps.setString(1, name); // name is the value fetched from bean class
			ps.setString(2, email);
			ps.setString(3, phone);
			ps.setString(4, question);

			ps.setDate(5, sd);

			rowStatus = ps.executeUpdate();

		}

		catch (SQLException se) {
			se.printStackTrace();
		}

		finally {

			try {
				if (ps != null)
					ps.close();
				if (con != null)
					con.close();
			} catch (SQLException se) {

				se.printStackTrace();
			}
		}
		
		
		
		return rowStatus;
	}
}
