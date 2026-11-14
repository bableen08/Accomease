package ac.database;
import java.sql.*;
import java.util.ResourceBundle;//to read properties file
public class DBConnection 
{

	private static Connection con;
	
	private static ResourceBundle rb;//properties file
	
	public static Connection createConnection()// returning the address of connected database
	{
		//add these lines for properties file and uncomment the last main method for testing then comment
		rb=ResourceBundle.getBundle("ac/database/dbinfo");
		//System.out.println(rb);
		String dbUser=rb.getString("db.userId");
		String dbPass=rb.getString("db.userPass");
		String dbUrl=rb.getString("db.url");
		String slogan=rb.getString("db.slogan");
		System.out.println(dbUser+"pass"+dbPass+dbUrl+slogan);
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");//forNmae is FACTORY method (creates the object implicitly)
			
			//con=DriverManager.getConnection("jdbc:mysql://localhost:3306/college_db","root","123456");
			con=DriverManager.getConnection(dbUrl,dbUser,dbPass);
			//sub-protocol
			//local host-> name or IP address of the machine where DB is installed 
			//3306-> port number - logical number of database on which DB listens requests
		}
		catch(ClassNotFoundException|SQLException se) 
		{
		  se.printStackTrace();	
		}
		return con;
	}
	//MAKE A PROPERTIES FILE IN THIS FOLDER n here import util package 
	/*
	 * public static void main(String[] args) { Connection
	 * con=DBConnection.createConnection();
	 * 
	 * System.out.println(con);
	 * 
	 * }
	 */
	
	
}
