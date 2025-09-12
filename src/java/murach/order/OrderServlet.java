package murach.order;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.util.*;

@WebServlet(name = "OrderServlet", urlPatterns = {"/OrderServlet"})
public class OrderServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action == null) {
            action = "selectDishes";
        }

        HttpSession session = request.getSession();

        if (action.equals("selectDishes")) {
            String[] dishes = request.getParameterValues("food");
            List<String> selectedDishes = dishes != null ? Arrays.asList(dishes) : new ArrayList<>();
            session.setAttribute("selectedDishes", selectedDishes);

            // Forward sang trang order.jsp để đăng ký user
            RequestDispatcher dispatcher = getServletContext().getRequestDispatcher("/order.jsp");
            dispatcher.forward(request, response);

        } else if (action.equals("registerUser")) {
            String firstName = request.getParameter("firstName");
            String lastName = request.getParameter("lastName");
            String email = request.getParameter("email");

            // Lưu vào cookie
            Cookie firstNameCookie = new Cookie("firstName", firstName);
            Cookie emailCookie = new Cookie("email", email);
            firstNameCookie.setMaxAge(60 * 60 * 24 * 7); // 1 tuần
            emailCookie.setMaxAge(60 * 60 * 24 * 7);

            response.addCookie(firstNameCookie);
            response.addCookie(emailCookie);

            // Lưu user vào request scope
            User user = new User(firstName, lastName, email);
            request.setAttribute("user", user);

            // Lấy lại danh sách món ăn từ session
            List<String> selectedDishes = (List<String>) session.getAttribute("selectedDishes");
            request.setAttribute("selectedDishes", selectedDishes);

            // Forward sang trang thanks.jsp (bạn cần tự tạo file này)
            RequestDispatcher dispatcher = getServletContext().getRequestDispatcher("/thanks.jsp");
            dispatcher.forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
        throws ServletException, IOException {
        doPost(req, resp);
    }
}
