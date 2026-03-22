<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.chungcu.model.Apartment" %>
<%@ page import="com.chungcu.model.User" %>
<%
    String ctx = request.getContextPath();
    String msg = request.getParameter("msg");
    if ("added".equals(msg)) {
        msg = "Thêm căn hộ thành công";
    } else if ("updated".equals(msg)) {
        msg = "Chỉnh sửa thành công";
    } else if ("deleted".equals(msg)) {
        msg = "Xóa căn hộ thành công";
    } else if ("resAdded".equals(msg)) {
        msg = "Thêm thành viên thành công";
    } else if ("resUpdated".equals(msg)) {
        msg = "Cập nhật thành viên thành công";
    } else if ("resDeleted".equals(msg)) {
        msg = "Xóa thành viên thành công";
    }
    List<Apartment> apartments = (List<Apartment>) request.getAttribute("apartments");
    List<User> owners = (List<User>) request.getAttribute("owners"); // Danh sách cư dân để gán chủ hộ
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Thông tin căn hộ/Thuê | Apartment Pro</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root {
            --primary-color: #3498db;
            --bg-color: #f4f7f6;
            --success: #27ae60;
            --danger: #e74c3c;
            --warning: #f1c40f;
        }
        body {
            font-family: 'Segoe UI', sans-serif;
            margin: 0;
            display: flex;
            background: var(--bg-color);
            min-height: 100vh;
        }
        .main-content { flex-grow: 1; display: flex; flex-direction: column; min-width: 0; }
        .container { padding: 25px; }

        /* Card & Table */
        .card { background: white; padding: 20px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.05); }
        .card-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; gap: 10px; }

        .search-box { position: relative; }
        .search-box input { padding: 8px 35px 8px 15px; border-radius: 20px; border: 1px solid #ddd; width: 280px; }
        .search-box i { position: absolute; right: 12px; top: 10px; color: #999; }

        table { width: 100%; border-collapse: collapse; }
        th { background: #f8f9fa; padding: 12px; text-align: left; border-bottom: 2px solid #eee; color: #666; font-size: 13px; }
        td { padding: 12px; border-bottom: 1px solid #eee; font-size: 14px; }

        /* Apartment Status Badges */
        .badge { padding: 4px 8px; border-radius: 4px; font-size: 11px; font-weight: bold; }
        .status-occupied { background: #e8f5e9; color: #2e7d32; } /* Có người ở */
        .status-empty { background: #fff3cd; color: #856404; }    /* Trống */
        .status-maintenance { background: #f8d7da; color: #721c24; } /* Bảo trì */

        .btn { padding: 7px 14px; border: none; border-radius: 5px; cursor: pointer; font-size: 12px; display: inline-flex; align-items: center; gap: 6px; transition: 0.3s; }
        .btn-add { background: var(--primary-color); color: white; text-decoration: none; }
        .btn-edit { color: var(--primary-color); background: none; border: 1px solid #3498db33; }
        .btn-edit:hover { background: #3498db1a; }

        /* Modal */
        .modal { display: none; position: fixed; z-index: 1000; left: 0; top: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.5); }
        .modal-content { background: white; margin: 5% auto; padding: 25px; width: 450px; border-radius: 10px; animation: slideDown 0.3s; }
        @keyframes slideDown { from {transform: translateY(-50px); opacity: 0;} to {transform: translateY(0); opacity: 1;} }
        
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; margin-bottom: 5px; font-weight: 600; font-size: 13px; }
        .form-group input, .form-group select { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 6px; box-sizing: border-box; }
    </style>
</head>
<body>

    <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />

    <div class="main-content">
        <jsp:include page="/WEB-INF/jsp/common/header.jsp" />

        <div class="container">
            <% if (msg != null) { %>
                <div style="background:#d4edda; color:#155724; padding:10px; margin-bottom:15px; border-radius:5px; border-left: 5px solid var(--success);">
                    <i class="fas fa-check-circle"></i> <%= msg %>
                </div>
            <% } %>

            <div class="card">
                <div class="card-header">
                    <h2 style="margin:0;"><i class="fas fa-building" style="color: var(--primary-color);"></i> Quản lý Căn hộ</h2>
                    <div style="display: flex; gap: 10px;">
                        <div class="search-box">
                            <input type="text" id="userSearch" placeholder="Tìm số phòng, chủ hộ, tầng..." onkeyup="filterTable()">
                            <i class="fas fa-search"></i>
                        </div>
                        <button onclick="openModal()" class="btn btn-add">
                            <i class="fas fa-plus-circle"></i> Thêm căn hộ
                        </button>
                    </div>
                </div>

                <div style="overflow-x: auto;">
                    <table id="userTable">
                        <thead>
                            <tr>
                                <th>Số phòng</th>
                                <th>Tầng</th>
                                <th>Diện tích</th>
                                <th>Chủ sở hữu</th>
                                <th>Trạng thái</th>
                                <th style="text-align: right;">Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (apartments != null) { for (Apartment a : apartments) { %>
                            <tr class="user-row">
                                <td><strong><%= a.getNumber() %></strong></td>
                                <td>Tầng <%= a.getFloor() %></td>
                                <td><%= a.getArea() %> m²</td>
                                <td>
                                    <i class="fas fa-user-circle" style="color: #ccc;"></i> 
                                    <%= a.getOwner() != null ? a.getOwner().getFullName() : "<span style='color:#999'>Chưa có chủ</span>" %>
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
                                <td style="text-align: right;">
                                    <button class="btn btn-edit" title="Chỉnh sửa" onclick="editApartment('<%= a.getId() %>')">
                                        <i class="fas fa-edit"></i> Sửa
                                    </button>
                                    <form action="<%= ctx %>/admin/apartments" method="post" style="display:inline;" onsubmit="return confirm('Xóa căn hộ này?')">
                                        <input type="hidden" name="action" value="delete">
                                        <input type="hidden" name="id" value="<%= a.getId() %>">
                                        <button type="submit" class="btn" style="color: var(--danger); background: none; border: none;"><i class="fas fa-trash"></i></button>
                                    </form>
                                </td>
                            </tr>
                            <% }} %>
                        </tbody>
                    </table>
                </div>

                <jsp:include page="/WEB-INF/jsp/common/pagination.jsp" />
            </div>
        </div>
    </div>

    <div id="aptModal" class="modal">
        <div class="modal-content">
            <h3 id="modalTitle" style="margin-top: 0; border-bottom: 1px solid #eee; padding-bottom: 10px;">Thêm căn hộ mới</h3>
            <form action="<%= ctx %>/admin/apartments" method="post">
                <input type="hidden" name="action" id="formAction" value="add">
                <input type="hidden" name="id" id="aptId">
                
                <div class="form-group">
                    <label>Số phòng *</label>
                    <input type="text" name="roomNumber" id="roomNumber" placeholder="Ví dụ: P.102" required>
                </div>

                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 15px;">
                    <div class="form-group">
                        <label>Tầng *</label>
                        <input type="number" name="floor" id="floor" required>
                    </div>
                    <div class="form-group">
                        <label>Diện tích (m²) *</label>
                        <input type="number" step="0.1" name="area" id="area" required>
                    </div>
                </div>

                <div class="form-group">
                    <label>Chủ sở hữu</label>
                    <select name="ownerId" id="ownerId">
                        <option value="">-- Chọn chủ sở hữu (Nếu có) --</option>
                        <% if (owners != null) { for (User u : owners) { %>
                            <option value="<%= u.getId() %>"><%= u.getFullName() %> (<%= u.getUsername() %>)</option>
                        <% }} %>
                    </select>
                </div>

                <div class="form-group">
                    <label>Trạng thái</label>
                    <select name="status" id="status">
                        <option value="Trống">Trống</option>
                        <option value="Đang ở">Đang ở</option>
                        <option value="Bảo trì">Bảo trì</option>
                    </select>
                </div>

                <div style="text-align: right; gap: 10px; display: flex; justify-content: flex-end; margin-top: 20px;">
                    <button type="button" onclick="closeModal()" class="btn" style="background: #eee;">Hủy</button>
                    <button type="submit" class="btn btn-add">Lưu thông tin</button>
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

            if (typeof currentPg !== 'undefined') currentPg = 1;
            if (typeof initPagination === 'function') initPagination();
        }

        window.addEventListener('DOMContentLoaded', () => {
            if (typeof initPagination === 'function') initPagination();
        });

        function openModal() {
            document.getElementById('modalTitle').innerText = "Thêm căn hộ mới";
            document.getElementById('formAction').value = "add";
            document.getElementById('aptModal').style.display = 'block';
        }

        function closeModal() {
            document.getElementById('aptModal').style.display = 'none';
        }

        window.onclick = function(event) {
            if (event.target == document.getElementById('aptModal')) closeModal();
        }

        function editApartment(id) {
            document.getElementById('modalTitle').innerText = "Chỉnh sửa căn hộ";
            document.getElementById('formAction').value = "edit";
            document.getElementById('aptId').value = id;
            document.getElementById('aptModal').style.display = 'block';
        }
    </script>
</body>
</html>
