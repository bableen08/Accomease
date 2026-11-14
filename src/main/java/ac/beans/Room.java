package ac.beans;

public class Room
{
	int room_id, id;
	String room_type, room_facilities, room_video;
	double charges;

	public Room( String room_type, double charges, String room_facilities, String room_video)
	{
		super();
		
		this.room_type = room_type;
		this.charges = charges;
		this.room_facilities = room_facilities;
		this.room_video = room_video;
	}

	public Room() {
		super();
	}

	public int getRoom_id() {
		return room_id;
	}
	public void setRoom_id(int room_id) {
		this.room_id = room_id;
	}
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public String getRoom_type() {
		return room_type;
	}
	public void setRoom_type(String room_type) {
		this.room_type = room_type;
	}
	public double getCharges() {
		return charges;
	}
	public void setCharges(double charges) {
		this.charges = charges;
	}
	public String getRoom_facilities() {
		return room_facilities;
	}
	public void setRoom_facilities(String room_facilities) {
		this.room_facilities = room_facilities;
	}
	public String getRoom_video() {
		return room_video;
	}
	public void setRoom_video(String room_video) {
		this.room_video = room_video;
	}
}