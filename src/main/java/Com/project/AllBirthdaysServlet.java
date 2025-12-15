package Com.project;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.RequestDispatcher;

@WebServlet("/AllBirthdaysServlet")
public class AllBirthdaysServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<User> allBirthdays = new ArrayList<>();

        try (Connection con = ConnectionFactory.myconnection()) {
            String query = "SELECT name, birthday, phone FROM client";
            try (PreparedStatement ps = con.prepareStatement(query);
                 ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    allBirthdays.add(new User(rs.getString("name"), rs.getString("birthday"), rs.getString("phone"), 0));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("allBirthdays", allBirthdays);
        RequestDispatcher dispatcher = request.getRequestDispatcher("allBirthdays.jsp");
        dispatcher.forward(request, response);
    }
}
