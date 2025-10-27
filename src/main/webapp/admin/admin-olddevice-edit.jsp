<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.admin.OldDevice" %>
<!DOCTYPE html>
<html>
<head>
    <title>Chỉnh sửa máy cũ</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/cssadmin/admin-base.css">
	<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/cssadmin/admin-components.css">
	<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/cssadmin/admin-customer.css">
	<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/cssadmin/admin-responsive.css">
	<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/cssadmin/admin-menu.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
	
</head>
<body>
<div class="header">
    <div class="logo">
        <div class="logo-icon">n.u.t</div>
    </div>
    <div class="admin-info">
        <!-- Admin Menu -->
        <div class="admin-menu">
            <button class="admin-btn" onclick="toggleAdminDropdown()">
                <i class="far fa-user"></i>
                <span>Admin</span>
                <i class="fas fa-chevron-down"></i>
            </button>
            <div class="admin-dropdown" id="adminDropdown">
                <a href="${pageContext.request.contextPath}/admin/logout" class="logout-link">
                    <i class="fas fa-sign-out-alt"></i> Đăng xuất
                </a>
            </div>
        </div>
    </div>
</div>

<div class="admin-layout">
    <div class="sidebar">
        <div class="sidebar-title">Hệ thống quản trị</div>
        <nav class="sidebar-menu">
            <a href="${pageContext.request.contextPath}/admin/product/list" class="menu-item"><span>📦</span>Sản phẩm</a>
            <a href="${pageContext.request.contextPath}/admin/category/list" class="menu-item"><span>📂</span>Danh mục</a>
            <a href="${pageContext.request.contextPath}/admin/order/list" class="menu-item"><span>🧾</span>Đơn hàng</a>
            <a href="${pageContext.request.contextPath}/admin/customer/list" class="menu-item"><span>👥</span>Khách hàng</a>
            <a href="${pageContext.request.contextPath}/AdminOldDeviceServlet" class="menu-item active"><span>♻️</span>Thu máy cũ</a>
            <a href="${pageContext.request.contextPath}/AdminRepairScheduleServlet" class="menu-item"><span>🛠️</span>Lịch sửa chữa</a>
        </nav>
    </div>

    <div class="main-content">
        <div class="breadcrumb">
                Trang chủ / Thu máy cũ / Chỉnh sửa	</div>
        <div class="admin-container">
            <%
            OldDevice item = (OldDevice) request.getAttribute("item");
            if (item == null) {
            %>
            <p>Không tìm thấy dữ liệu.</p>
            <a href="AdminOldDeviceServlet" class="btn">Quay lại</a>
            <%
            } else {
            %>
            <h1>Chỉnh sửa máy cũ</h1>
            <form action="AdminOldDeviceServlet" method="post" enctype="multipart/form-data">
                <input type="hidden" name="action" value="update" />
                <input type="hidden" name="maTMC" value="<%= item.getMaTMC() %>" />

                <label>Mã người dùng:</label>
                <input type="number" name="maND" value="<%= item.getMaND() %>" required />

                <label>Tên máy:</label>
                <input type="text" name="tenMay" value="<%= item.getTenMay() %>" required />

                <label>Hãng sản xuất:</label>
                <input type="text" name="hangSX" value="<%= item.getHangSX() %>" required />

                <label>Tình trạng:</label>
                <input type="text" name="tinhTrang" value="<%= item.getTinhTrang() %>" />

                <label>Giá đề xuất:</label>
                <input type="text" name="giaDeXuat" value="<%= item.getGiaDeXuat() %>" />

                <label>Giá thỏa thuận:</label>
                <input type="text" name="giaThoaThuan" value="<%= item.getGiaThoaThuan() %>" />

                <label>Trạng thái:</label>
                <select name="trangThai" required>
                    <option value="TiepNhan" <%= item.getTrangThai().equals("TiepNhan") ? "selected" : "" %>>Tiếp nhận</option>
                    <option value="HoanTat" <%= item.getTrangThai().equals("HoanTat") ? "selected" : "" %>>Hoàn tất</option>
                    <option value="Huy" <%= item.getTrangThai().equals("Huy") ? "selected" : "" %>>Hủy</option>
                </select>

                <!-- Input file để chọn ảnh -->
                <label>Hình ảnh:</label>
                <input type="file" name="hinhAnhFile" accept="image/*" />
                <small>Chọn ảnh mới từ máy tính của bạn (nếu muốn thay đổi)</small>

                <!-- Hidden field để lưu tên file -->
                <input type="hidden" name="hinhAnh" id="hinhAnh" value="<%= item.getHinhAnh() != null ? item.getHinhAnh() : "" %>" />
                
                <%-- Hiển thị hình ảnh hiện tại --%>
                <% if (item.getHinhAnh() != null && !item.getHinhAnh().isEmpty()) { %>
                    <div style="margin-top: 10px;">
                        <p>Ảnh hiện tại:</p>
                        <img src="${pageContext.request.contextPath}/image/<%= item.getHinhAnh() %>" 
                             alt="<%= item.getTenMay() %>" 
                             style="max-width: 100px; max-height: 100px; border: 1px solid #ddd;">
                        <br>
                        <small>Tên file: <%= item.getHinhAnh() %></small>
                    </div>
                <% } %>

                <label>Mô tả chi tiết:</label>
                <textarea name="moTaChiTiet" rows="4"><%= item.getMoTaChiTiet() != null ? item.getMoTaChiTiet() : "" %></textarea>

                <label>Sản phẩm liên quan:</label>
                <input type="text" name="sanPhamLienQuan" value="<%= item.getSanPhamLienQuan() != null ? item.getSanPhamLienQuan() : "" %>" />

                <label>Địa chỉ:</label>
                <input type="text" name="diaChi" value="<%= item.getDiaChi() != null ? item.getDiaChi() : "" %>" />

                <div class="btn-group">
                    <button type="submit" class="btn">Cập nhật</button>
                    <a href="AdminOldDeviceServlet" class="btn btn-secondary">Hủy</a>
                </div>
            </form>
            <%
            }
            %>
        </div>
    </div>
</div>

<script>
// Lấy tên file khi người dùng chọn file
document.querySelector('input[name="hinhAnhFile"]').addEventListener('change', function(e) {
    if (this.files && this.files[0]) {
        var fileName = this.files[0].name;
        document.getElementById('hinhAnh').value = fileName;
        
        // Hiển thị preview ảnh mới
        var reader = new FileReader();
        reader.onload = function(e) {
            // Xóa preview cũ nếu có
            var oldPreview = document.getElementById('newImagePreview');
            if (oldPreview) {
                oldPreview.remove();
            }
            
            // Tạo preview mới
            var preview = document.createElement('div');
            preview.id = 'newImagePreview';
            preview.innerHTML = '<p>Ảnh mới:</p><img src="' + e.target.result + '" style="max-width: 200px; max-height: 200px; border: 1px solid #ddd;">';
            document.querySelector('input[name="hinhAnhFile"]').parentNode.appendChild(preview);
        }
        reader.readAsDataURL(this.files[0]);
    }
});
</script>
    <!-- JavaScript -->
    <script src="${pageContext.request.contextPath}/resources/jsadmin/admin-menu.js"></script>
</body>
</html>