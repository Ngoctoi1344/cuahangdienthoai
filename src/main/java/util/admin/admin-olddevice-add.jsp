<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Thêm máy cũ</title>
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
            Trang chủ / Thu máy cũ / Thêm máy cũ</div>
        <div class="admin-container">
            <h1>Thêm máy cũ</h1>
            <form action="AdminOldDeviceServlet" method="post" enctype="multipart/form-data">
                <input type="hidden" name="action" value="create" />

                <label>Mã người dùng:</label>
                <input type="number" name="maND" required />

                <label>Tên máy:</label>
                <input type="text" name="tenMay" required />

                <label>Hãng sản xuất:</label>
                <input type="text" name="hangSX" required />

                <label>Tình trạng:</label>
                <input type="text" name="tinhTrang" />

                <label>Giá đề xuất:</label>
                <input type="text" name="giaDeXuat" />

                <label>Giá thỏa thuận:</label>
                <input type="text" name="giaThoaThuan" />

                <div class="form-group">
                    <label>Trạng thái: <span class="required">*</span></label>
                    <select name="trangThai" required>
                        <option value="TiepNhan">Tiếp nhận</option>
                        <option value="HoanTat">Hoàn tất</option>
                        <option value="Huy">Hủy</option>
                    </select>
                </div>

                <!-- Input file để chọn ảnh -->
                <label>Hình ảnh:</label>
                <input type="file" name="hinhAnhFile" accept="image/*" />
                <small>Chọn ảnh từ máy tính của bạn</small>

                <!-- Hidden field để lưu tên file (sẽ được set bằng JavaScript) -->
                <input type="hidden" name="hinhAnh" id="hinhAnh" />

                <label>Mô tả chi tiết:</label>
                <textarea name="moTaChiTiet" rows="4"></textarea>

                <label>Sản phẩm liên quan:</label>
                <input type="text" name="sanPhamLienQuan" />

                <label>Địa chỉ:</label>
                <input type="text" name="diaChi" />

                <div class="btn-group">
                    <button type="submit" class="btn">Lưu</button>
                    <a href="AdminOldDeviceServlet" class="btn btn-secondary">Hủy</a>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
// Lấy tên file khi người dùng chọn file
document.querySelector('input[name="hinhAnhFile"]').addEventListener('change', function(e) {
    if (this.files && this.files[0]) {
        var fileName = this.files[0].name;
        document.getElementById('hinhAnh').value = fileName;
        
        // Hiển thị preview ảnh
        var reader = new FileReader();
        reader.onload = function(e) {
            // Xóa preview cũ nếu có
            var oldPreview = document.getElementById('imagePreview');
            if (oldPreview) {
                oldPreview.remove();
            }
            
            // Tạo preview mới
            var preview = document.createElement('div');
            preview.id = 'imagePreview';
            preview.innerHTML = '<p>Preview:</p><img src="' + e.target.result + '" style="max-width: 200px; max-height: 200px; border: 1px solid #ddd;">';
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