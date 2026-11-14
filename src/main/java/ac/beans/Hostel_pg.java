package ac.beans;

public class Hostel_pg 
{
  private int id;
  private String owner_email, name, phone, city, address, type, pic, facilities, about_rooms;
  
  
  
  public Hostel_pg() {
	super();
	// TODO Auto-generated constructor stub
}
  public Hostel_pg(String owner_email, String name, String phone, String city, String address, String type, String pic,
		String facilities, String about_rooms)
  {
	super();
	this.owner_email = owner_email;
	this.name = name;
	this.phone = phone;
	this.city = city;
	this.address = address;
	this.type = type;
	this.pic = pic;
	this.facilities = facilities;
	this.about_rooms = about_rooms;
}
  public int getId() {
	return id;
  }
  public void setId(int id) {
	this.id = id;
  }
  public String getOwner_email() {
	return owner_email;
  }
  public void setOwner_email(String owner_email) {
	this.owner_email = owner_email;
  }
  public String getName() {
	return name;
  }
  public void setName(String name) {
	this.name = name;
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
  public String getAddress() {
	return address;
  }
  public void setAddress(String address) {
	this.address = address;
  }
  public String getType() {
	return type;
  }
  public void setType(String type) {
	this.type = type;
  }
  public String getPic() {
	return pic;
  }
  public void setPic(String pic) {
	this.pic = pic;
  }
  public String getFacilities() {
	return facilities;
  }
  public void setFacilities(String facilities) {
	this.facilities = facilities;
  }
  public String getAbout_rooms() {
	return about_rooms;
  }
  public void setAbout_rooms(String about_rooms) {
	this.about_rooms = about_rooms;
  }
  
  
}
