package murach.cart;

import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import murach.business.Cart;
import murach.business.LineItem;
import murach.business.Product;
import murach.data.ProductIO;

@WebServlet(urlPatterns = {"/cart"})
public class CartServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        ServletContext sc = getServletContext();

        String action = request.getParameter("action");
        if (action == null) {
            action = "cart";
        }

        HttpSession session = request.getSession();
        final Object lock = session.getId().intern();

        String url = "/index.jsp";
        if (action.equals("shop")) {
            if (session.getAttribute("products") == null) {
                url = "/loadProducts";
            } else {
                url = "/index.jsp";
            }
        } else if (action.equals("cart")) {
            String productCode = request.getParameter("productCode");
            String quantityString = request.getParameter("quantity");

            Cart cart;
            synchronized (lock) {
                cart = (Cart) session.getAttribute("cart");
                if (cart == null) {
                    cart = new Cart();
                }

                int quantity;
                try {
                    quantity = Integer.parseInt(quantityString);
                    if (quantity < 0) {
                        quantity = 1;
                    }
                } catch (NumberFormatException nfe) {
                    quantity = 1;
                }

                String path = sc.getRealPath("/WEB-INF/products.txt");
                Product product = ProductIO.getProduct(productCode, path);

                if (product != null) {
                    LineItem lineItem = new LineItem();
                    lineItem.setProduct(product);
                    lineItem.setQuantity(quantity);
                    if (quantity > 0) {
                        cart.addItem(lineItem);
                    } else {
                        cart.removeItem(lineItem);
                    }
                }

                session.setAttribute("cart", cart);
            }
            url = "/cart.jsp";
        } else if (action.equals("checkout")) {
            Cart cart;
            synchronized (lock) {
                cart = (Cart) session.getAttribute("cart");
            }
            if (cart == null || cart.getItems().isEmpty()) {
                url = "/cart.jsp";
            } else {
                url = "/checkout.jsp";
            }
        } else if (action.equals("completeOrder")) {
            Cart cart;
            synchronized (lock) {
                cart = (Cart) session.getAttribute("cart");
                if (cart != null && !cart.getItems().isEmpty()) {
                    request.setAttribute("orderItems", new ArrayList<>(cart.getItems()));
                    request.setAttribute("orderTotal", cart.getTotalCurrencyFormat());
                    request.setAttribute("orderDate",
                            new SimpleDateFormat("MMM dd, yyyy HH:mm").format(new Date()));
                    session.removeAttribute("cart");
                    url = "/complete.jsp";
                } else {
                    url = "/cart.jsp";
                }
            }
        }

        sc.getRequestDispatcher(url)
                .forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}
