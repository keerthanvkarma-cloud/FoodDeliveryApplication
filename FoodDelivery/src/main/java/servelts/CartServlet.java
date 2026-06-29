package servelts;

import java.io.IOException;

import com.DAOimp.MenuDAOImpl;
import com.kitta.Models.Menu;
import com.kitta.Models.Order;
import com.kitta.Models.OrderItem;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 * CartServlet
 * URL: /cart
 *
 * Supported actions (via ?action= parameter):
 *   add    → adds a menu item to the session cart
 *   remove → removes a menu item from the cart
 *   view   → forwards to Cart.jsp to display the cart
 *   clear  → empties the entire cart
 */
@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        handleCart(req, resp);
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        handleCart(req, resp);
    }

    private void handleCart(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(true);
        String action = req.getParameter("action");

        // Get or create the cart in the session
        Order cart = (Order) session.getAttribute("cart");
        if (cart == null) {
            cart = new Order();
            session.setAttribute("cart", cart);
        }

        if ("add".equalsIgnoreCase(action)) {

            // ---- ADD item to cart ----
            String menuIdParam       = req.getParameter("menuId");
            String restaurantIdParam = req.getParameter("restaurantId");
            String quantityParam     = req.getParameter("quantity");

            if (menuIdParam == null || restaurantIdParam == null) {
                resp.sendRedirect("home");
                return;
            }

            try {
                int menuId       = Integer.parseInt(menuIdParam);
                int restaurantId = Integer.parseInt(restaurantIdParam);
                int quantity     = (quantityParam != null) ? Integer.parseInt(quantityParam) : 1;

                // Fetch menu item details from DB
                MenuDAOImpl menuDAO = new MenuDAOImpl();
                Menu menuItem = menuDAO.getMenu(menuId);

                if (menuItem != null) {
                    double itemTotal = menuItem.getPrice() * quantity;

                    // Check if item already in cart → increase quantity
                    if (cart.getItems().containsKey(menuId)) {
                        OrderItem existing = cart.getItems().get(menuId);
                        existing.setQuantity(existing.getQuantity() + quantity);
                        existing.setItemTotal(existing.getPrice() * existing.getQuantity());
                    } else {
                        // New item → add to cart
                        OrderItem orderItem = new OrderItem(
                                0,                          // orderId — not assigned yet
                                menuId,
                                restaurantId,
                                menuItem.getItemName(),
                                menuItem.getPrice(),
                                quantity,
                                itemTotal
                        );
                        cart.getItems().put(menuId, orderItem);
                    }

                    session.setAttribute("cart", cart);
                    System.out.println("CartServlet: added menuId=" + menuId
                            + " qty=" + quantity + " to cart");
                }

                // Redirect back to the same menu
                resp.sendRedirect("menu?restaurantId=" + restaurantId);

            } catch (NumberFormatException e) {
                e.printStackTrace();
                resp.sendRedirect("home");
            }

        } else if ("remove".equalsIgnoreCase(action)) {

            // ---- REMOVE item from cart ----
            String menuIdParam = req.getParameter("menuId");
            if (menuIdParam != null) {
                int menuId = Integer.parseInt(menuIdParam);
                cart.getItems().remove(menuId);
                session.setAttribute("cart", cart);
                System.out.println("CartServlet: removed menuId=" + menuId + " from cart");
            }
            resp.sendRedirect("cart?action=view");

        } else if ("clear".equalsIgnoreCase(action)) {

            // ---- CLEAR the entire cart ----
            session.removeAttribute("cart");
            System.out.println("CartServlet: cart cleared");
            resp.sendRedirect("home");

        } else {

            // ---- VIEW cart (default) ----
            req.setAttribute("cart", cart);
            RequestDispatcher rd = req.getRequestDispatcher("Cart.jsp");
            rd.forward(req, resp);
        }
    }
}
