<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.util.List" %>
        <%@ page import="com.chungcu.model.User" %>
            <%@ page import="com.chungcu.model.Role" %>
                <% String ctx=request.getContextPath(); String msg=request.getParameter("msg"); String error=(String)
                    request.getAttribute("error"); List<User> users = (List<User>) request.getAttribute("users");
                        List<Role> roles = (List<Role>) request.getAttribute("roles");
                                User currentUser = (User) session.getAttribute("currentUser");
                                %>
                                <!DOCTYPE html>
                                <html lang="vi">

                                <head>
                                    <meta charset="UTF-8">
                                    <meta name="viewport" content="width=device-width, initial-scale=1.0">
                                    <title>Quản lý Người dùng | Apartment Pro</title>
                                    <link rel="stylesheet"
                                        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
                                    <style>
                                        :root {
                                            --primary-color: #3498db;
                                            --bg-color: #f4f7f6;
                                            --success: #27ae60;
                                            --danger: #e74c3c;
                                            --warning: #f39c12;
                                        }

                                        body {
                                            font-family: 'Segoe UI', sans-serif;
                                            margin: 0;
                                            display: flex;
                                            background: var(--bg-color);
                                            min-height: 100vh;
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

                                        /* Card & Table */
                                        .card {
                                            background: white;
                                            padding: 20px;
                                            border-radius: 10px;
                                            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
                                        }

                                        .card-header {
                                            display: flex;
                                            justify-content: space-between;
                                            align-items: center;
                                            margin-bottom: 20px;
                                            gap: 10px;
                                        }

                                        .search-box {
                                            position: relative;
                                        }

                                        .search-box input {
                                            padding: 8px 35px 8px 15px;
                                            border-radius: 20px;
                                            border: 1px solid #ddd;
                                            width: 300px;
                                        }

                                        .search-box i {
                                            position: absolute;
                                            right: 12px;
                                            top: 10px;
                                            color: #999;
                                        }

                                        table {
                                            width: 100%;
                                            border-collapse: collapse;
                                        }

                                        th {
                                            background: #f8f9fa;
                                            padding: 12px;
                                            text-align: left;
                                            border-bottom: 2px solid #eee;
                                            color: #666;
                                            font-size: 13px;
                                        }

                                        td {
                                            padding: 12px;
                                            border-bottom: 1px solid #eee;
                                            font-size: 14px;
                                            vertical-align: middle;
                                        }

                                        /* Badges */
                                        .badge {
                                            padding: 4px 10px;
                                            border-radius: 4px;
                                            font-size: 11px;
                                            font-weight: bold;
                                        }

                                        .badge-admin {
                                            background: #fee2e2;
                                            color: #991b1b;
                                        }

                                        .badge-resident {
                                            background: #dcfce7;
                                            color: #166534;
                                        }

                                        .badge-staff {
                                            background: #fef9c3;
                                            color: #854d0e;
                                        }

                                        .status-pill {
                                            display: inline-flex;
                                            align-items: center;
                                            gap: 5px;
                                            padding: 4px 10px;
                                            border-radius: 20px;
                                            font-size: 11px;
                                            font-weight: bold;
                                            text-decoration: none;
                                            cursor: pointer;
                                            border: none;
                                        }

                                        .status-active {
                                            background: #ecfdf5;
                                            color: #059669;
                                        }

                                        .status-inactive {
                                            background: #fef2f2;
                                            color: #dc2626;
                                        }

                                        /* Buttons */
                                        .btn {
                                            padding: 8px 15px;
                                            border: none;
                                            border-radius: 6px;
                                            cursor: pointer;
                                            font-size: 12px;
                                            display: inline-flex;
                                            align-items: center;
                                            gap: 6px;
                                            transition: 0.2s;
                                            text-decoration: none;
                                        }

                                        .btn-primary {
                                            background: var(--primary-color);
                                            color: white;
                                        }

                                        .btn-primary:hover {
                                            background: #2980b9;
                                        }

                                        .btn-edit {
                                            background: #f0f7ff;
                                            color: #007bff;
                                            width: 32px;
                                            height: 32px;
                                            padding: 0;
                                            justify-content: center;
                                        }

                                        .btn-delete {
                                            background: #fff1f1;
                                            color: #dc3545;
                                            width: 32px;
                                            height: 32px;
                                            padding: 0;
                                            justify-content: center;
                                        }

                                        .btn-edit:hover {
                                            background: #007bff;
                                            color: white;
                                        }

                                        .btn-delete:hover {
                                            background: #dc3545;
                                            color: white;
                                        }

                                        /* User meta */
                                        .user-name {
                                            font-weight: 600;
                                            color: #2c3e50;
                                            display: block;
                                        }

                                        .user-un {
                                            font-size: 12px;
                                            color: #7f8c8d;
                                        }

                                        /* Modal */
                                        .modal {
                                            display: none;
                                            position: fixed;
                                            z-index: 1000;
                                            left: 0;
                                            top: 0;
                                            width: 100%;
                                            height: 100%;
                                            background: rgba(0, 0, 0, 0.5);
                                            backdrop-filter: blur(3px);
                                        }

                                        .modal-content {
                                            background: white;
                                            margin: 5% auto;
                                            padding: 25px;
                                            width: 540px;
                                            max-width: 95%;
                                            border-radius: 12px;
                                            box-shadow: 0 5px 30px rgba(0, 0, 0, 0.2);
                                        }

                                        .modal-header {
                                            display: flex;
                                            justify-content: space-between;
                                            align-items: center;
                                            border-bottom: 1px solid #eee;
                                            padding-bottom: 15px;
                                            margin-bottom: 20px;
                                        }

                                        .modal-header h3 {
                                            margin: 0;
                                            font-size: 1.1rem;
                                            color: #2c3e50;
                                        }

                                        .modal-close {
                                            background: none;
                                            border: none;
                                            font-size: 1.4rem;
                                            cursor: pointer;
                                            color: #999;
                                            line-height: 1;
                                        }

                                        .form-grid {
                                            display: grid;
                                            grid-template-columns: 1fr 1fr;
                                            gap: 15px;
                                        }

                                        .form-group {
                                            display: flex;
                                            flex-direction: column;
                                            gap: 5px;
                                        }

                                        .form-group.full {
                                            grid-column: span 2;
                                        }

                                        .form-group label {
                                            font-size: 12px;
                                            font-weight: 600;
                                            color: #555;
                                        }

                                        .form-group label i {
                                            color: var(--primary-color);
                                            margin-right: 5px;
                                        }

                                        .form-group input,
                                        .form-group select {
                                            padding: 9px 12px;
                                            border: 1px solid #ddd;
                                            border-radius: 6px;
                                            font-size: 14px;
                                            outline: none;
                                            transition: 0.2s;
                                            box-sizing: border-box;
                                            width: 100%;
                                        }

                                        .form-group input:focus,
                                        .form-group select:focus {
                                            border-color: var(--primary-color);
                                            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.1);
                                        }

                                        .alert {
                                            padding: 12px 15px;
                                            border-radius: 8px;
                                            margin-bottom: 15px;
                                            display: flex;
                                            align-items: center;
                                            gap: 10px;
                                        }

                                        .alert-success {
                                            background: #d4edda;
                                            color: #155724;
                                            border-left: 5px solid var(--success);
                                        }

                                        .alert-danger {
                                            background: #f8d7da;
                                            color: #721c24;
                                            border-left: 5px solid var(--danger);
                                        }
                                    </style>
                                </head>

                                <body>

                                    <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />

                                    <div class="main-content">
                                        <jsp:include page="/WEB-INF/jsp/common/header.jsp" />

                                        <div class="container">
                                            <% if (msg !=null) { String msgText="added" .equals(msg)
                                                ? "Thêm thành viên mới thành công!" : "updated" .equals(msg)
                                                ? "Cập nhật thông tin thành viên thành công!" : "deleted" .equals(msg)
                                                ? "Xóa tài khoản thành công!" : msg; %>
                                                <div class="alert alert-success">
                                                    <i class="fas fa-check-circle"></i>
                                                    <%= msgText %>
                                                </div>
                                                <% } %>
                                                    <% if (error !=null) { %>
                                                        <div class="alert alert-danger">
                                                            <i class="fas fa-exclamation-circle"></i>
                                                            <%= error %>
                                                        </div>
                                                        <% } %>

                                                            <div class="card">
                                                                <div class="card-header">
                                                                    <h2 style="margin:0;"><i class="fas fa-users-cog"
                                                                            style="color: var(--primary-color);"></i>
                                                                        Quản lý Người dùng</h2>
                                                                    <div
                                                                        style="display: flex; gap: 10px; align-items: center;">
                                                                        <div class="search-box">
                                                                            <input type="text" id="userSearch"
                                                                                placeholder="Tìm tên, SĐT, tên đăng nhập..."
                                                                                onkeyup="filterTable()">
                                                                            <i class="fas fa-search"></i>
                                                                        </div>
                                                                        <button onclick="openAddModal()"
                                                                            class="btn btn-primary">
                                                                            <i class="fas fa-user-plus"></i> Thêm thành
                                                                            viên
                                                                        </button>
                                                                    </div>
                                                                </div>

                                                                <div style="overflow-x: auto;">
                                                                    <table id="userTable">
                                                                        <thead>
                                                                            <tr>
                                                                                <th>Thông tin</th>
                                                                                <th>Liên hệ</th>
                                                                                <th>Vai trò</th>
                                                                                <th>Trạng thái</th>
                                                                                <th style="text-align: right;">Thao tác
                                                                                </th>
                                                                            </tr>
                                                                        </thead>
                                                                        <tbody>
                                                                            <% if (users !=null && !users.isEmpty()) {
                                                                                for (User u : users) { String
                                                                                roleCode=(u.getRole() !=null) ?
                                                                                u.getRole().getCode() : "" ; String
                                                                                roleClass="badge-staff" ; if
                                                                                ("ADMIN".equals(roleCode))
                                                                                roleClass="badge-admin" ; else if
                                                                                ("OWNER".equals(roleCode))
                                                                                roleClass="badge-resident" ; String
                                                                                statusClass=u.isActive()
                                                                                ? "status-active" : "status-inactive" ;
                                                                                String statusTitle=u.isActive()
                                                                                ? "Khóa tài khoản"
                                                                                : "Kích hoạt tài khoản" ; String
                                                                                uPhone=u.getPhone() !=null ?
                                                                                u.getPhone() : "" ; String
                                                                                uEmail=u.getEmail() !=null ?
                                                                                u.getEmail() : "" ; String
                                                                                uRoleId=(u.getRole() !=null) ?
                                                                                String.valueOf(u.getRole().getId()) : ""
                                                                                ; %>
                                                                                <tr class="user-row">
                                                                                    <td>
                                                                                        <span class="user-name">
                                                                                            <%= u.getFullName() %>
                                                                                        </span>
                                                                                        <span class="user-un">@<%=
                                                                                                u.getUsername() %>
                                                                                        </span>
                                                                                    </td>
                                                                                    <td>
                                                                                        <div
                                                                                            style="font-size: 13px; color: #555;">
                                                                                            <i class="fas fa-phone-alt"
                                                                                                style="width:14px; color:#aaa;"></i>
                                                                                            <%= u.getPhone() !=null ?
                                                                                                u.getPhone() : "N/A" %>
                                                                                        </div>
                                                                                        <div
                                                                                            style="font-size: 13px; color: #555; margin-top: 3px;">
                                                                                            <i class="fas fa-envelope"
                                                                                                style="width:14px; color:#aaa;"></i>
                                                                                            <%= u.getEmail() !=null ?
                                                                                                u.getEmail() : "N/A" %>
                                                                                        </div>
                                                                                    </td>
                                                                                    <td>
                                                                                        <span
                                                                                            class="badge <%= roleClass %>">
                                                                                            <%= (u.getRole() !=null) ?
                                                                                                u.getRole().getName()
                                                                                                : "Chưa rõ" %>
                                                                                        </span>
                                                                                    </td>
                                                                                    <td>
                                                                                        <a href="<%= ctx %>/admin/users?action=toggleStatus&id=<%= u.getId() %>"
                                                                                            class="status-pill <%= statusClass %>"
                                                                                            title="Nhấn để <%= statusTitle %>">
                                                                                            <span
                                                                                                style="width:6px;height:6px;border-radius:50%;background:currentColor;"></span>
                                                                                            <%= u.isActive()
                                                                                                ? "Hoạt động"
                                                                                                : "Đã khóa" %>
                                                                                        </a>
                                                                                    </td>
                                                                                    <td style="text-align: right;">
                                                                                        <div
                                                                                            style="display: flex; justify-content: flex-end; gap: 6px;">
                                                                                            <button
                                                                                                class="btn btn-edit btn-edit-trigger"
                                                                                                data-id="<%= u.getId() %>"
                                                                                                data-username="<%= u.getUsername() %>"
                                                                                                data-fullname="<%= u.getFullName() %>"
                                                                                                data-phone="<%= uPhone %>"
                                                                                                data-email="<%= uEmail %>"
                                                                                                data-roleid="<%= uRoleId %>"
                                                                                                data-active="<%= u.isActive() %>"
                                                                                                title="Chỉnh sửa">
                                                                                                <i
                                                                                                    class="fas fa-pen"></i>
                                                                                            </button>
                                                                                            <% if (currentUser==null ||
                                                                                                u.getId()
                                                                                                !=currentUser.getId()) {
                                                                                                %>
                                                                                                <button type="button"
                                                                                                    class="btn btn-delete"
                                                                                                    onclick="openDeleteModal('<%= u.getId() %>')"
                                                                                                    title="Xóa">
                                                                                                    <i
                                                                                                        class="fas fa-trash-alt"></i>
                                                                                                </button>
                                                                                                <% } %>
                                                                                        </div>
                                                                                    </td>
                                                                                </tr>
                                                                                <% } } else { %>
                                                                                    <tr>
                                                                                        <td colspan="5"
                                                                                            style="text-align: center; color: #999; padding: 40px;">
                                                                                            <i class="fas fa-users-slash"
                                                                                                style="font-size: 2rem; display: block; margin-bottom: 10px;"></i>
                                                                                            Không tìm thấy người dùng
                                                                                            nào.
                                                                                        </td>
                                                                                    </tr>
                                                                                    <% } %>
                                                                        </tbody>
                                                                    </table>

                                                                    <jsp:include
                                                                        page="/WEB-INF/jsp/common/pagination.jsp" />
                                                                </div>
                                                            </div>
                                        </div>
                                    </div>

                                    <!-- Modal Thêm / Sửa -->
                                    <div id="userModal" class="modal">
                                        <div class="modal-content">
                                            <div class="modal-header">
                                                <h3 id="modalTitle"><i class="fas fa-user-plus"
                                                        style="color:var(--primary-color); margin-right:8px;"></i> Thêm
                                                    tài khoản</h3>
                                                <button class="modal-close" onclick="closeModal()">&times;</button>
                                            </div>
                                            <form method="post" action="<%= ctx %>/admin/users">
                                                <input type="hidden" name="action" id="formAction" value="add">
                                                <input type="hidden" name="id" id="userId">

                                                <div class="form-grid">
                                                    <div class="form-group">
                                                        <label><i class="fas fa-user-circle"></i>Tên đăng nhập *</label>
                                                        <input type="text" name="username" id="userName" required
                                                            placeholder="nva_01">
                                                    </div>
                                                    <div class="form-group" id="pwdGroup">
                                                        <label><i class="fas fa-lock"></i>Mật khẩu *</label>
                                                        <input type="password" name="password" id="userPwd"
                                                            placeholder="••••••••">
                                                    </div>
                                                    <div class="form-group full">
                                                        <label><i class="fas fa-address-card"></i>Họ và tên *</label>
                                                        <input type="text" name="fullName" id="userFullName" required
                                                            placeholder="Nguyễn Văn A">
                                                    </div>
                                                    <div class="form-group">
                                                        <label><i class="fas fa-phone"></i>Số điện thoại *</label>
                                                        <input type="text" name="phone" id="userPhone"
                                                            placeholder="09xxxxxxxx" required>
                                                    </div>
                                                    <div class="form-group">
                                                        <label><i class="fas fa-envelope"></i>Email</label>
                                                        <input type="email" name="email" id="userEmail"
                                                            placeholder="email@vi-du.com">
                                                    </div>
                                                    <div class="form-group">
                                                        <label><i class="fas fa-shield-alt"></i>Quyền hạn *</label>
                                                        <select name="roleId" id="userRoleId" required>
                                                            <% if (roles !=null) { for (Role r : roles) { %>
                                                                <option value="<%= r.getId() %>">
                                                                    <%= r.getName() %>
                                                                </option>
                                                                <% } } %>
                                                        </select>
                                                    </div>
                                                    <div class="form-group"
                                                        style="justify-content: flex-end; padding-top: 20px;">
                                                        <label
                                                            style="display: flex; align-items: center; gap: 8px; cursor: pointer; font-weight: 500;">
                                                            <input type="checkbox" name="active" id="userActive"
                                                                value="true" checked style="width: 16px; height: 16px;">
                                                            Tài khoản hoạt động
                                                        </label>
                                                    </div>
                                                </div>

                                                <div
                                                    style="margin-top: 25px; display: flex; gap: 10px; justify-content: flex-end;">
                                                    <button type="button" class="btn"
                                                        style="background:#eee; color:#555;" onclick="closeModal()">Hủy
                                                        bỏ</button>
                                                    <button type="submit" class="btn btn-primary" id="btnSubmit">
                                                        <i class="fas fa-save"></i> Lưu dữ liệu
                                                    </button>
                                                </div>
                                            </form>
                                        </div>
                                    </div>

                                    <!-- Modal Xóa -->
                                    <div id="deleteModal" class="modal">
                                        <div class="modal-content" style="width: 400px;">
                                            <div class="modal-header">
                                                <h3><i class="fas fa-exclamation-triangle"
                                                        style="color:var(--danger); margin-right:8px;"></i>Xác nhận xóa
                                                </h3>
                                                <button class="modal-close"
                                                    onclick="closeDeleteModal()">&times;</button>
                                            </div>
                                            <p style="color:#555; line-height:1.6; margin: 0 0 20px 0;">
                                                Bạn có chắc chắn muốn xóa tài khoản này? Hành động này không thể hoàn
                                                tác.
                                            </p>
                                            <form method="post" action="<%= ctx %>/admin/users">
                                                <input type="hidden" name="action" value="delete">
                                                <input type="hidden" name="id" id="deleteUserId">
                                                <div style="display: flex; justify-content: flex-end; gap: 10px;">
                                                    <button type="button" class="btn"
                                                        style="background:#eee; padding:8px 20px;"
                                                        onclick="closeDeleteModal()">Hủy</button>
                                                    <button type="submit" class="btn"
                                                        style="background:var(--danger); color:white; padding:8px 20px;">
                                                        <i class="fas fa-trash-alt"></i> Xác nhận xóa
                                                    </button>
                                                </div>
                                            </form>
                                        </div>
                                    </div>

                                    <script>
                                        const userModal = document.getElementById('userModal');
                                        const deleteModal = document.getElementById('deleteModal');

                                        function openAddModal() {
                                            document.getElementById('modalTitle').innerHTML = '<i class="fas fa-user-plus" style="color:var(--primary-color);margin-right:8px;"></i> Thêm tài khoản mới';
                                            document.getElementById('formAction').value = 'add';
                                            document.getElementById('userId').value = '';
                                            document.getElementById('userName').value = '';
                                            document.getElementById('userName').disabled = false;
                                            document.getElementById('userFullName').value = '';
                                            document.getElementById('userPhone').value = '';
                                            document.getElementById('userEmail').value = '';
                                            document.getElementById('userPwd').required = true;
                                            document.getElementById('pwdGroup').style.display = 'flex';
                                            userModal.style.display = 'block';
                                        }

                                        function closeModal() { userModal.style.display = 'none'; }
                                        function closeDeleteModal() { deleteModal.style.display = 'none'; }

                                        document.addEventListener('click', function (e) {
                                            const btn = e.target.closest('.btn-edit-trigger');
                                            if (!btn) return;
                                            const d = btn.dataset;
                                            document.getElementById('modalTitle').innerHTML = '<i class="fas fa-user-edit" style="color:var(--primary-color);margin-right:8px;"></i> Cập nhật tài khoản';
                                            document.getElementById('formAction').value = 'edit';
                                            document.getElementById('userId').value = d.id;
                                            document.getElementById('userName').value = d.username;
                                            document.getElementById('userName').disabled = true;
                                            document.getElementById('userFullName').value = d.fullname;
                                            document.getElementById('userPhone').value = d.phone;
                                            document.getElementById('userEmail').value = d.email;
                                            document.getElementById('userRoleId').value = d.roleid;
                                            document.getElementById('userActive').checked = d.active === 'true';
                                            document.getElementById('userPwd').required = false;
                                            document.getElementById('pwdGroup').style.display = 'none';
                                            userModal.style.display = 'block';
                                        });

                                        function openDeleteModal(userId) {
                                            document.getElementById('deleteUserId').value = userId;
                                            deleteModal.style.display = 'block';
                                        }

                                        window.onclick = function (e) {
                                            if (e.target === userModal) closeModal();
                                            if (e.target === deleteModal) closeDeleteModal();
                                        };

                                        function filterTable() {
                                            const input = document.getElementById('userSearch').value.trim().toLowerCase();
                                            document.querySelectorAll('#userTable tbody tr.user-row').forEach(row => {
                                                row.setAttribute('data-filtered', row.textContent.toLowerCase().includes(input) ? 'true' : 'false');
                                            });
                                            if (typeof currentPg !== 'undefined') currentPg = 1;
                                            if (typeof initPagination === 'function') initPagination();
                                        }

                                        window.addEventListener('DOMContentLoaded', () => {
                                            if (typeof initPagination === 'function') initPagination();
                                        });
                                    </script>
                                </body>

                                </html>