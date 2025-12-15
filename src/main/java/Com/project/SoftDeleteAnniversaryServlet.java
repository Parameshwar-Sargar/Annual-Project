package Com.project;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/SoftDeleteAnniversaryServlet")
public class SoftDeleteAnniversaryServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String husbandPhone = request.getParameter("husbandPhone");

        try (Connection con = ConnectionFactory.myconnection();
             PreparedStatement ps = con.prepareStatement("UPDATE anniversary SET is_active = 0 WHERE husband_phone = ?")) {

            ps.setString(1, husbandPhone);
            int result = ps.executeUpdate();

            response.setContentType("application/json");
            response.getWriter().print("{\"success\": " + (result > 0) + "}");
        } catch (Exception e) {
            e.printStackTrace();
            response.setContentType("application/json");
            response.getWriter().print("{\"success\": false}");
        }
    }
}
