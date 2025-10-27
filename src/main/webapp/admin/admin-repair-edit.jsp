<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.admin.RepairSchedule" %>
<%@ page import="java.text.SimpleDateFormat" %>
<!DOCTYPE html>
<html>
<head>
    <title>Chỉnh sửa lịch sửa chữa</title>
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
            <a href="${pageContext.request.contextPath}/AdminOldDeviceServlet" class="menu-item"><span>♻️</span>Thu máy cũ</a>
            <a href="${pageContext.request.contextPath}/AdminRepairScheduleServlet" class="menu-item active"><span>🛠️</span>Lịch sửa chữa</a>
        </nav>
    </div>

    <div class="main-content">
        <div class="admin-container">
        <div class="breadcrumb">
                Trang chủ / Sửa chữa
        </div>        	
            <%
            RepairSchedule item = (RepairSchedule) request.getAttribute("item");
            if (item == null) {
            %>
            <p>Không tìm thấy dữ liệu.</p>
            <a href="AdminRepairScheduleServlet" class="btn">Quay lại</a>
            <%
            } else {
                // Format ngày hoàn tất cho input datetime-local
                String ngayHoanTatValue = "";
                if (item.getNgayHoanTat() != null) {
                    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm");
                    ngayHoanTatValue = sdf.format(item.getNgayHoanTat());
                }
            %>
            <h1>Chỉnh sửa lịch sửa chữa</h1>
            <form action="AdminRepairScheduleServlet" method="post">
                <input type="hidden" name="action" value="update" />
                <input type="hidden" name="maSC" value="<%= item.getMaSC() %>" />

                <label>Mã người dùng:</label>
                <input type="number" name="maND" value="<%= item.getMaND() %>" required />

                <label>Tên thiết bị:</label>
                <input type="text" name="tenThietBi" value="<%= item.getTenThietBi() %>" required />

                <label>Mô tả lỗi:</label>
                <input type="text" name="moTaLoi" value="<%= item.getMoTaLoi() != null ? item.getMoTaLoi() : "" %>" />

                <label>Chi phí dự kiến:</label>
                <input type="text" name="chiPhiDuKien" value="<%= item.getChiPhiDuKien() != null ? item.getChiPhiDuKien() : "" %>" />

                <label>Chi phí thực tế:</label>
                <input type="text" name="chiPhiThucTe" value="<%= item.getChiPhiThucTe() != null ? item.getChiPhiThucTe() : "" %>" />

                <label>Trạng thái:</label>
                <select name="trangThai" required>
                    <option value="TiepNhan" <%= "TiepNhan".equals(item.getTrangThai()) ? "selected" : "" %>>Tiếp nhận</option>
                    <option value="DangSua" <%= "DangSua".equals(item.getTrangThai()) ? "selected" : "" %>>Đang sửa</option>
                    <option value="HoanTat" <%= "HoanTat".equals(item.getTrangThai()) ? "selected" : "" %>>Hoàn tất</option>
                    <option value="Huy" <%= "Huy".equals(item.getTrangThai()) ? "selected" : "" %>>Hủy</option>
                </select>

                <label>Ngày hoàn tất:</label>
                <input type="datetime-local" name="ngayHoanTat" value="<%= ngayHoanTatValue %>" />

                <div class="btn-group">
                    <button type="submit" class="btn">Cập nhật</button>
                    <a href="AdminRepairScheduleServlet" class="btn btn-secondary">Hủy</a>
                </div>
            </form>
            <%
            }
            %>
        </div>
    </div>
</div>
    <!-- JavaScript -->
    <script src="${pageContext.request.contextPath}/resources/jsadmin/admin-menu.js"></script>
</body>
</html>