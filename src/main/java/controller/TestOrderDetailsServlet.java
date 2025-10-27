package controller;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

public class TestOrderDetailsServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("text/html; charset=UTF-8");
        PrintWriter out = response.getWriter();
        
        String maDH = request.getParameter("maDH");
        
        out.println("<html><head><title>Test Order Details</title></head><body>");
        out.println("<h1>Test Order Details Servlet</h1>");
        out.println("<p>Servlet được gọi thành công!</p>");
        out.println("<p>MaDH parameter: " + (maDH != null ? maDH : "null") + "</p>");
        out.println("<p>Request URL: " + request.getRequestURL() + "</p>");
        out.println("<p>Query String: " + request.getQueryString() + "</p>");
        out.println("<p><a href='/kt-store-web/orders'>Quay lại Orders</a></p>");
        out.println("</body></html>");
        
        System.out.println("TestOrderDetailsServlet - Called with maDH: " + maDH);
    }
}
