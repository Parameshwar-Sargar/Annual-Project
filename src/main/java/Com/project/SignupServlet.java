package Com.project;

import java.io.IOException;
import java.util.Random;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

//@WebServlet("/SignupServlet")
public class SignupServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String username = req.getParameter("username");
		String phoneNumber = req.getParameter("phonenumber");

		System.out.println("Received Phone Number: " + phoneNumber); // Debugging
		String password = req.getParameter("password");

		// Generate 6-digit random OTP
		Random random1 = new Random();
		int otp = 100000 + random1.nextInt(900000);
		String otpString = String.valueOf(otp);

		// Store details in session
		HttpSession session = req.getSession();
		session.setAttribute("username", username);
		session.setAttribute("password", password);
		session.setAttribute("phoneNumber", phoneNumber);
		session.setAttribute("otp", otpString);

		// ✅ Debugging: Print OTP to console
		System.out.println("Generated OTP: " + otpString);

		req.setAttribute("phoneNumber", phoneNumber);
		req.setAttribute("otp", otpString);
		RequestDispatcher rd = req.getRequestDispatcher("verify_otp.jsp");
		rd.include(req, resp);

		// ✅ Send OTP via Twilio
		// TwilioLogic.sendOTP(phoneNumber, otpString);

		// Redirect to OTP verification page
		resp.sendRedirect("verify_otp.jsp");
	}
}
