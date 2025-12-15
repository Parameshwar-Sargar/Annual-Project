package Com.project;

import java.io.IOException;
import java.io.PrintWriter;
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

@WebServlet("/getDeletedUsers")
public class GetDeletedUsersServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<String> deletedUsers = new ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = ConnectionFactory.myconnection();
            PreparedStatement ps = con.prepareStatement("SELECT username FROM client WHERE is_active = 0");
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                deletedUsers.add(rs.getString("username"));
            }
            
            response.setContentType("application/json");
            PrintWriter out = response.getWriter();
            StringBuilder json = new StringBuilder();
            json.append("{\"deletedUsers\": [");

            for (int i = 0; i < deletedUsers.size(); i++) {
                json.append("\"").append(deletedUsers.get(i)).append("\"");
                if (i < deletedUsers.size() - 1) {
                    json.append(",");
                }
            }

            json.append("]}");

            out.print(json.toString());  // ✅ Corrected: Use only one PrintWriter
            out.flush();  // ✅ Corrected: Only one flush is needed

        } catch (Exception e) {
            e.printStackTrace();
            response.setContentType("application/json");
            response.getWriter().print("{\"deletedUsers\": []}");
        }
    }
}
