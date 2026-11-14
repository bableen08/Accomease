package ac.beans;

public class Owner 
{
	private int  id;
	private String name,email,password,phone,city,profile_pic;

	public Owner() 
	{
		super();
		// TODO Auto-generated constructor stub
	}

	public Owner(String name, String email, String password, String phone, String city)
	{
		super();
		this.name = name;
		this.email = email;
		this.password = password;
		this.phone = phone;
		this.city = city;
	}
	public int getID() {
		return id;
	}
	public int setID() {
		return id;
	}
	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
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

	public String getCity() {
		return city;
	}

	public void setCity(String city) {
		this.city = city;
	}

	public String getProfile_pic() {
		return profile_pic;
	}

	public void setProfile_pic(String profile_pic) {
		this.profile_pic = profile_pic;
	}
	
	
	
	
	
	
	

}
