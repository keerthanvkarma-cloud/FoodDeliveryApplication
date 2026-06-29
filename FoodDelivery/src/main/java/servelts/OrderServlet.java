package servelts;

import java.io.IOException;
import java.util.Map;

import com.DAOimp.OrderItemDAOImpl;
import com.DAOimp.OrderTableDAOImpl;
import com.kitta.Models.Order;
import com.kitta.Models.OrderItem;
import com.kitta.Models.OrderTable;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 * OrderServlet
 * URL: /placeOrder (POST)
 *
 * Reads the cart from session, places the order:
 *  1. Inserts a row into ordertable
 *  2. Inserts one row per item into orderitem
 *  3. Clears the cart
 *  4. Forwards to OrderConfirmation.jsp
 */
@WebServlet("/placeOrder")
public class OrderServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        // 1. Guard: user must be logged in
        if (session == null || session.getAttribute("loggedInUser") == null) {
            resp.sendRedirect("login.html");
            return;
        }

        // 2. Guard: cart must not be empty
        Order cart = (Order) session.getAttribute("cart");
        if (cart == null || cart.getItems().isEmpty()) {
            resp.sendRedirect("home");
            return;
        }

        // 3. Read form data
        String paymentMode     = req.getParameter("paymentMode");
        String restaurantIdParam = req.getParameter("restaurantId");

        if (paymentMode == null || paymentMode.trim().isEmpty()) {
            paymentMode = "CASH_ON_DELIVERY";
        }

        int userId       = (int) session.getAttribute("userId");
        int restaurantId = 0;

        try {
            restaurantId = Integer.parseInt(restaurantIdParam);
        } catch (NumberFormatException e) {
            e.printStackTrace();
        }

        // 4. Calculate total amount from cart items
        double totalAmount = 0.0;
        for (OrderItem item : cart.getItems().values()) {
            totalAmount += item.getItemTotal();
        }

        // 5. Create the OrderTable record and insert it
        OrderTable newOrder = new OrderTable(
                userId,
                restaurantId,
                totalAmount,
                "PLACED",           // initial status
                paymentMode.trim()
        );

        OrderTableDAOImpl orderTableDAO = new OrderTableDAOImpl();
        orderTableDAO.addOrder(newOrder);

        // 6. Retrieve the generated orderId
        //    (Simple approach: fetch latest order for this user)
        //    TODO: Use RETURN_GENERATED_KEYS for production
        int orderId = getLatestOrderId(userId, orderTableDAO);

        System.out.println("OrderServlet: placed orderId=" + orderId
                + " for userId=" + userId + " | total=₹" + totalAmount);

        // 7. Insert each cart item into orderitem table
        OrderItemDAOImpl orderItemDAO = new OrderItemDAOImpl();
        for (Map.Entry<Integer, OrderItem> entry : cart.getItems().entrySet()) {
            OrderItem item = entry.getValue();
            OrderItem orderItemRecord = new OrderItem(
                    orderId,
                    item.getMenuId(),
                    restaurantId,
                    item.getItemName(),
                    item.getPrice(),
                    item.getQuantity(),
                    item.getItemTotal()
            );
            orderItemDAO.addOrderItem(orderItemRecord);
        }

        // 8. Clear the cart after successful order placement
        session.removeAttribute("cart");

        // 9. Pass order details to confirmation page
        req.setAttribute("orderId",     orderId);
        req.setAttribute("totalAmount", totalAmount);
        req.setAttribute("paymentMode", paymentMode);
        req.setAttribute("cartItems",   cart.getItems().values());

        System.out.println("OrderServlet: order confirmed, clearing cart, forwarding to confirmation.");

        RequestDispatcher rd = req.getRequestDispatcher("OrderConfirmation.jsp");
        rd.forward(req, resp);
    }

    /**
     * Helper: fetches the latest orderId for a given user
     * (Used as a workaround until RETURN_GENERATED_KEYS is implemented)
     */
    private int getLatestOrderId(int userId, OrderTableDAOImpl orderTableDAO) {
        int latestId = 0;
        for (OrderTable o : orderTableDAO.getAllOrders()) {
            if (o.getUserId() == userId && o.getOrderId() > latestId) {
                latestId = o.getOrderId();
            }
        }
        return latestId;
    }

    // Redirect GET to home
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        resp.sendRedirect("home");
    }
}
