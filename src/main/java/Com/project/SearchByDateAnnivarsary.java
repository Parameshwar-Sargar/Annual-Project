package Com.project;

import java.io.IOException;
import java.sql.*;
import java.util.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/SearchByDateAnnivarsaryServlet")
public class SearchByDateAnnivarsary extends HttpServlet {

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
                "SELECT * FROM anniversary WHERE marriage_date = ?"
            );
            ps.setString(1, date);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Map<String, String> row = new HashMap<>();
                row.put("husband_name", rs.getString("husband_name"));
                row.put("wife_name", rs.getString("wife_name"));
                row.put("marriage_date", rs.getString("marriage_date"));
                results.add(row);
            }

            request.setAttribute("results", results);
            request.getRequestDispatcher("SeeByDateAnnivarsary.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error: " + e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }
}
