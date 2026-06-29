package servelts;

import java.io.IOException;
import java.util.Random;

import com.DAOimp.userDAOImp;
import com.kitta.Models.user;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 * ForgotPasswordServlet
 * URL: /forgotPassword (POST)
 *
 * Handles the full "forgot password" flow in 3 steps, driven by a
 * hidden "step" parameter coming from ForgotPassword.jsp:
 *
 *   step=sendOtp   -> looks up the phone number, generates a 6-digit OTP,
 *                      stores it in session (simulating an SMS send —
 *                      no real SMS gateway is wired up, so the OTP is
 *                      shown directly on the page for demo purposes).
 *   step=verifyOtp -> compares the OTP the user typed against the one
 *                      stored in session.
 *   step=resetPassword -> updates the password in the DB once OTP has
 *                      been verified.
 */
@WebServlet("/forgotPassword")
public class ForgotPasswordServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String step = req.getParameter("step");
        HttpSession session = req.getSession(true);

        if ("sendOtp".equalsIgnoreCase(step)) {
            handleSendOtp(req, resp, session);

        } else if ("verifyOtp".equalsIgnoreCase(step)) {
            handleVerifyOtp(req, resp, session);

        } else if ("resetPassword".equalsIgnoreCase(step)) {
            handleResetPassword(req, resp, session);

        } else {
            resp.sendRedirect("ForgotPassword.jsp");
        }
    }

    /**
     * Step 1: Look up the phone number, generate a 6-digit OTP,
     * "send" it (simulated — stored in session and shown on screen).
     */
    private void handleSendOtp(HttpServletRequest req, HttpServletResponse resp, HttpSession session)
            throws ServletException, IOException {

        String phone = req.getParameter("phone");

        if (phone == null || phone.trim().isEmpty()) {
            req.setAttribute("errorMessage", "Please enter your registered phone number.");
            RequestDispatcher rd = req.getRequestDispatcher("ForgotPassword.jsp");
            rd.forward(req, resp);
            return;
        }

        String cleanPhone = phone.trim();

        userDAOImp userDAO = new userDAOImp();
        user existingUser = userDAO.getUserByPhone(cleanPhone);

        if (existingUser == null) {
            req.setAttribute("errorMessage", "No account found with this phone number.");
            RequestDispatcher rd = req.getRequestDispatcher("ForgotPassword.jsp");
            rd.forward(req, resp);
            return;
        }

        // Generate a 6-digit OTP
        String otp = generateOtp();

        // Store OTP + phone + expiry (5 minutes) in session
        session.setAttribute("resetPhone", cleanPhone);
        session.setAttribute("resetOtp", otp);
        session.setAttribute("otpGeneratedAt", System.currentTimeMillis());

        // ---- SIMULATED SMS SEND ----
        // No real SMS gateway is configured, so instead of texting the
        // OTP we pass it back to the JSP to display on-screen, clearly
        // labeled as a demo/simulated message.
        System.out.println("ForgotPasswordServlet: OTP for phone " + cleanPhone + " is " + otp);

        req.setAttribute("step", "verify");
        req.setAttribute("demoOtp", otp);
        req.setAttribute("phone", cleanPhone);
        req.setAttribute("infoMessage", "OTP sent! (Simulated — no real SMS gateway is configured for this project, so the OTP is shown below for demo purposes.)");

        RequestDispatcher rd = req.getRequestDispatcher("ForgotPassword.jsp");
        rd.forward(req, resp);
    }

    /**
     * Step 2: Verify the OTP the user typed against the one in session.
     */
    private void handleVerifyOtp(HttpServletRequest req, HttpServletResponse resp, HttpSession session)
            throws ServletException, IOException {

        String enteredOtp = req.getParameter("otp");
        String sessionOtp = (String) session.getAttribute("resetOtp");
        String phone = (String) session.getAttribute("resetPhone");

        Long generatedAt = (Long) session.getAttribute("otpGeneratedAt");
        boolean expired = (generatedAt == null) ||
                (System.currentTimeMillis() - generatedAt > 5 * 60 * 1000); // 5 minute expiry

        if (sessionOtp == null || phone == null || expired) {
            req.setAttribute("errorMessage", "OTP expired or not found. Please request a new one.");
            req.setAttribute("step", "request");
            RequestDispatcher rd = req.getRequestDispatcher("ForgotPassword.jsp");
            rd.forward(req, resp);
            return;
        }

        if (enteredOtp == null || !enteredOtp.trim().equals(sessionOtp)) {
            req.setAttribute("errorMessage", "Incorrect OTP. Please try again.");
            req.setAttribute("step", "verify");
            req.setAttribute("demoOtp", sessionOtp);
            req.setAttribute("phone", phone);
            RequestDispatcher rd = req.getRequestDispatcher("ForgotPassword.jsp");
            rd.forward(req, resp);
            return;
        }

        // OTP correct → mark verified, move to reset-password step
        session.setAttribute("otpVerified", true);

        req.setAttribute("step", "reset");
        req.setAttribute("phone", phone);
        RequestDispatcher rd = req.getRequestDispatcher("ForgotPassword.jsp");
        rd.forward(req, resp);
    }

    /**
     * Step 3: OTP already verified in session → update the password.
     */
    private void handleResetPassword(HttpServletRequest req, HttpServletResponse resp, HttpSession session)
            throws ServletException, IOException {

        Boolean otpVerified = (Boolean) session.getAttribute("otpVerified");
        String phone = (String) session.getAttribute("resetPhone");

        if (otpVerified == null || !otpVerified || phone == null) {
            req.setAttribute("errorMessage", "Session expired. Please restart the password reset process.");
            req.setAttribute("step", "request");
            RequestDispatcher rd = req.getRequestDispatcher("ForgotPassword.jsp");
            rd.forward(req, resp);
            return;
        }

        String newPassword = req.getParameter("newPassword");
        String confirmPassword = req.getParameter("confirmPassword");

        if (newPassword == null || newPassword.trim().isEmpty()
                || confirmPassword == null || confirmPassword.trim().isEmpty()) {
            req.setAttribute("errorMessage", "Please fill both password fields.");
            req.setAttribute("step", "reset");
            req.setAttribute("phone", phone);
            RequestDispatcher rd = req.getRequestDispatcher("ForgotPassword.jsp");
            rd.forward(req, resp);
            return;
        }

        if (!newPassword.equals(confirmPassword)) {
            req.setAttribute("errorMessage", "Passwords do not match.");
            req.setAttribute("step", "reset");
            req.setAttribute("phone", phone);
            RequestDispatcher rd = req.getRequestDispatcher("ForgotPassword.jsp");
            rd.forward(req, resp);
            return;
        }

        // Update the password in the DB
        userDAOImp userDAO = new userDAOImp();
        userDAO.updatePassword(phone, newPassword);

        // Clear reset-related session attributes
        session.removeAttribute("resetPhone");
        session.removeAttribute("resetOtp");
        session.removeAttribute("otpGeneratedAt");
        session.removeAttribute("otpVerified");

        System.out.println("ForgotPasswordServlet: password reset successful for phone " + phone);

        // Redirect to login with a success flag
        resp.sendRedirect("login.html?passwordReset=true");
    }

    private String generateOtp() {
        Random random = new Random();
        int otp = 100000 + random.nextInt(900000); // 6-digit number
        return String.valueOf(otp);
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        resp.sendRedirect("ForgotPassword.jsp");
    }
}
