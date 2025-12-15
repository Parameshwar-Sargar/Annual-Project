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

@WebServlet("/TodaysAnniversaryServlet")
public class TodaysAnniversaryServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<UserForAnnivarsry> todayAnniversaries = new ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            // Connect to the database
            Connection con = ConnectionFactory.myconnection();

            // Get current date's month and day
            LocalDate today = LocalDate.now();
            int currentMonth = today.getMonthValue();
            int currentDay = today.getDayOfMonth();

            // SQL query to fetch today's anniversaries
            String query = "SELECT husband_name, wife_name, marriage_date, husband_number, wife_number FROM eventmanagement.anniversary WHERE MONTH(marriage_date) = ? AND DAY(marriage_date) = ?";
            PreparedStatement pst = con.prepareStatement(query);
            pst.setInt(1, currentMonth);
            pst.setInt(2, currentDay);
            ResultSet rs = pst.executeQuery();

            // Fetch results and add to list
            while (rs.next()) {
                String husbandName = rs.getString("husband_name");
                String wifeName = rs.getString("wife_name");
                String marriageDate = rs.getString("marriage_date"); 
                String husbandNumber = rs.getString("husband_number");
                String wifeNumber = rs.getString("wife_number");

                // Add user to the correct list
                todayAnniversaries.add(new UserForAnnivarsry(husbandName, wifeName, marriageDate, husbandNumber, wifeNumber));
            }

            // Store today's anniversaries for JSP
            request.setAttribute("todayAnniversaries", todayAnniversaries);

            // Print the list for debugging
            System.out.println("Today's Anniversaries:");
            for (UserForAnnivarsry user : todayAnniversaries) {
                System.out.println("Husband Name: " + user.getHusbandName());
                System.out.println("Wife Name: " + user.getWifeName());
                System.out.println("Marriage Date: " + user.getMarriageDate());
                System.out.println("Husband Number: " + user.getHusbandNumber());
                System.out.println("Wife Number: " + user.getWifeNumber());
                System.out.println("----------------------------");
            }

            // Forward to TodaysAnniversaries.jsp
            RequestDispatcher rd = request.getRequestDispatcher("/todaysAnniversary.jsp");
            rd.forward(request, response);

            // Clean up resources
            rs.close();
            pst.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
