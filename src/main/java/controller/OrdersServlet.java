package controller;

import dao.OrderDAO;
import model.Order;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

public class OrdersServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private OrderDAO orderDAO = new OrderDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");
        String userName = (String) session.getAttribute("userName");
        String userRole = (String) session.getAttribute("userRole");
        
        System.out.println("OrdersServlet.doGet - Session info:");
        System.out.println("  - userId: " + userId);
        System.out.println("  - userName: " + userName);
        System.out.println("  - userRole: " + userRole);
        
        if (userId == null) {
            // Redirect to login if not logged in
            response.sendRedirect(request.getContextPath() + "/views/login.jsp");
            return;
        }
        
        // Lấy danh sách đơn hàng của user
        List<Order> orders = orderDAO.getOrdersByUserId(userId);
        System.out.println("OrdersServlet.doGet - Loaded " + orders.size() + " orders");
        
        // Set attributes for JSP
        request.setAttribute("userName", userName);
        request.setAttribute("userRole", userRole);
        request.setAttribute("orders", orders);
        
        // Forward to orders.jsp
        request.getRequestDispatcher("/views/orders.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
}
