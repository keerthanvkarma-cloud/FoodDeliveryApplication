package servelts;

import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;

import com.DAOimp.userDAOImp;
import com.kitta.Models.user;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * SignUpServlet
 * URL: /SignUp (POST)
 * Reads form fields from Signup.html, creates a new user in the DB.
 * Role is no longer collected from the form — every signup is a
 * regular CUSTOMER by default.
 *
 * Note: Signup.html is a plain .html file (not .jsp), so it cannot
 * read request attributes. Errors are therefore passed back via a
 * redirect with a URL query parameter, which Signup.html reads using
 * JavaScript (same pattern login.html already uses for its messages).
 *
 * On success → redirects to login.html?registered=true
 * On failure → redirects to Signup.html?error=<message>
 */
@WebServlet("/SignUp")
public class SignUpServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // 1. Read all form fields from Signup.html
        String name     = req.getParameter("username");
        String password = req.getParameter("password");
        String email    = req.getParameter("email");
        String phone    = req.getParameter("phone");
        String address  = req.getParameter("address");

        // 2. Basic validation — make sure nothing is empty
        if (name == null    || name.trim().isEmpty()
         || password == null || password.trim().isEmpty()
         || email == null    || email.trim().isEmpty()
         || phone == null    || phone.trim().isEmpty()
         || address == null  || address.trim().isEmpty()) {

            redirectWithError(resp, "All fields are required. Please fill the form completely.");
            return;
        }

        // 3. Basic phone validation — digits only, 10 digits
        String cleanPhone = phone.trim();
        if (!cleanPhone.matches("\\d{10}")) {
            redirectWithError(resp, "Please enter a valid 10-digit phone number.");
            return;
        }

        userDAOImp userDAO = new userDAOImp();

        // 4. Check if email is already registered
        user existingUserByEmail = userDAO.getUserByEmail(email.trim());
        if (existingUserByEmail != null) {
            redirectWithError(resp, "Email already registered. Please login.");
            return;
        }

        // 5. Check if phone number is already registered
        user existingUserByPhone = userDAO.getUserByPhone(cleanPhone);
        if (existingUserByPhone != null) {
            redirectWithError(resp, "Phone number already registered. Please login.");
            return;
        }

        // 6. Create the new user object (password stored as plain text for now)
        //    Role defaults to CUSTOMER since the form no longer asks for it.
        user newUser = new user(
                name.trim(),
                password,
                email.trim(),
                cleanPhone,
                address.trim(),
                "CUSTOMER"
        );

        // 7. Insert into DB
        userDAO.adduser(newUser);

        System.out.println("SignUpServlet: new user registered -> " + email);

        // 8. Redirect to login page with a success message
        resp.sendRedirect("login.html?registered=true");
    }

    private void redirectWithError(HttpServletResponse resp, String message) throws IOException {
        String encoded = URLEncoder.encode(message, StandardCharsets.UTF_8);
        resp.sendRedirect("Signup.html?error=" + encoded);
    }

    // Redirect GET requests to signup page
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        resp.sendRedirect("Signup.html");
    }
}
