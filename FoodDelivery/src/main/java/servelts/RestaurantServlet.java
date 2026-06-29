package servelts;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import com.DAOimp.RestaurantDAOImpl;
import com.kitta.Models.Restaurant;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * RestaurantServlet
 * URL: /home?search=<text>
 *
 * Loads all restaurants and, if a "search" parameter is present, filters
 * them by restaurant name or cuisine type (case-insensitive) — the same
 * search-as-you-browse experience Swiggy/Zomato offer on the home page.
 */
@WebServlet({"/home"})
public class RestaurantServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        RestaurantDAOImpl restaurantDAOImpl = new RestaurantDAOImpl();
        List<Restaurant> allRestaurants = restaurantDAOImpl.getAllRestaurants();

        String search = req.getParameter("search");

        if (search != null && !search.trim().isEmpty()) {
            String term = search.trim().toLowerCase();
            List<Restaurant> filtered = new ArrayList<>();

            for (Restaurant restaurant : allRestaurants) {
                String name    = restaurant.getRestaurantName() == null ? "" : restaurant.getRestaurantName().toLowerCase();
                String cuisine = restaurant.getCuisineType() == null ? "" : restaurant.getCuisineType().toLowerCase();

                if (name.contains(term) || cuisine.contains(term)) {
                    filtered.add(restaurant);
                }
            }

            allRestaurants = filtered;
            req.setAttribute("searchTerm", search);
        }

        req.setAttribute("allRestaurants", allRestaurants);
        RequestDispatcher rd = req.getRequestDispatcher("Home.jsp");
        rd.forward(req, resp);
    }
}