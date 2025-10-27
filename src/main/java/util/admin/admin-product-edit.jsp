<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Sửa sản phẩm</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/cssadmin/admin-base.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/cssadmin/admin-components.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/cssadmin/admin-product.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/cssadmin/admin-responsive.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/cssadmin/admin-menu.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>
    <!-- Header -->
    <div class="header">
        <div class="logo-section">
            <button class="menu-toggle">☰</button>
            <div class="logo">
                <div class="logo-icon">n.u.t</div>
            </div>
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

    <!-- Layout Container -->
    <div class="admin-layout">
        <!-- Sidebar -->
        <div class="sidebar">
            <div class="sidebar-title">Hệ thống quản trị</div>
            <nav class="sidebar-menu">
                <a href="${pageContext.request.contextPath}/admin/product/list" class="menu-item active"><span>📦</span>Sản phẩm</a>
                <a href="${pageContext.request.contextPath}/admin/category/list" class="menu-item"><span>📂</span>Danh mục</a>
                <a href="${pageContext.request.contextPath}/admin/order/list" class="menu-item"><span>🧾</span>Đơn hàng</a>
                <a href="${pageContext.request.contextPath}/admin/customer/list" class="menu-item"><span>👥</span>Khách hàng</a>
                <a href="${pageContext.request.contextPath}/AdminOldDeviceServlet" class="menu-item"><span>♻️</span>Thu máy cũ</a>
                <a href="${pageContext.request.contextPath}/AdminRepairScheduleServlet" class="menu-item"><span>🛠️</span>Lịch sửa chữa</a>
            </nav>
        </div>

        <!-- Main Content -->
        <div class="main-content">
                 <div class="breadcrumb">
                    <span>Trang chủ / Sửa sản phẩm</span>
                </div>
            <div class="admin-container">
                <!-- Page Header -->
                <div class="page-header">
                    <h1 class="page-title">Sửa sản phẩm</h1>
                    <a href="${pageContext.request.contextPath}/admin/product/list" class="back-button">Về danh sách</a>
                </div>

                <!-- Messages -->
                <c:if test="${not empty sessionScope.error}">
                    <div class="error-message">${sessionScope.error}</div>
                    <c:remove var="error" scope="session"/>
                </c:if>
                <c:if test="${not empty sessionScope.success}">
                    <div class="success-message">${sessionScope.success}</div>
                    <c:remove var="success" scope="session"/>
                </c:if>
                
                <c:choose>
                    <c:when test="${not empty product}">
                        <!-- Product Form -->
                        <form action="${pageContext.request.contextPath}/admin/product/edit?maSP=${product.maSP}" 
                              method="post" enctype="multipart/form-data" class="product-form">
                            
                            <!-- LEFT COLUMN - Basic Information -->
                            <div class="form-section-left">
                                <div class="form-section">
                                    <h2 class="section-title">Thông tin cơ bản</h2>
                                    <div class="form-grid-vertical">
                                        <div class="form-group">
                                            <label class="form-label">Tên</label>
                                            <input type="text" name="tenSP" class="form-input" value="${product.tenSP}" placeholder="Iphone 12" required />
                                        </div>

                                        <div class="form-group">
                                            <label class="form-label">Giá</label>
                                            <input type="number" name="gia" class="form-input" value="${product.gia}" placeholder="30000000" step="0.01" required />
                                        </div>

                                        <div class="form-group">
                                            <label class="form-label">Danh mục</label>
                                            <select name="maHang" class="form-select" required>
                                                <option value="">-Chọn danh mục-</option>
                                                <c:forEach var="brand" items="${brands}">
                                                    <option value="${brand.maDM}" ${brand.maDM == product.maHang ? 'selected' : ''}>${brand.tenDM}</option>
                                                </c:forEach>
                                            </select>
                                        </div>

                                        <div class="form-group">
                                            <label class="form-label">Số lượng</label>
                                            <input type="number" name="soLuong" class="form-input" value="${product.soLuong}" placeholder="10" required />
                                        </div>

                                        <div class="form-group">
                                            <label class="form-label">Tình trạng</label>
                                            <select name="tinhTrang" class="form-select" required>
                                                <option value="Moi" ${product.tinhTrang == 'Moi' ? 'selected' : ''}>Mới</option>
                                                <option value="Cu" ${product.tinhTrang == 'Cu' ? 'selected' : ''}>Cũ</option>
                                            </select>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- MIDDLE COLUMN - Description -->
                            <div class="form-section-middle">
                                <!-- Mô tả chi tiết -->
                                <div class="form-section">
                                    <h2 class="section-title">Mô tả chi tiết</h2>
                                    <textarea name="moTa" class="detailed-textarea" placeholder="Iphone 12 là sản phẩm mới nhất của Apple. Là một sản...">${product.moTa}</textarea>
                                </div>

                                <!-- Cấu hình chi tiết với bảng cuộn -->
                                <div class="form-section">
                                    <h2 class="section-title">Cấu hình chi tiết (tùy chọn)</h2>
                                    <div class="scrollable-specs-table">
                                        <table class="specs-table">
                                            <tr>
                                                <td class="spec-label">Màn hình:</td>
                                                <td class="spec-input"><input type="text" name="manHinh" class="form-input-small" value="${product.manHinh}" /></td>
                                            </tr>
                                            <tr>
                                                <td class="spec-label">CPU:</td>
                                                <td class="spec-input"><input type="text" name="cpu" class="form-input-small" value="${product.cpu}" /></td>
                                            </tr>
                                            <tr>
                                                <td class="spec-label">GPU:</td>
                                                <td class="spec-input"><input type="text" name="gpu" class="form-input-small" value="${product.gpu}" /></td>
                                            </tr>
                                            <tr>
                                                <td class="spec-label">RAM:</td>
                                                <td class="spec-input"><input type="text" name="ram" class="form-input-small" value="${product.ram}" /></td>
                                            </tr>
                                            <tr>
                                                <td class="spec-label">Bộ nhớ trong:</td>
                                                <td class="spec-input"><input type="text" name="boNhoTrong" class="form-input-small" value="${product.boNhoTrong}" /></td>
                                            </tr>
                                            <tr>
                                                <td class="spec-label">Hệ điều hành:</td>
                                                <td class="spec-input"><input type="text" name="heDieuHanh" class="form-input-small" value="${product.heDieuHanh}" /></td>
                                            </tr>
                                            <tr>
                                                <td class="spec-label">Camera trước:</td>
                                                <td class="spec-input"><input type="text" name="cameraTruoc" class="form-input-small" value="${product.cameraTruoc}" /></td>
                                            </tr>
                                            <tr>
                                                <td class="spec-label">Camera sau:</td>
                                                <td class="spec-input"><input type="text" name="cameraSau" class="form-input-small" value="${product.cameraSau}" /></td>
                                            </tr>
                                            <tr>
                                                <td class="spec-label">Quay video:</td>
                                                <td class="spec-input"><input type="text" name="quayVideo" class="form-input-small" value="${product.quayVideo}" /></td>
                                            </tr>
                                            <tr>
                                                <td class="spec-label">Dung lượng pin:</td>
                                                <td class="spec-input"><input type="text" name="dungLuongPin" class="form-input-small" value="${product.dungLuongPin}" /></td>
                                            </tr>
                                            <tr>
                                                <td class="spec-label">Sạc nhanh:</td>
                                                <td class="spec-input"><input type="text" name="sacNhanh" class="form-input-small" value="${product.sacNhanh}" /></td>
                                            </tr>
                                            <tr>
                                                <td class="spec-label">Sạc không dây:</td>
                                                <td class="spec-input"><input type="text" name="sacKhongDay" class="form-input-small" value="${product.sacKhongDay}" /></td>
                                            </tr>
                                            <tr>
                                                <td class="spec-label">SIM:</td>
                                                <td class="spec-input"><input type="text" name="sim" class="form-input-small" value="${product.sim}" /></td>
                                            </tr>
                                            <tr>
                                                <td class="spec-label">WiFi:</td>
                                                <td class="spec-input"><input type="text" name="wifi" class="form-input-small" value="${product.wifi}" /></td>
                                            </tr>
                                            <tr>
                                                <td class="spec-label">Bluetooth:</td>
                                                <td class="spec-input"><input type="text" name="bluetooth" class="form-input-small" value="${product.bluetooth}" /></td>
                                            </tr>
                                            <tr>
                                                <td class="spec-label">GPS:</td>
                                                <td class="spec-input"><input type="text" name="gps" class="form-input-small" value="${product.gps}" /></td>
                                            </tr>
                                            <tr>
                                                <td class="spec-label">Chất liệu:</td>
                                                <td class="spec-input"><input type="text" name="chatLieu" class="form-input-small" value="${product.chatLieu}" /></td>
                                            </tr>
                                            <tr>
                                                <td class="spec-label">Kích thước:</td>
                                                <td class="spec-input"><input type="text" name="kichThuoc" class="form-input-small" value="${product.kichThuoc}" /></td>
                                            </tr>
                                            <tr>
                                                <td class="spec-label">Trọng lượng:</td>
                                                <td class="spec-input"><input type="text" name="trongLuong" class="form-input-small" value="${product.trongLuong}" /></td>
                                            </tr>
                                            <tr>
                                                <td class="spec-label">Màu sắc:</td>
                                                <td class="spec-input"><input type="text" name="mauSac" class="form-input-small" value="${product.mauSac}" /></td>
                                            </tr>
                                        </table>
                                    </div>
                                </div>
                            </div>

                            <!-- RIGHT COLUMN - Images -->
                            <div class="form-section-right">
                                <div class="form-section">
                                    <h2 class="section-title">Hình ảnh sản phẩm</h2>
                                    <div class="upload-group highlight-upload">
                                        <label class="upload-label">Hình ảnh sản phẩm</label>
                                        <c:if test="${not empty product.hinhAnh}">
                                            <div class="current-image">
                                                <p class="image-label">Ảnh hiện tại:</p>
                                                <img src="${pageContext.request.contextPath}/image/${product.hinhAnh}" alt="Current Image" class="current-image-preview" />
                                            </div>
                                        </c:if>
                                        <label class="upload-button highlight-upload-btn" id="uploadBtn">
                                            <span style="color:#fff;font-weight:bold;"><i style="color:#2196F3;" class="fa fa-upload"></i> Tải ảnh lên</span>
                                            <input type="file" name="hinhAnhFile" accept="image/*" style="display: none;" id="fileInput" />
                                        </label>
                                        <div class="upload-hint">
                                            <small>Chấp nhận: JPG, PNG, GIF, WEBP (tối đa 10MB)</small>
                                        </div>
                                        <div id="imagePreview" class="image-preview" style="display: none;">
                                            <img id="previewImg" src="" alt="Preview" style="max-width: 200px; max-height: 200px; margin-top: 10px; border-radius: 8px;" />
                                            <div id="fileName" style="margin-top: 5px; font-size: 12px; color: #666;"></div>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Submit Button -->
                            <div class="form-actions">
                                <button type="submit" class="submit-button modern-submit-btn">
                                    <i class="fas fa-save"></i>
                                    <span>Lưu thay đổi</span>
                                </button>
                                <a href="${pageContext.request.contextPath}/admin/product/list" class="cancel-button">
                                    <i class="fas fa-times"></i>
                                    <span>Hủy bỏ</span>
                                </a>
                            </div>
                        </form>
                    </c:when>
                    <c:otherwise>
                        <div class="error-message">Sản phẩm không tồn tại hoặc không thể tải.</div>
                        <a href="${pageContext.request.contextPath}/admin/product/list" class="back-button">Quay lại danh sách</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', function() {
            // Menu toggle functionality
            const menuToggle = document.querySelector('.menu-toggle');
            const sidebar = document.querySelector('.sidebar');
            
            if (menuToggle && sidebar) {
                menuToggle.addEventListener('click', function() {
                    sidebar.classList.toggle('active');
                });
            }
            
            // File upload with preview
            const fileInput = document.getElementById('fileInput');
            const uploadBtn = document.getElementById('uploadBtn');
            const imagePreview = document.getElementById('imagePreview');
            const previewImg = document.getElementById('previewImg');
            const fileName = document.getElementById('fileName');
            
            if (fileInput && uploadBtn) {
                fileInput.addEventListener('change', function() {
                    if (this.files.length > 0) {
                        const file = this.files[0];
                        
                        // Validate file type
                        const validTypes = ['image/jpeg', 'image/jpg', 'image/png', 'image/gif', 'image/webp'];
                        if (!validTypes.includes(file.type)) {
                            alert('Chỉ chấp nhận file ảnh (JPG, PNG, GIF, WEBP)');
                            this.value = '';
                            return;
                        }
                        
                        // Validate file size (10MB)
                        if (file.size > 10 * 1024 * 1024) {
                            alert('File quá lớn. Kích thước tối đa là 10MB');
                            this.value = '';
                            return;
                        }
                        
                        // Show preview
                        const reader = new FileReader();
                        reader.onload = function(e) {
                            previewImg.src = e.target.result;
                            fileName.textContent = file.name;
                            imagePreview.style.display = 'block';
                            uploadBtn.querySelector('span').textContent = 'Thay đổi ảnh';
                        };
                        reader.readAsDataURL(file);
                    } else {
                        imagePreview.style.display = 'none';
                        uploadBtn.querySelector('span').textContent = '<i style="color:#2196F3;" class="fa fa-upload"></i> Tải ảnh lên';
                    }
                });
            }
        });
    </script>
    
    <!-- Admin Menu JavaScript -->
    <script src="${pageContext.request.contextPath}/resources/jsadmin/admin-menu.js"></script>
    <style>
        .highlight-upload {
            border: 2px solid #2196F3;
            background: #E3F2FD;
            border-radius: 8px;
            padding: 16px;
            margin-bottom: 16px;
        }
        .highlight-upload-btn {
            background: #2196F3;
            color: #fff !important;
            border-radius: 6px;
            padding: 8px 16px;
            cursor: pointer;
            font-weight: bold;
            display: inline-block;
            margin-top: 8px;
            box-shadow: 0 2px 8px rgba(33,150,243,0.15);
        }
        .highlight-upload-btn:hover {
            background: #1976D2;
        }
        
        /* Modern Button Styles */
        .form-actions {
            display: flex;
            gap: 16px;
            justify-content: center;
            margin-top: 32px;
            padding: 24px;
            background: #f8f9fa;
            border-radius: 12px;
            border: 1px solid #e9ecef;
        }
        
        .modern-submit-btn {
            background: linear-gradient(135deg, #007bff, #0056b3);
            color: white;
            border: none;
            padding: 14px 28px;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: all 0.3s ease;
            box-shadow: 0 4px 12px rgba(0, 123, 255, 0.3);
            min-width: 160px;
            justify-content: center;
        }
        
        .modern-submit-btn:hover {
            background: linear-gradient(135deg, #0056b3, #004085);
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(0, 123, 255, 0.4);
        }
        
        .modern-submit-btn:active {
            transform: translateY(0);
            box-shadow: 0 2px 8px rgba(0, 123, 255, 0.3);
        }
        
        .cancel-button {
            background: linear-gradient(135deg, #6c757d, #5a6268);
            color: white;
            text-decoration: none;
            padding: 14px 28px;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: all 0.3s ease;
            box-shadow: 0 4px 12px rgba(108, 117, 125, 0.3);
            min-width: 160px;
            justify-content: center;
        }
        
        .cancel-button:hover {
            background: linear-gradient(135deg, #5a6268, #495057);
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(108, 117, 125, 0.4);
            color: white;
            text-decoration: none;
        }
        
        .cancel-button:active {
            transform: translateY(0);
            box-shadow: 0 2px 8px rgba(108, 117, 125, 0.3);
        }
        
        .modern-submit-btn i,
        .cancel-button i {
            font-size: 18px;
        }
    </style>
</body>
</html>