package Com.project;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


public class RegisterAnniversaryServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

    	System.out.println("the dopost method call");
        String user1 = null;
        String wifeName = req.getParameter("wifeName");
        String husbandName = req.getParameter("husbandName");
        String marriageDate = req.getParameter("marriageDate");
        String husbandNumber = req.getParameter("husbandNumber");
        String wifeNumber = req.getParameter("wifeNumber");

        // Get existing session
        HttpSession session = req.getSession(false);

        if (session != null) {
            user1 = (String) session.getAttribute("username"); // Retrieve username from session
        }

        if (user1 != null) {
            System.out.println("User is logged in: " + user1);
        } else {
            System.out.println("No user found in session");
            resp.sendRedirect("login_page.jsp"); // Redirect to login if session is missing
            return;
        }

        System.out.println("Logged-in User: " + user1);

        // Save anniversary details in the database
        DatabaseLogics dl = new DatabaseLogics();
        dl.addAnniversary(wifeName, husbandName, marriageDate, husbandNumber, wifeNumber, user1);

        // Show success alert and redirect
        PrintWriter pw = resp.getWriter();
        pw.println("<script type=\"text/javascript\">");
        pw.println("alert('Registration of Anniversary is Successful!');");
        pw.println("window.location.href = 'index.jsp';"); // Redirect to home page
        pw.println("</script>");
    }
}
