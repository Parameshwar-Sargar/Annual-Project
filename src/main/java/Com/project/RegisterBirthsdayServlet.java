package Com.project;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class RegisterBirthsdayServlet extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		String user1 = null;
		String username = req.getParameter("username");
		String Birth_date = req.getParameter("Birthdate");
		String phon_number = req.getParameter("number");

		HttpSession session = req.getSession(false); // Get existing session, don't create a new one

		if (session != null) {
			user1 = (String) session.getAttribute("username"); // Retrieveusername from session
		}

		if (user1 != null) {
			System.out.println("User is logged in: " + user1);
		} else {
			System.out.println("No user found in session");
		}

		System.out.println(user1);
		DatabaseLogics dl = new DatabaseLogics();
		dl.addBirthdate(username, Birth_date, phon_number, user1);

		PrintWriter pw = resp.getWriter();
		pw.println("<script type=\"text/javascript\">");
		pw.println("alert('Registration of birthday is Successful!');");
		pw.println("window.location.href = 'index.jsp';"); // Redirect to login page
		pw.println("</script>");
	}

}
