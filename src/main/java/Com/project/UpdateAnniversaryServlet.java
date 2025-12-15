package Com.project;

import java.io.IOException;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/UpdateAnniversaryServlet")
public class UpdateAnniversaryServlet extends HttpServlet {

    protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("username") == null) {
            System.out.println("No user logged in! Session is null.");
            request.setAttribute("message", "❌ Session expired. Please log in again.");
            RequestDispatcher dispatcher = request.getRequestDispatcher("login_page.jsp");
            dispatcher.forward(request, response);
            return;
        }

        String loggedInUser = (String) session.getAttribute("username");
        String husbandName = request.getParameter("husbandName");
        String wifeName = request.getParameter("wifeName");
        String marriageDate = request.getParameter("marriageDate");
        String husbandPhone = request.getParameter("husbandPhone");
        String wifePhone = request.getParameter("wifePhone");

        DatabaseLogics dbLogic = new DatabaseLogics();
        int isUpdated = dbLogic.updateAnniversary(loggedInUser, husbandName, wifeName, marriageDate, husbandPhone, wifePhone);

        if (isUpdated >= 1) {
            System.out.println("Anniversary update successful."); // Debugging
            response.setContentType("text/html");
            response.getWriter().println("<script>");
            response.getWriter().println("alert('Updation Successfully');");
            response.getWriter().println("</script>");
            RequestDispatcher dispatcher = request.getRequestDispatcher("anniversary_main.jsp");
            dispatcher.include(request, response);
        } else {
            response.setContentType("text/html");
            response.getWriter().println("<script>");
            response.getWriter().println("alert('Updation Unsuccessful');");
            response.getWriter().println("</script>");
            RequestDispatcher dispatcher = request.getRequestDispatcher("anniversary_main.jsp");
            dispatcher.include(request, response);
        }
    }
}
