package controller.admin;

import model.admin.OldDevice;
import service.admin.OldDeviceService;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.*;
import java.math.BigDecimal;
import java.sql.Timestamp;

@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 1, // 1 MB
    maxFileSize = 1024 * 1024 * 10,      // 10 MB
    maxRequestSize = 1024 * 1024 * 100   // 100 MB
)
public class AdminOldDeviceServlet extends HttpServlet {
    private OldDeviceService service = new OldDeviceService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        resp.setContentType("text/html; charset=UTF-8");
        
        String action = req.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "add":
                req.getRequestDispatcher("/admin/admin-olddevice-add.jsp").forward(req, resp);
                break;
            case "edit":
                int id = Integer.parseInt(req.getParameter("id"));
                OldDevice item = service.getById(id);
                req.setAttribute("item", item);
                req.getRequestDispatcher("/admin/admin-olddevice-edit.jsp").forward(req, resp);
                break;
            case "delete":
                service.remove(Integer.parseInt(req.getParameter("id")));
                resp.sendRedirect("AdminOldDeviceServlet");
                break;
            default:
                req.setAttribute("list", service.getAll());
                req.getRequestDispatcher("/admin/admin-olddevice-list.jsp").forward(req, resp);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");

        if ("create".equals(action)) {
            OldDevice o = mapRequestToOldDevice(req);
            // Xử lý upload file
            String fileName = handleFileUpload(req);
            if (fileName != null) {
                o.setHinhAnh(fileName);
            }
            service.create(o);
            resp.sendRedirect("AdminOldDeviceServlet");
            return;
        }

        if ("update".equals(action)) {
            OldDevice o = mapRequestToOldDevice(req);
            o.setMaTMC(Integer.parseInt(req.getParameter("maTMC")));
            // Xử lý upload file
            String fileName = handleFileUpload(req);
            if (fileName != null) {
                o.setHinhAnh(fileName);
            }
            service.edit(o);
            resp.sendRedirect("AdminOldDeviceServlet");
            return;
        }
        resp.sendRedirect("AdminOldDeviceServlet");
    }

    private OldDevice mapRequestToOldDevice(HttpServletRequest req) {
        OldDevice o = new OldDevice();
        o.setMaND(Integer.parseInt(req.getParameter("maND")));
        o.setTenMay(req.getParameter("tenMay"));
        o.setHangSX(req.getParameter("hangSX"));
        o.setTinhTrang(req.getParameter("tinhTrang"));
        try {
            o.setGiaDeXuat(new BigDecimal(req.getParameter("giaDeXuat")));
        } catch (Exception e) { o.setGiaDeXuat(null); }
        try {
            o.setGiaThoaThuan(new BigDecimal(req.getParameter("giaThoaThuan")));
        } catch (Exception e) { o.setGiaThoaThuan(null); }
        o.setTrangThai(req.getParameter("trangThai"));
        // Các trường mới
        // Hình ảnh sẽ được xử lý riêng trong handleFileUpload
        o.setMoTaChiTiet(req.getParameter("moTaChiTiet"));
        o.setSanPhamLienQuan(req.getParameter("sanPhamLienQuan"));
        o.setDiaChi(req.getParameter("diaChi"));
        return o;
    }

    private String handleFileUpload(HttpServletRequest request) {
        try {
            Part filePart = request.getPart("hinhAnhFile");
            if (filePart != null && filePart.getSize() > 0) {
                String fileName = getFileName(filePart);
                
                if (fileName == null || fileName.isEmpty()) {
                    return null;
                }
                
                // Tạo tên file duy nhất để tránh trùng lặp
                String uniqueFileName = System.currentTimeMillis() + "_" + fileName;
                
                // Lấy đường dẫn thực tế của ứng dụng
                String appPath = request.getServletContext().getRealPath("");
                String uploadPath = appPath + "image";
                
                // Debug
                System.out.println("App path: " + appPath);
                System.out.println("Upload path: " + uploadPath);
                
                // Tạo thư mục nếu chưa tồn tại
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) {
                    uploadDir.mkdirs();
                }
                
                // Lưu file
                String filePath = uploadPath + File.separator + uniqueFileName;
                try (InputStream fileContent = filePart.getInputStream();
                     OutputStream out = new FileOutputStream(filePath)) {
                    
                    byte[] buffer = new byte[1024];
                    int bytesRead;
                    while ((bytesRead = fileContent.read(buffer)) != -1) {
                        out.write(buffer, 0, bytesRead);
                    }
                }
                
                System.out.println("File uploaded successfully: " + uniqueFileName);
                return uniqueFileName;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    private String getFileName(Part part) {
        String contentDisposition = part.getHeader("content-disposition");
        String[] tokens = contentDisposition.split(";");
        for (String token : tokens) {
            if (token.trim().startsWith("filename")) {
                return token.substring(token.indexOf("=") + 2, token.length() - 1);
            }
        }
        return "";
    }
}