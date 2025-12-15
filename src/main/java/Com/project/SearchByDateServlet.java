package Com.project;

import java.io.IOException;
import java.sql.*;
import java.util.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/SearchByDateServlet")
public class SearchByDateServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String date = request.getParameter("date");

        List<Map<String, String>> results = new ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/eventmanagement", 
                "root", "root"
            );

            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM client WHERE date_of_birthday = ?"
            );
            ps.setString(1, date);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Map<String, String> row = new HashMap<>();
                row.put("username", rs.getString("username"));
                row.put("phone_number", rs.getString("phone_number"));
                row.put("date_of_birthday", rs.getString("date_of_birthday"));
                results.add(row);
            }

            request.setAttribute("results", results);
            request.getRequestDispatcher("seeByDate.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error: " + e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }
}
