package Com.project;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

	//@WebServlet("/VerifyOTPServlet")
public class VerifyOTPServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        
        // Retrieve stored OTP and user details
        String storedOTP = (String) session.getAttribute("otp");
        String enteredOTP = req.getParameter("otp");

        String username = (String) session.getAttribute("username");
        String password = (String) session.getAttribute("password");
        String phoneNumber = (String) session.getAttribute("phoneNumber");

        PrintWriter pw = resp.getWriter();

        // 🔍 Debugging: Print values to check if they are null
        System.out.println("Stored OTP: " + storedOTP);
        System.out.println("Entered OTP: " + enteredOTP);
        System.out.println("Username: " + username);
        System.out.println("Phone Number: " + phoneNumber);

        if (storedOTP != null && enteredOTP != null && storedOTP.trim().equals(enteredOTP.trim())) {
            // ✅ OTP is correct, save user to database
            DatabaseLogics dl = new DatabaseLogics();
            dl.adduser(username, password, phoneNumber);

            // Invalidate session after successful signup
            session.invalidate();

            pw.println("<script type=\"text/javascript\">");
            pw.println("alert('Signup successful! You can now login with your username.');");
            pw.println("window.location.href = 'index.jsp';");
            pw.println("</script>");

        } else {
            // ❌ OTP is incorrect
            pw.println("<script type=\"text/javascript\">");
            pw.println("alert('Invalid OTP. Please try again.');");
            pw.println("window.location.href = 'verify_otp.jsp';");
            pw.println("</script>");
        }
    }
}
