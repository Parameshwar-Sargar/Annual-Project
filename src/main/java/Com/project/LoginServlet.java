package Com.project;

import java.io.IOException;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
     
        String username = req.getParameter("username");
        String password = req.getParameter("password");

        DatabaseLogics dl = new DatabaseLogics();
        int result = dl.checkresult(username, password);

        if (result >= 1) {
            
            // Create or retrieve existing session
            HttpSession session = req.getSession(true);
            
            // Store username in session
            session.setAttribute("username", username);
            
            // Keep session forever (until the server is restarted)
//            session.setMaxInactiveInterval(-1); // -1 means never expire

            System.out.println("User " + username + " logged in. Session ID: " + session.getId());

            // Redirect to index.jsp after login
            resp.sendRedirect("index.jsp");

        } else {
            req.setAttribute("Errormag", "Check Your Info Please!");
            RequestDispatcher rd = req.getRequestDispatcher("login_page.jsp");
            rd.forward(req, resp);
        }
    }
}
