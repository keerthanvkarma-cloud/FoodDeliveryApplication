package servelts;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 * LocationServlet
 * URL: /setLocation (POST)
 *
 * Stores the user's chosen delivery address in the session so it can be
 * shown across Home / Menu / Cart pages, the same way Swiggy/Zomato show
 * the selected delivery address in the top bar.
 *
 * Two ways an address reaches this servlet:
 *   1. Manual entry  -> parameter "address" (typed by the user)
 *   2. "Use current location" -> parameters "lat" and "lng" from the
 *      browser's Geolocation API (reverse geocoding is not done here,
 *      since that needs an external API key; we store the coordinates
 *      and a friendly label instead).
 */
@WebServlet("/setLocation")
public class LocationServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(true);

        String address = req.getParameter("address");
        String lat     = req.getParameter("lat");
        String lng     = req.getParameter("lng");

        if (address != null && !address.trim().isEmpty()) {
            // Manual address entry
            session.setAttribute("deliveryAddress", address.trim());
            session.removeAttribute("deliveryLat");
            session.removeAttribute("deliveryLng");

        } else if (lat != null && lng != null) {
            // "Use current location" via browser GPS
            session.setAttribute("deliveryAddress", "Current Location (" + lat + ", " + lng + ")");
            session.setAttribute("deliveryLat", lat);
            session.setAttribute("deliveryLng", lng);
        }

        // Redirect back to wherever the user came from, default to home
        String referer = req.getHeader("Referer");
        if (referer != null && !referer.isEmpty()) {
            resp.sendRedirect(referer);
        } else {
            resp.sendRedirect("home");
        }
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        resp.sendRedirect("home");
    }
}
