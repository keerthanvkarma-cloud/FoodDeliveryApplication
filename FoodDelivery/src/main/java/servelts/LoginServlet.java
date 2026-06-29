package servelts;

import java.io.IOException;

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
 * LoginServlet
 * URL: /Login (POST)
 * Authenticates user by email + password.
 * On success  → creates session and redirects to /home
 * On failure  → sends error message back to login.html
 */
@WebServlet("/Login")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // 1. Read form parameters
        String email    = req.getParameter("email");
        String password = req.getParameter("password");

        // 2. Basic null / empty check
        if (email == null || email.trim().isEmpty()
                || password == null || password.trim().isEmpty()) {
            req.setAttribute("errorMessage", "Email and password are required.");
            RequestDispatcher rd = req.getRequestDispatcher("login.html");
            rd.forward(req, resp);
            return;
        }

        // 3. Look up the user by email
        userDAOImp userDAO = new userDAOImp();
        user loggedInUser = userDAO.getUserByEmail(email.trim());

        // 4. Check if user exists and password matches (plain text for now)
        if (loggedInUser != null && loggedInUser.getPassword().equals(password)) {

            // 5. Create a session and store user details
            HttpSession session = req.getSession(true);
            session.setAttribute("loggedInUser", loggedInUser);
            session.setAttribute("userId",       loggedInUser.getId());
            session.setAttribute("userName",     loggedInUser.getName());
            session.setAttribute("userRole",     loggedInUser.getRole());

            System.out.println("LoginServlet: user logged in → " + loggedInUser.getName()
                    + " | Role: " + loggedInUser.getRole());

            // 6. Redirect to home page
            resp.sendRedirect("home");

        } else {
            // 7. Authentication failed → go back with error
            req.setAttribute("errorMessage", "Invalid email or password. Please try again.");
            RequestDispatcher rd = req.getRequestDispatcher("login.html");
            rd.forward(req, resp);
        }
    }

    // Redirect GET requests to login page
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        resp.sendRedirect("login.html");
    }
}
