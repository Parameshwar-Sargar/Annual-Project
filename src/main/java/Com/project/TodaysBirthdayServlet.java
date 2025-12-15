package Com.project;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.RequestDispatcher;

@WebServlet("/TodaysBirthdayServlet") 
public class TodaysBirthdayServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<User> todayBirthdays = new ArrayList<>();

        try {
        	Class.forName("com.mysql.cj.jdbc.Driver");
            // Connect to the database
            Connection con = ConnectionFactory.myconnection();

            // Get current date's month and day
            LocalDate today = LocalDate.now();
            int currentMonth = today.getMonthValue();
            int currentDay = today.getDayOfMonth();

            // SQL query to fetch today's birthdays
            String query = "SELECT username, date_of_birthday, phone_number FROM client WHERE MONTH(date_of_birthday) = ? AND DAY(date_of_birthday) = ?";
            PreparedStatement pst = con.prepareStatement(query);
            pst.setInt(1, currentMonth);
            pst.setInt(2, currentDay);
            ResultSet rs = pst.executeQuery();

            // Fetch results
            while (rs.next()) {
                String name = rs.getString("username");
                String birthdate = rs.getString("date_of_birthday"); // Ensure it's a DATE field in MySQL
                String phone = rs.getString("phone_number");

                // Add user to the list
                todayBirthdays.add(new User(name, birthdate, phone, 1)); // Assuming isActive = 1
            }

            // Store today's birthdays for TodaysBirthdays.jsp
            request.setAttribute("todayBirthdays", todayBirthdays);

            // Forward to TodaysBirthdays.jsp
            RequestDispatcher rd = request.getRequestDispatcher("TodaysBirthdays.jsp");
            rd.forward(request, response);

            // Close resources
            rs.close();
           

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
