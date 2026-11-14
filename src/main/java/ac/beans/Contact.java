package ac.beans;

public class Contact 

{
private String name,email, phone,question;

private int id;



public int getId() {
	return id;
}



public void setId(int id) {
	this.id = id;
}



public Contact(String name, String email, String phone, String question)
{
	super(); 
	
	this.name = name;
	this.email = email;
	this.phone = phone;
	this.question = question;
}



public Contact() 
{
	super();
	// TODO Auto-generated constructor stub
}



public String getName() 
{
	return name;
}

public void setName(String name)
{
	this.name = name;
	
}

public String getEmail()
{
	return email;
}

public void setEmail(String email)
{
	this.email = email;
}

public String getPhone() 
{
	return phone;
}

public String getQuestion() {
	return question;
}



public void setQuestion(String question) {
	this.question = question;
}



public void setPhone(String phone) 
{
	this.phone = phone;
}


}
