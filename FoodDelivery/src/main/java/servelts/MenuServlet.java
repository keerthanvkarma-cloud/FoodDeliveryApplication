package servelts;

import java.io.IOException;
import java.util.List;

import com.DAOimp.MenuDAOImpl;
import com.DAOimp.RestaurantDAOImpl;
import com.kitta.Models.Menu;
import com.kitta.Models.Restaurant;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * MenuServlet
 * URL: /menu?restaurantId=<id>
 * Fetches the restaurant's details + all of its menu items, then
 * forwards to Menu.jsp so the page can show "Ordering from <name>".
 */
@WebServlet("/menu")
public class MenuServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String restaurantIdParam = req.getParameter("restaurantId");

        // Validate that restaurantId is provided
        if (restaurantIdParam == null || restaurantIdParam.trim().isEmpty()) {
            resp.sendRedirect("home");
            return;
        }

        try {
            int restaurantId = Integer.parseInt(restaurantIdParam);

            MenuDAOImpl menuDAO = new MenuDAOImpl();
            List<Menu> menuByRestaurantId = menuDAO.getMenuByRestaurantId(restaurantId);

            RestaurantDAOImpl restaurantDAO = new RestaurantDAOImpl();
            Restaurant restaurant = restaurantDAO.getRestaurant(restaurantId);

            // Log for debugging
            System.out.println("MenuServlet: fetched " + menuByRestaurantId.size()
                    + " items for restaurantId=" + restaurantId);

            // Pass the list + restaurant details to Menu.jsp
            req.setAttribute("menuByRestaurantId", menuByRestaurantId);
            req.setAttribute("restaurantId", restaurantId);
            req.setAttribute("restaurant", restaurant);

            RequestDispatcher rd = req.getRequestDispatcher("Menu.jsp");
            rd.forward(req, resp);

        } catch (NumberFormatException e) {
            // Invalid restaurantId in URL → redirect back to home
            System.out.println("MenuServlet: invalid restaurantId param → " + restaurantIdParam);
            resp.sendRedirect("home");
        }
    }
}

