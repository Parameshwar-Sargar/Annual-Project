package Com.project;

public class User {
    private String name;
    private String date;
    private String phone;
    private int isActive;  // This field should exist

    // Constructor
    public User(String name, String date, String phone, int isActive) {
        this.name = name;
        this.date = date;
        this.phone = phone;
        this.isActive = isActive;
    }

	// Getters
    public String getName() {
        return name;
    }

    public String getDate() {
        return date;
    }

    public String getPhone() {
        return phone;
    }

    public int getIsActive() { // Make sure the getter method exists
        return isActive;
    }

    // Setters
    public void setName(String name) {
        this.name = name;
    }

    public void setDate(String date) {
        this.date = date;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public void setIsActive(int isActive) {
        this.isActive = isActive;
    }
}
