package controller;

import dao.OrderDAO;
import dao.ProfileDAO;
import dao.DiaChiGiaoHangDAO;
import model.Order;
import model.OrderItem;
import model.UserProfile;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

public class OrderDetailsServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private OrderDAO orderDAO;
    private ProfileDAO profileDAO;
    private DiaChiGiaoHangDAO diaChiDAO;

    @Override
    public void init() throws ServletException {
        super.init();
        orderDAO = new OrderDAO();
        profileDAO = new ProfileDAO();
        diaChiDAO = new DiaChiGiaoHangDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        System.out.println("OrderDetailsServlet.doGet - CALLED!");
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        HttpSession session = request.getSession();
        
        // Lấy thông tin user từ session
        String userName = (String) session.getAttribute("userName");
        Integer userId = (Integer) session.getAttribute("userId");
        String userRole = (String) session.getAttribute("userRole");
        
        // Lấy MaDH từ parameter
        String maDHParam = request.getParameter("maDH");
        System.out.println("OrderDetailsServlet - maDH parameter: " + maDHParam);
        if (maDHParam == null || maDHParam.trim().isEmpty()) {
            System.out.println("OrderDetailsServlet - maDH parameter is null or empty, redirecting to orders");
            response.sendRedirect(request.getContextPath() + "/orders");
            return;
        }
        
        try {
            int maDH = Integer.parseInt(maDHParam);
            System.out.println("OrderDetailsServlet - Processing order ID: " + maDH);
            System.out.println("OrderDetailsServlet - User ID: " + userId);
            System.out.println("OrderDetailsServlet - User Role: " + userRole);
            
            // Lấy thông tin đơn hàng từ database
            Order order = orderDAO.getOrderById(maDH);
            System.out.println("OrderDetailsServlet - Order found: " + (order != null));
            if (order != null) {
                System.out.println("OrderDetailsServlet - Order MaND: " + order.getMaND());
                System.out.println("OrderDetailsServlet - Order TrangThai: " + order.getTrangThai());
            }
            
            if (order == null) {
                System.out.println("OrderDetailsServlet - Order not found, redirecting to orders");
                response.sendRedirect(request.getContextPath() + "/orders");
                return;
            }
            
            // Kiểm tra quyền truy cập - chỉ cho phép user sở hữu đơn hàng hoặc admin
            if (!"Admin".equals(userRole) && (userId == null || order.getMaND() != userId)) {
                System.out.println("OrderDetailsServlet - Access denied, redirecting to orders");
                System.out.println("OrderDetailsServlet - Order MaND: " + order.getMaND() + ", User ID: " + userId);
                response.sendRedirect(request.getContextPath() + "/orders");
                return;
            }
            
            // Lấy chi tiết đơn hàng (sản phẩm)
            List<OrderItem> orderItems = orderDAO.getOrderItemsByOrderId(maDH);
            System.out.println("OrderDetailsServlet - Order items found: " + (orderItems != null ? orderItems.size() : 0));
            
                    // Lấy thông tin địa chỉ giao hàng từ database
                    DiaChiGiaoHangDAO.DiaChiGiaoHang diaChiGiaoHang = null;
                    if (order.getMaND() > 0) {
                        // Lấy địa chỉ mặc định của user
                        diaChiGiaoHang = diaChiDAO.getDiaChiMacDinh(order.getMaND());
                        System.out.println("OrderDetailsServlet - Delivery address found: " + (diaChiGiaoHang != null));
                        if (diaChiGiaoHang != null) {
                            System.out.println("OrderDetailsServlet - Address: " + diaChiGiaoHang.getDiaChiChiTiet());
                            System.out.println("OrderDetailsServlet - Recipient: " + diaChiGiaoHang.getHoTenNguoiNhan());
                            System.out.println("OrderDetailsServlet - Phone: " + diaChiGiaoHang.getSoDTNguoiNhan());
                        }
                    }
            
            // Set attributes
            request.setAttribute("order", order);
            request.setAttribute("orderItems", orderItems);
            request.setAttribute("diaChiGiaoHang", diaChiGiaoHang);
            
            System.out.println("OrderDetailsServlet - Forwarding to order-details.jsp");
            // Forward to order-details.jsp
            request.getRequestDispatcher("/views/order-details.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            System.out.println("OrderDetailsServlet - NumberFormatException: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/orders");
        } catch (Exception e) {
            System.out.println("OrderDetailsServlet - Exception: " + e.getMessage());
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/orders");
        }
    }
}
