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
	
	@WebServlet("/updateBirthdayServlet")
	public class UpdateBirthdayServlet extends HttpServlet {
		
	    protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	        HttpSession session = request.getSession(false);
	
	        if (session == null || session.getAttribute("username") == null) {
	            System.out.println("No user logged in! Session is null.");
	            request.setAttribute("message", "❌ Session expired. Please log in again.");
	            RequestDispatcher dispatcher = request.getRequestDispatcher("login.jsp");
	            dispatcher.forward(request, response);
	            return;
	        }
	
	        String loggedInUser = (String) session.getAttribute("username");
	        String name = request.getParameter("name");
	        String birthdate = request.getParameter("birthdate");
	        String phone = request.getParameter("phone");
	
	        DatabaseLogics dbLogic = new DatabaseLogics();
	        int isUpdated = dbLogic.updateBirthday(loggedInUser,name, birthdate, phone);
	
	        if (isUpdated>=1) {
	            System.out.println("i am in"); // for debugin
	            response.setContentType("text/html");
	            response.getWriter().println("<script>");
	            response.getWriter().println("alert('Updatation Successfully')");
	            response.getWriter().println("</script>");
	            RequestDispatcher dispatcher = request.getRequestDispatcher("mainBirthday.jsp");
	            dispatcher.include(request, response);
	        } else {
	        	 response.setContentType("text/html");
	             response.getWriter().println("<script>");
	             response.getWriter().println("alert('Updatation UnSuccessful')");
	             response.getWriter().println("</script>");
	            RequestDispatcher dispatcher = request.getRequestDispatcher("update.jsp");
	            dispatcher.include(request, response);
	        }
	
	       
	   
	    }
	}
