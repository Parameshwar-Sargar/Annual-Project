package Com.project;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/SelectAllServlet")
public class SelectAllServlet extends HttpServlet {
	
 @Override
 
protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    HttpSession session = req.getSession(false);  // Get existing session
    String loggedInUser = (session != null) ? (String) session.getAttribute("username") : null;

    if (loggedInUser == null) {
        // Redirect to login if no user is logged in
        resp.sendRedirect("login_page.jsp");
        return;
    }

    // Fetch birthdate records for the logged-in user
    DatabaseLogics dl = new DatabaseLogics();
    List<User> birthdates = dl.selectAllBirthdate(loggedInUser);
    System.out.println("i am aslo in");
    // Pass data to JSP
    req.setAttribute("birthdateList", birthdates);
    RequestDispatcher rd = req.getRequestDispatcher("show_birthdates.jsp");
    rd.forward(req, resp);
}
}
