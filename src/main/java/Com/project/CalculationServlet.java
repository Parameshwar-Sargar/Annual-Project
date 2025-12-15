package Com.project;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.time.LocalDate;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/CalculationServlet")
public class CalculationServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int birthdayCount = 0;
        int anniversaryCount = 0;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            // Connect to the database
            Connection con = ConnectionFactory.myconnection();

            // Get current date's month and day
            LocalDate today = LocalDate.now();
            int currentMonth = today.getMonthValue();
            int currentDay = today.getDayOfMonth();

            // SQL query to count birthdays today
            String birthdayQuery = "SELECT COUNT(*) FROM client WHERE MONTH(date_of_birthday) = ? AND DAY(date_of_birthday) = ?";
            PreparedStatement birthdayPst = con.prepareStatement(birthdayQuery);
            birthdayPst.setInt(1, currentMonth);
            birthdayPst.setInt(2, currentDay);
            ResultSet birthdayRs = birthdayPst.executeQuery();

            if (birthdayRs.next()) {
                birthdayCount = birthdayRs.getInt(1);
            }

            // SQL query to count anniversaries today
            String anniversaryQuery = "SELECT COUNT(*) FROM eventmanagement.anniversary WHERE MONTH(marriage_date) = ? AND DAY(marriage_date) = ?";
            PreparedStatement anniversaryPst = con.prepareStatement(anniversaryQuery);
            anniversaryPst.setInt(1, currentMonth);
            anniversaryPst.setInt(2, currentDay);
            ResultSet anniversaryRs = anniversaryPst.executeQuery();

            if (anniversaryRs.next()) {
                anniversaryCount = anniversaryRs.getInt(1);
            }

            // Set attributes to pass to JSP
            request.setAttribute("birthdayCount", birthdayCount);
            request.setAttribute("anniversaryCount", anniversaryCount);

            // Clean up resources
            birthdayRs.close();
            birthdayPst.close();
            anniversaryRs.close();
            anniversaryPst.close();
         

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
