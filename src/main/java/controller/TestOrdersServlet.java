package controller;

import dao.OrderDAO;
import dao.ProfileDAO;
import model.Order;
import model.UserProfile;
import util.DatabaseConnection;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.List;

public class TestOrdersServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private OrderDAO orderDAO;
    private ProfileDAO profileDAO;

    @Override
    public void init() throws ServletException {
        super.init();
        orderDAO = new OrderDAO();
        profileDAO = new ProfileDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("text/html; charset=UTF-8");
        PrintWriter out = response.getWriter();
        
        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");
        
        out.println("<html><head><title>Test Orders</title></head><body>");
        out.println("<h1>Test Orders Debug</h1>");
        
        out.println("<h2>1. Session Info:</h2>");
        out.println("<p>userId: " + userId + "</p>");
        
        out.println("<h2>2. Database Connection Test:</h2>");
        try (Connection conn = DatabaseConnection.getConnection()) {
            out.println("<p>✅ Database connection: SUCCESS</p>");
            
            // Test direct query
            out.println("<h2>3. Direct Database Query:</h2>");
            String sql = "SELECT dh.*, n.HoTen FROM donhang dh LEFT JOIN nguoidung n ON dh.MaND = n.MaND ORDER BY dh.NgayDat DESC LIMIT 10";
            try (PreparedStatement pstmt = conn.prepareStatement(sql);
                 ResultSet rs = pstmt.executeQuery()) {
                
                out.println("<table border='1'>");
                out.println("<tr><th>MaDH</th><th>MaND</th><th>HoTen</th><th>NgayDat</th><th>TrangThai</th><th>TongTien</th></tr>");
                
                int count = 0;
                while (rs.next()) {
                    count++;
                    out.println("<tr>");
                    out.println("<td>" + rs.getInt("MaDH") + "</td>");
                    out.println("<td>" + rs.getInt("MaND") + "</td>");
                    out.println("<td>" + rs.getString("HoTen") + "</td>");
                    out.println("<td>" + rs.getDate("NgayDat") + "</td>");
                    out.println("<td>" + rs.getString("TrangThai") + "</td>");
                    out.println("<td>" + rs.getBigDecimal("TongTien") + "</td>");
                    out.println("</tr>");
                }
                out.println("</table>");
                out.println("<p>Total orders in database: " + count + "</p>");
            }
            
            // Test query for specific user
            if (userId != null) {
                out.println("<h2>4. Orders for User " + userId + ":</h2>");
                String userSql = "SELECT dh.*, n.HoTen FROM donhang dh LEFT JOIN nguoidung n ON dh.MaND = n.MaND WHERE dh.MaND = ? ORDER BY dh.NgayDat DESC";
                try (PreparedStatement pstmt = conn.prepareStatement(userSql)) {
                    pstmt.setInt(1, userId);
                    try (ResultSet rs = pstmt.executeQuery()) {
                        
                        out.println("<table border='1'>");
                        out.println("<tr><th>MaDH</th><th>MaND</th><th>HoTen</th><th>NgayDat</th><th>TrangThai</th><th>TongTien</th></tr>");
                        
                        int userCount = 0;
                        while (rs.next()) {
                            userCount++;
                            out.println("<tr>");
                            out.println("<td>" + rs.getInt("MaDH") + "</td>");
                            out.println("<td>" + rs.getInt("MaND") + "</td>");
                            out.println("<td>" + rs.getString("HoTen") + "</td>");
                            out.println("<td>" + rs.getDate("NgayDat") + "</td>");
                            out.println("<td>" + rs.getString("TrangThai") + "</td>");
                            out.println("<td>" + rs.getBigDecimal("TongTien") + "</td>");
                            out.println("</tr>");
                        }
                        out.println("</table>");
                        out.println("<p>Orders for user " + userId + ": " + userCount + "</p>");
                    }
                }
            }
            
        } catch (Exception e) {
            out.println("<p>❌ Database connection: FAILED - " + e.getMessage() + "</p>");
            e.printStackTrace();
        }
        
        out.println("<h2>5. OrderDAO Test:</h2>");
        if (userId != null) {
            try {
                List<Order> orders = orderDAO.getOrdersByUserId(userId);
                out.println("<p>OrderDAO.getOrdersByUserId(" + userId + ") returned: " + orders.size() + " orders</p>");
                
                if (!orders.isEmpty()) {
                    out.println("<table border='1'>");
                    out.println("<tr><th>MaDH</th><th>MaND</th><th>NgayDat</th><th>TrangThai</th><th>TongTien</th></tr>");
                    for (Order order : orders) {
                        out.println("<tr>");
                        out.println("<td>" + order.getMaDH() + "</td>");
                        out.println("<td>" + order.getMaND() + "</td>");
                        out.println("<td>" + order.getNgayDat() + "</td>");
                        out.println("<td>" + order.getTrangThai() + "</td>");
                        out.println("<td>" + order.getTongTien() + "</td>");
                        out.println("</tr>");
                    }
                    out.println("</table>");
                }
            } catch (Exception e) {
                out.println("<p>❌ OrderDAO test: FAILED - " + e.getMessage() + "</p>");
                e.printStackTrace();
            }
        } else {
            out.println("<p>❌ No userId in session</p>");
        }
        
        out.println("</body></html>");
    }
}
