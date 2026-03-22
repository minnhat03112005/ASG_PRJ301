<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.chungcu.model.Apartment" %>
<%@ page import="com.chungcu.model.User" %>
<%
    String ctx = request.getContextPath();
    String msg = request.getParameter("msg");
    String q = request.getParameter("q");
    List<Apartment> apartments = (List<Apartment>) request.getAttribute("apartments");
    List<User> owners = (List<User>) request.getAttribute("owners");
    List<User> tenants = (List<User>) request.getAttribute("tenants");
    String error = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Quản lý Chung cư | Apartment Pro</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

        <style>
            :root {
                --primary: #3498db;
                --dark: #2c3e50;
                --success: #27ae60;
                --danger: #e74c3c;
                --warning: #f1c40f;
                --bg: #f8f9fa;
                --card-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
            }

            body {
                font-family: 'Segoe UI', sans-serif;
                margin: 0;
                display: flex;
                background: var(--bg);
                min-height: 100vh;
                color: #333;
            }

            .main-content {
                flex-grow: 1;
                display: flex;
                flex-direction: column;
                min-width: 0;
            }

            .container {
                padding: 25px;
            }

            .card {
                background: white;
                padding: 30px;
                border-radius: 16px;
                box-shadow: var(--card-shadow);
            }

            .card-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 30px;
                gap: 20px;
                flex-wrap: wrap;
            }

            .page-title {
                margin: 0;
                font-size: 1.6rem;
                font-weight: 700;
                color: var(--dark);
                display: flex;
                align-items: center;
                gap: 10px;
            }

            .page-title i {
                color: var(--primary);
            }

            .header-actions {
                display: flex;
                align-items: center;
                gap: 12px;
                flex-wrap: wrap;
            }

            .search-box {
                position: relative;
                display: flex;
                align-items: center;
                gap: 8px;
            }

            .search-box input {
                width: 260px;
                padding: 12px 15px 12px 42px;
                border-radius: 10px;
                border: 1px solid #dee2e6;
                box-sizing: border-box;
                font-size: 0.95rem;
                outline: none;
            }

            .search-box input:focus {
                border-color: var(--primary);
                box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.1);
            }

            .search-box i {
                position: absolute;
                left: 15px;
                top: 14px;
                color: #999;
            }

            .table-responsive {
                overflow-x: auto;
            }

            table {
                width: 100%;
                border-collapse: collapse;
            }

            th {
                padding: 15px;
                background: #fafafa;
                font-size: 0.75rem;
                text-transform: uppercase;
                border-bottom: 2px solid #eee;
                text-align: left;
                color: #666;
            }

            td {
                padding: 18px 15px;
                border-bottom: 1px solid #f1f1f1;
                font-size: 14px;
                vertical-align: middle;
            }

            .badge {
                padding: 6px 12px;
                border-radius: 6px;
                font-size: 0.72rem;
                font-weight: 700;
                text-transform: uppercase;
            }

            .status-occupied {
                background: #dcfce7;
                color: #166534;
            }

            .status-empty {
                background: #fef9c3;
                color: #854d0e;
            }

            .status-maintenance {
                background: #fee2e2;
                color: #991b1b;
            }

            .btn {
                border: none;
                border-radius: 8px;
                cursor: pointer;
                font-weight: 600;
                display: inline-flex;
                align-items: center;
                justify-content: center;
                text-decoration: none;
                transition: 0.2s;
            }

            .btn-add {
                background: var(--primary);
                color: white;
                padding: 10px 20px;
            }

            .btn-edit {
                background: #f0f7ff;
                color: #007bff;
                padding: 8px 14px;
            }


            .btn-search {
                background: #f0f7ff;
                color: #007bff;
                padding: 10px 16px;
            }

            .btn-delete-icon:hover {
                background: #dc3545;
                color: white;
            }

            .btn-confirm-delete {
                background-color: #e74c3c;
                color: white;
                padding: 10px 25px;
            }

            .btn-delete {
                background: #fff1f1;
                color: #dc3545;
                min-width: 36px;
                min-height: 36px;
                padding: 0 15px;
                border: none;
                border-radius: 8px;
                cursor: pointer;
                display: inline-flex;
                align-items: center;
                justify-content: center;
                transition: 0.2s;
                font-weight: 600;
            }

            .btn-cancel {
                padding: 10px 25px;
                background: #eee;
                color: #666;
                cursor: pointer;
                border: none;
                border-radius: 8px;
            }

            .owner-info {
                display: flex;
                align-items: center;
                gap: 8px;
                color: var(--dark);
            }

            .owner-info i {
                color: #aaa;
            }

            .empty-text {
                text-align: center;
                color: #999;
                padding: 40px;
            }

            .alert-success {
                background: #ecfdf5;
                border-left: 4px solid var(--success);
                padding: 15px;
                border-radius: 8px;
                margin-bottom: 20px;
                color: #065f46;
            }

            .modal {
                display: none;
                position: fixed;
                inset: 0;
                z-index: 1000;
                background: rgba(0, 0, 0, 0.5);
                backdrop-filter: blur(4px);
            }

            .modal-content {
                background: white;
                margin: 10% auto;
                padding: 30px;
                width: 450px;
                max-width: 90%;
                border-radius: 20px;
                box-shadow: 0 20px 50px rgba(0, 0, 0, 0.2);
                animation: slideDown 0.3s ease;
            }

            @keyframes slideDown {
                from {
                    transform: translateY(-20px);
                    opacity: 0;
                }
                to {
                    transform: translateY(0);
                    opacity: 1;
                }
            }

            .modal-top {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 10px;
            }

            .modal-title {
                margin: 0;
                color: var(--dark);
                font-size: 1.4rem;
            }

            .btn-close {
                background: none;
                border: none;
                font-size: 1.5rem;
                cursor: pointer;
                color: #999;
            }

            .form-grid {
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 15px;
                margin-top: 20px;
            }

            .form-group {
                display: flex;
                flex-direction: column;
                gap: 6px;
                margin-bottom: 15px;
            }

            .form-group.full {
                grid-column: span 2;
            }

            .form-group label {
                font-size: 0.85rem;
                font-weight: 600;
                color: var(--dark);
                display: flex;
                align-items: center;
                gap: 8px;
            }

            .form-group label i {
                color: var(--primary);
                width: 14px;
            }

            .form-group input,
            .form-group select {
                width: 100%;
                padding: 11px 15px;
                border: 1px solid #ddd;
                border-radius: 10px;
                font-size: 0.95rem;
                outline: none;
                transition: 0.2s;
                box-sizing: border-box;
            }

            .form-group input:focus,
            .form-group select:focus {
                border-color: var(--primary);
                box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.1);
            }

            .modal-actions {
                margin-top: 35px;
                display: flex;
                gap: 12px;
                justify-content: flex-end;
            }

            .btn-cancel {
                padding: 10px 25px;
                background: #eee;
                color: #666;
            }
        </style>
    </head>
    <body>

        <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />

        <div class="main-content">
            <jsp:include page="/WEB-INF/jsp/common/header.jsp" />

            <div class="container">
                <% if (msg != null) { %>
                <div class="alert-success">
                    <i class="fas fa-check-circle"></i> <%= msg %>
                </div>
                <% } %>
                <% if (error != null) { %>
                <div style="background:#fff5f5; color:#b91c1c; padding:15px; margin-bottom:20px; border-radius:8px; border-left:4px solid #ef4444;">
                    <i class="fas fa-exclamation-triangle"></i> <%= error %>
                </div>
                <% } %>

                <div class="card">
                    <div class="card-header">
                        <h2 class="page-title">
                            Quản lý Chung cư
                        </h2>

                        <div class="header-actions">
                            <form class="search-box" action="<%= ctx %>/management/apartments" method="get">
                                <i class="fas fa-search"></i>
                                <input type="text" id="userSearch" name="q" value="<%= q != null ? q : "" %>" placeholder="Tìm căn hộ, chủ hộ...">
                                <button type="submit" class="btn btn-search">
                                    <i class="fas fa-search" style="margin-right: 6px;"></i>
                                    Tìm kiếm
                                </button>
                            </form>

                            <button type="button" onclick="openModal()" class="btn btn-add">
                                <i class="fas fa-plus-circle" style="margin-right: 8px;"></i>
                                Thêm căn hộ
                            </button>
                        </div>
                    </div>

                    <div class="table-responsive">
                        <table id="userTable">
                            <thead>
                                <tr>
                                    <th>Căn hộ</th>

                                    <th>Diện tích</th>
                                    <th>Chủ sở hữu</th>
                                    <th>Trạng thái</th>
                                    <th style="text-align: right;">Thao tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% if (apartments != null && !apartments.isEmpty()) { %>
                                <% for (Apartment a : apartments) { %>
                                <tr class="user-row" data-filtered="true">
                                    <td><strong>Phòng <%= a.getNumber() %></strong></td>

                                    <td><%= a.getArea() %> m²</td>
                                    <td>
                                        <div class="owner-info">
                                            <span><%= a.getOwner() != null ? a.getOwner().getFullName() : "Chưa có chủ" %></span>
                                        </div>
                                    </td>
                                    <td>
                                        <%
                                            String status;
                                            String statusClass;

                                            if (a.isRented()) {
                                                status = "Đang cho thuê";
                                                statusClass = "status-occupied";
                                            } else if (a.getOwner() != null) {
                                                status = "Chủ sở hữu";
                                                statusClass = "status-empty";
                                            } else {
                                                status = "Chưa cập nhật";
                                                statusClass = "status-maintenance";
                                            }
                                        %>
                                        <span class="badge <%= statusClass %>"><%= status %></span>
                                    </td>
                                    <td>
                                        <div style="display: flex; justify-content: flex-end; gap: 8px;">
                                            <button type="button"
                                                    class="btn btn-edit"
                                                    title="Chỉnh sửa"
                                                    data-id="<%= a.getId() %>"
                                                    data-number="<%= a.getNumber() %>"
                                                    data-area="<%= a.getArea() %>"
                                                    data-owner-id="<%= a.getOwner() != null ? a.getOwner().getId() : "" %>"
                                                    data-tenant-id="<%= a.getTenantRep() != null ? a.getTenantRep().getId() : "" %>"
                                                    data-rented="<%= a.isRented() %>"
                                                    onclick="editApartment(this)">
                                                <i class="fas fa-pen"></i>&nbsp;
                                            </button>

                                            <button type="button" class="btn btn-delete" title="Xóa" 
                                                    onclick="confirmDelete('<%= a.getId() %>')">
                                                <i class="fas fa-trash-alt"></i>
                                            </button>
                                        </div>
                                    </td>
                                </tr>
                                <% } %>
                                <% } else { %>
                                <tr>
                                    <td colspan="5" class="empty-text">Không có căn hộ nào.</td>
                                </tr>
                                <% } %>
                            </tbody>
                        </table>

                        <jsp:include page="/WEB-INF/jsp/common/pagination.jsp" />
                    </div>
                </div>
            </div>
        </div>

        <div id="aptModal" class="modal">
            <div class="modal-content">
                <div class="modal-top">
                    <h2 id="modalTitle" class="modal-title">Thêm căn hộ mới</h2>
                    <button type="button" class="btn-close" onclick="closeModal()">&times;</button>
                </div>

                <form action="<%= ctx %>/management/apartments" method="post">
                    <input type="hidden" name="action" id="formAction" value="add">
                    <input type="hidden" name="id" id="aptId">

                    <div class="form-group full">
                        <label><i class="fas fa-door-open"></i> Căn hộ *</label>
                        <input type="text" name="roomNumber" id="roomNumber" placeholder="Ví dụ: 102" required>
                    </div>

                    <div class="form-grid">
                        <div class="form-group full">
                            <label><i class="fas fa-ruler-combined"></i> Diện tích (m²) *</label>
                            <input type="number" step="0.1" name="area" id="area" required>
                        </div>
                    </div>

                    <div class="form-group">
                        <label><i class="fas fa-user"></i> Chủ sở hữu</label>
                        <select name="ownerId" id="ownerId">
                            <option value="">-- Chọn chủ sở hữu (Nếu có) --</option>
                            <% if (owners != null) { %>
                            <% for (User u : owners) { %>
                            <option value="<%= u.getId() %>"><%= u.getFullName() %> (<%= u.getUsername() %>)</option>
                            <% } %>
                            <% } %>
                        </select>
                    </div>
                    <div class="form-group">
                        <label><i class="fas fa-user-tag"></i> Đại diện thuê</label>
                        <select name="tenantId" id="tenantId">
                            <option value="">-- Chọn đại diện thuê (Nếu có) --</option>
                            <% if (tenants != null) { %>
                            <% for (User u : tenants) { %>
                            <option value="<%= u.getId() %>"><%= u.getFullName() %> (<%= u.getUsername() %>)</option>
                            <% } %>
                            <% } %>
                        </select>
                    </div>

                    <div class="form-group">
                        <label><i class="fas fa-key"></i> Hình thức sử dụng</label>
                        <select name="rented" id="rented">
                            <option value="false">Không cho thuê</option>
                            <option value="true">Đang cho thuê</option>
                        </select>
                    </div>

                    <div class="modal-actions">
                        <button type="button" onclick="closeModal()" class="btn btn-cancel">Hủy bỏ</button>
                        <button type="submit" class="btn btn-add">
                            <i class="fas fa-save" style="margin-right: 8px;"></i>
                            Lưu thông tin
                        </button>
                    </div>
                </form>
            </div>
        </div>
        <div id="deleteModal" class="modal">
            <div class="modal-content" style="max-width: 400px; text-align: center; padding: 30px;">
                <div style="color: #ef4444; font-size: 50px; margin-bottom: 20px;">
                    <i class="fas fa-exclamation-circle"></i>
                </div>
                <h2 style="margin-bottom: 10px;">Xác nhận xóa?</h2>
                <p style="color: #666; margin-bottom: 25px;">Hành động này không thể hoàn tác. Bạn có chắc chắn muốn xóa căn hộ này?</p>

                <form id="deleteForm" action="<%= ctx %>/management/apartments" method="post">
                    <input type="hidden" name="action" value="delete">
                    <input type="hidden" name="id" id="deleteAptId">
                    <div class="modal-actions" style="justify-content: center; gap: 15px;">
                        <button type="button" onclick="closeModal()" class="btn btn-cancel">Hủy bỏ</button>
                        <button type="submit" class="btn btn-delete" style="background: #ef4444; color: white">Đồng ý xóa</button>
                    </div>
                </form>
            </div>
        </div>

        <script>
            function filterTable() {
                const input = document.getElementById("userSearch").value.trim().toLowerCase();
                const rows = document.querySelectorAll("#userTable tbody tr.user-row");

                rows.forEach(row => {
                    const text = row.textContent.toLowerCase();
                    row.setAttribute("data-filtered", text.includes(input) ? "true" : "false");
                });

                if (typeof currentPg !== 'undefined')
                    currentPg = 1;
                if (typeof initPagination === 'function')
                    initPagination();
            }

            window.addEventListener('DOMContentLoaded', () => {
                if (typeof initPagination === 'function')
                    initPagination();
            });

            function openModal() {
                document.getElementById('modalTitle').innerText = "Thêm căn hộ mới";
                document.getElementById('formAction').value = "add";
                document.getElementById('aptId').value = "";
                document.getElementById('roomNumber').value = "";
                document.getElementById('area').value = "";
                document.getElementById('ownerId').value = "";
                document.getElementById('tenantId').value = "";
                document.getElementById('rented').value = "false";
                document.getElementById('aptModal').style.display = 'block';
            }

            function editApartment(btn) {
                document.getElementById('modalTitle').innerText = "Chỉnh sửa căn hộ";
                document.getElementById('formAction').value = "edit";
                document.getElementById('aptId').value = btn.getAttribute('data-id') || "";
                document.getElementById('roomNumber').value = btn.getAttribute('data-number') || "";
                document.getElementById('area').value = btn.getAttribute('data-area') || "";
                document.getElementById('ownerId').value = btn.getAttribute('data-owner-id') || "";
                document.getElementById('tenantId').value = btn.getAttribute('data-tenant-id') || "";
                document.getElementById('rented').value = (btn.getAttribute('data-rented') === "true") ? "true" : "false";
                document.getElementById('aptModal').style.display = 'block';
            }

            function confirmDelete(id) {
                document.getElementById('deleteAptId').value = id;
                document.getElementById('deleteModal').style.display = 'block';
            }

            function closeModal() {
                const aptModal = document.getElementById('aptModal');
                if (aptModal)
                    aptModal.style.display = 'none';
                const deleteModal = document.getElementById('deleteModal');
                if (deleteModal)
                    deleteModal.style.display = 'none';
            }
            window.onclick = function (event) {
                const aptModal = document.getElementById('aptModal');
                const deleteModal = document.getElementById('deleteModal');

                if (event.target === aptModal || event.target === deleteModal) {
                    closeModal();
                }
            }
        </script>
    </body>
</html>
