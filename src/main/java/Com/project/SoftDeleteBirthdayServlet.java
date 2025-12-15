package Com.project;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/softDeleteBirthday")
public class SoftDeleteBirthdayServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver"); 
            Connection con = ConnectionFactory.myconnection();
            PreparedStatement ps = con.prepareStatement("UPDATE client SET is_active = 0 WHERE username = ?");
            ps.setString(1, username);
            int result = ps.executeUpdate();
            
            if (result > 0) {
                response.setContentType("application/json");
                PrintWriter out = response.getWriter();
                out.print("{\"success\": true, \"username\": \"" + username + "\"}");
                out.flush();
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.setContentType("application/json");
            response.getWriter().print("{\"success\": false}");
        }
    }
}
