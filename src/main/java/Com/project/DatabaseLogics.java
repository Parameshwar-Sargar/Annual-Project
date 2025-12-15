package Com.project;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.http.HttpSession;

public class DatabaseLogics {
	
	
	
public  void adduser(String username, String password, String number) {
	
	try {
		
		Class.forName("com.mysql.cj.jdbc.Driver");
	Connection	con= ConnectionFactory.myconnection();
	
	PreparedStatement pd = con.prepareStatement("Insert into users(username,phone_number,password)values(?,?,?)");
	
	pd.setString(1, username);
	pd.setString(2, number);
	pd.setString(3, password);
	
    int re = pd.executeUpdate();
    System.out.println(re);
	
 
		
	}catch (Exception e) {
		System.out.println(e);
	}
	
}

public static int checkresult(String username, String password) {
    int count = 0; // Default value

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = ConnectionFactory.myconnection();

        // SQL query to check user credentials
        String sql = "SELECT COUNT(*) FROM users WHERE username = ? AND password = ?";
        PreparedStatement pd = con.prepareStatement(sql);
        pd.setString(1, username);
        pd.setString(2, password);

        ResultSet rs = pd.executeQuery();

        if (rs.next()) { 
            count = rs.getInt(1);  // Retrieve count result
        }

        // Close resources to prevent memory leaks
        rs.close();
      
    

    } catch (Exception e) {   
        e.printStackTrace(); // Print the error stack trace for debugging
    }
    
    return count;
}




public static void addBirthdate(String username,String Birthdate, String number , String user) {
	try {
		Class.forName("com.mysql.cj.jdbc.Driver");
		Connection	con= ConnectionFactory.myconnection();
		
	

        PreparedStatement pd = con.prepareStatement("INSERT INTO client ( user,username, date_of_birthday, phone_number) VALUES (?, ?, ?, ?)");
        pd.setString(1, user);
        pd.setString(2, username);
        pd.setString(3, Birthdate);
        pd.setString(4, number);

        int rd = pd.executeUpdate();
        System.out.println(rd + " record(s) inserted.");
        
        
	}catch (Exception e) {   
		System.out.println(e);
	}
		
}


public static List<User> selectAllBirthdate(String loggedInUser) {
    List<User> birthdateList = new ArrayList<>();

    try {
       
        Class.forName("com.mysql.cj.jdbc.Driver");

     
        Connection con = ConnectionFactory.myconnection();

        
        PreparedStatement pd = con.prepareStatement("SELECT username, date_of_birthday, phone_number FROM client WHERE user = ?");
        pd.setString(1, loggedInUser);  

       
        ResultSet rs = pd.executeQuery();

        while (rs.next()) {
             
            birthdateList.add(new User(rs.getString("username"),rs.getString("date_of_birthday"),rs.getString("phone_number"), 1));
        }
        return birthdateList;
        
     

    } catch (Exception e) {   
        System.out.println("Error: " + e);
    }

    return null;
}
        
   
public int updateBirthday(String loginUsername,String name, String birthdate, String phone) {

    try {
    	// Load MySQL driver
        Class.forName("com.mysql.cj.jdbc.Driver");
        
        Connection con = ConnectionFactory.myconnection();
        PreparedStatement ps = con.prepareStatement("UPDATE client SET date_of_birthday=?, phone_number=? WHERE username=?");
        
        // ✅ Debugging Statements
        System.out.println("Attempting to update record...");
        System.out.println("name: " + name);
        System.out.println("Birthdate: " + birthdate);
        System.out.println("Phone: " + phone);

        // ✅ Set values
        ps.setString(1, birthdate);
        ps.setString(2, phone);
        ps.setString(3, name);

        // ✅ Execute update
        int result = ps.executeUpdate();
        System.out.println("Update Result: " + result);  // ✅ Check how many rows were affected

       return result;

    } catch (Exception e) {
        e.printStackTrace();  
    }
    return 0;
    
}

public List<User> getAllUsers() {
    List<User> users = new ArrayList<>();
    try (
    		
    		
            Connection con = ConnectionFactory.myconnection();
         PreparedStatement stmt = con.prepareStatement("SELECT name, date, phone, is_active FROM birthdate_table")) {

        ResultSet rs = stmt.executeQuery();
        while (rs.next()) {
            User user = new User(
                rs.getString("name"),
                rs.getString("date"),
                rs.getString("phone"),
                rs.getInt("is_active")  // Fetch is_active column
            );
            users.add(user);
        }
    } catch (SQLException e) {
        e.printStackTrace();
    }
    return users;
}
public void addAnniversary(String wifeName, String husbandName, String marriageDate, 
        String husbandNumber, String wifeNumber, String username) {
try {
Connection conn = ConnectionFactory.myconnection();
String sql = "INSERT INTO anniversary (wife_name, husband_name, marriage_date, husband_number, wife_number, username) VALUES (?, ?, ?, ?, ?, ?)";
PreparedStatement stmt = conn.prepareStatement(sql);
stmt.setString(1, wifeName);
stmt.setString(2, husbandName);
stmt.setString(3, marriageDate);
stmt.setString(4, husbandNumber);
stmt.setString(5, wifeNumber);
stmt.setString(6, username); // Store username in DB

stmt.executeUpdate();


System.out.println("Anniversary registered successfully for user: " + username);
} catch (Exception e) {
e.printStackTrace();
}
}
public List<Anniversary> selectAllAnniversaries(String loggedInUser) {
    List<Anniversary> anniversaryList = new ArrayList<>();

    try {
        // Load MySQL driver
        Class.forName("com.mysql.cj.jdbc.Driver");

        // Establish a database connection
        Connection con = ConnectionFactory.myconnection();

        // Prepare SQL statement
        PreparedStatement pd = con.prepareStatement("SELECT wife_name, husband_name, marriage_date, husband_number, wife_number FROM anniversary WHERE username = ?");
        pd.setString(1, loggedInUser);

        // Execute query
        ResultSet rs = pd.executeQuery();

        // Process result set
        while (rs.next()) {
            anniversaryList.add(new Anniversary(
                rs.getString("wife_name"),
                rs.getString("husband_name"),
                rs.getString("marriage_date"),
                rs.getString("husband_number"),
                rs.getString("wife_number"),
                1  // Assuming 1 means active status
            ));
        }
    } catch (Exception e) {   
        System.out.println("Error: " + e);
    }

    return anniversaryList;
}
public int updateAnniversary(String loggedInUser, String husbandName, String wifeName, String marriageDate,
        String husbandPhone, String wifePhone) {
try {
// Load MySQL driver
Class.forName("com.mysql.cj.jdbc.Driver");

// Establish database connection
Connection con = ConnectionFactory.myconnection();
PreparedStatement ps = con.prepareStatement("UPDATE anniversary SET marriage_date=?, husband_number=?, wife_number=? WHERE username=? AND husband_name=? AND wife_name=?");

// ✅ Debugging Statements
System.out.println("Attempting to update anniversary record...");
System.out.println("Husband Name: " + husbandName);
System.out.println("Wife Name: " + wifeName);
System.out.println("Marriage Date: " + marriageDate);
System.out.println("Husband Phone: " + husbandPhone);
System.out.println("Wife Phone: " + wifePhone);
System.out.println("Logged-in User: " + loggedInUser);

// ✅ Set values
ps.setString(1, marriageDate);
ps.setString(2, husbandPhone);
ps.setString(3, wifePhone);
ps.setString(4, loggedInUser);
ps.setString(5, husbandName);
ps.setString(6, wifeName);

// ✅ Execute update
int result = ps.executeUpdate();
System.out.println("Update Result: " + result); // ✅ Check how many rows were affected

return result;

} catch (Exception e) {
e.printStackTrace();
}
return 0;
}




}
//}
//public List<String> getAllBirthdays(String username) {
//    List<String> birthdateList = new ArrayList<>();
//    try {
//        Connection con = ConnectionFactory.myconnection();
//        PreparedStatement ps = con.prepareStatement("SELECT date_of_birthday, phone_number FROM client WHERE username = ?");
//        
//        ps.setString(1, username);
//        ResultSet rs = ps.executeQuery();
//
//        while (rs.next()) {
//            String record = "Name: " + username + ", Birthdate: " + rs.getString("date_of_birthday") + ", Phone: " + rs.getString("phone_number");
//            birthdateList.add(record);
//        }
//    
//    } catch (Exception e) {
//        e.printStackTrace();
//    }
//    return birthdateList;
//}


