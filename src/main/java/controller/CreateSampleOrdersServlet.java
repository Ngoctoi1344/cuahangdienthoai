package controller;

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
import java.sql.Statement;

public class CreateSampleOrdersServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("text/html; charset=UTF-8");
        PrintWriter out = response.getWriter();
        
        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");
        
        out.println("<html><head><title>Create Sample Orders</title></head><body>");
        out.println("<h1>Create Sample Orders for User " + userId + "</h1>");
        
        if (userId == null) {
            out.println("<p>❌ No user logged in</p>");
            out.println("</body></html>");
            return;
        }
        
        try (Connection conn = DatabaseConnection.getConnection()) {
            out.println("<p>✅ Database connection: SUCCESS</p>");
            
            // 1. Tạo đơn hàng mẫu
            out.println("<h2>1. Creating sample orders...</h2>");
            
            String insertOrderSQL = "INSERT INTO donhang (MaND, NgayDat, TrangThai, TongTien, GhiChu) VALUES (?, NOW(), ?, ?, ?)";
            
            try (PreparedStatement pstmt = conn.prepareStatement(insertOrderSQL, Statement.RETURN_GENERATED_KEYS)) {
                
                // Đơn hàng 1
                pstmt.setInt(1, userId);
                pstmt.setString(2, "Đã xác nhận");
                pstmt.setBigDecimal(3, new java.math.BigDecimal("12000000"));
                pstmt.setString(4, "Thanh toán khi nhận");
                pstmt.executeUpdate();
                
                ResultSet rs1 = pstmt.getGeneratedKeys();
                int orderId1 = 0;
                if (rs1.next()) {
                    orderId1 = rs1.getInt(1);
                }
                rs1.close();
                
                // Đơn hàng 2
                pstmt.setInt(1, userId);
                pstmt.setString(2, "Đang giao");
                pstmt.setBigDecimal(3, new java.math.BigDecimal("8500000"));
                pstmt.setString(4, "Giao trong giờ hành chính");
                pstmt.executeUpdate();
                
                ResultSet rs2 = pstmt.getGeneratedKeys();
                int orderId2 = 0;
                if (rs2.next()) {
                    orderId2 = rs2.getInt(1);
                }
                rs2.close();
                
                // Đơn hàng 3
                pstmt.setInt(1, userId);
                pstmt.setString(2, "Hoàn tất");
                pstmt.setBigDecimal(3, new java.math.BigDecimal("15000000"));
                pstmt.setString(4, "Giao hàng thành công");
                pstmt.executeUpdate();
                
                ResultSet rs3 = pstmt.getGeneratedKeys();
                int orderId3 = 0;
                if (rs3.next()) {
                    orderId3 = rs3.getInt(1);
                }
                rs3.close();
                
                out.println("<p>✅ Created orders: " + orderId1 + ", " + orderId2 + ", " + orderId3 + "</p>");
                
                // 2. Tạo chi tiết đơn hàng
                out.println("<h2>2. Creating order details...</h2>");
                
                String insertDetailSQL = "INSERT INTO chitietdh (MaDH, MaSP, SoLuong, Gia) VALUES (?, ?, ?, ?)";
                try (PreparedStatement detailPstmt = conn.prepareStatement(insertDetailSQL)) {
                    
                    // Chi tiết đơn hàng 1
                    detailPstmt.setInt(1, orderId1);
                    detailPstmt.setInt(2, 1);
                    detailPstmt.setInt(3, 1);
                    detailPstmt.setBigDecimal(4, new java.math.BigDecimal("12000000"));
                    detailPstmt.executeUpdate();
                    
                    // Chi tiết đơn hàng 2
                    detailPstmt.setInt(1, orderId2);
                    detailPstmt.setInt(2, 2);
                    detailPstmt.setInt(3, 1);
                    detailPstmt.setBigDecimal(4, new java.math.BigDecimal("8500000"));
                    detailPstmt.executeUpdate();
                    
                    // Chi tiết đơn hàng 3
                    detailPstmt.setInt(1, orderId3);
                    detailPstmt.setInt(2, 3);
                    detailPstmt.setInt(3, 1);
                    detailPstmt.setBigDecimal(4, new java.math.BigDecimal("15000000"));
                    detailPstmt.executeUpdate();
                    
                    out.println("<p>✅ Created order details for all orders</p>");
                }
            }
            
            // 3. Kiểm tra kết quả
            out.println("<h2>3. Verifying results...</h2>");
            
            String checkSQL = "SELECT dh.*, COUNT(ctdh.MaSP) as SoLuongSanPham FROM donhang dh LEFT JOIN chitietdh ctdh ON dh.MaDH = ctdh.MaDH WHERE dh.MaND = ? GROUP BY dh.MaDH ORDER BY dh.NgayDat DESC";
            try (PreparedStatement checkPstmt = conn.prepareStatement(checkSQL)) {
                checkPstmt.setInt(1, userId);
                try (ResultSet rs = checkPstmt.executeQuery()) {
                    
                    out.println("<table border='1'>");
                    out.println("<tr><th>MaDH</th><th>MaND</th><th>NgayDat</th><th>TrangThai</th><th>TongTien</th><th>SoLuongSanPham</th></tr>");
                    
                    int count = 0;
                    while (rs.next()) {
                        count++;
                        out.println("<tr>");
                        out.println("<td>" + rs.getInt("MaDH") + "</td>");
                        out.println("<td>" + rs.getInt("MaND") + "</td>");
                        out.println("<td>" + rs.getDate("NgayDat") + "</td>");
                        out.println("<td>" + rs.getString("TrangThai") + "</td>");
                        out.println("<td>" + rs.getBigDecimal("TongTien") + "</td>");
                        out.println("<td>" + rs.getInt("SoLuongSanPham") + "</td>");
                        out.println("</tr>");
                    }
                    out.println("</table>");
                    out.println("<p>✅ Total orders for user " + userId + ": " + count + "</p>");
                }
            }
            
        } catch (Exception e) {
            out.println("<p>❌ Error: " + e.getMessage() + "</p>");
            e.printStackTrace();
        }
        
        out.println("<h2>4. Next Steps:</h2>");
        out.println("<p><a href='/kt-store-web/orders'>Go to Orders Page</a></p>");
        out.println("<p><a href='/kt-store-web/test-orders'>Go to Test Orders Page</a></p>");
        
        out.println("</body></html>");
    }
}
