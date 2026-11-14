package ac.beans;

public class User {
	
	private String user_email,password,name,phone;
	
	

	public User() {
		super();
		// TODO Auto-generated constructor stub
	}

	public User(String user_email, String password,String name, String phone) {
		super();
		
		this.user_email = user_email;
		this.password = password;
		this.name = name;
		this.phone = phone;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getEmail() {
		return user_email;
	}

	public void setEmail(String user_email) {
		this.user_email = user_email;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public String getPhone() {
		return phone;
	}

	public void setPhone(String phone) {
		this.phone = phone;
	}
	

}
