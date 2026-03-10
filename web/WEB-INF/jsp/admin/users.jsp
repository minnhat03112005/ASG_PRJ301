<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<<<<<<< HEAD
=======
<<<<<<< HEAD
>>>>>>> 3e36dc487d9aab5a7baddf1ecb80dae6b4c6ec68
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
                                    <title>Quản lý người dùng | Apartment Pro</title>
                                    <link rel="stylesheet"
                                        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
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
                                            background: var(--bg);
                                            color: #333;
                                        }

                                        /* ===== LAYOUT & TABLE (GIỮ NGUYÊN GIAO DIỆN CHÍNH) ===== */
                                        .app-layout {
                                            display: flex;
                                            min-height: 100vh;
                                        }

                                        .main-content {
                                            flex: 1;
                                            padding: 30px;
                                            background: var(--bg);
                                            overflow-x: auto;
                                        }

                                        .container {
                                            max-width: 1400px;
                                            margin: auto;
                                        }

                                        .card {
                                            background: white;
                                            padding: 30px;
                                            border-radius: 16px;
                                            box-shadow: var(--card-shadow);
                                        }

                                        .toolbar {
                                            display: flex;
                                            justify-content: space-between;
                                            align-items: center;
                                            margin-bottom: 30px;
                                            gap: 20px;
                                        }

                                        .search-box {
                                            position: relative;
                                            flex: 1;
                                            max-width: 450px;
                                        }

                                        .search-box input {
                                            width: 100%;
                                            padding: 12px 15px 12px 45px;
                                            border-radius: 10px;
                                            border: 1px solid #dee2e6;
                                            box-sizing: border-box;
                                        }

                                        .search-box i {
                                            position: absolute;
                                            left: 15px;
                                            top: 14px;
                                            color: #999;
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
                                        }

                                        td {
                                            padding: 18px 15px;
                                            border-bottom: 1px solid #f1f1f1;
                                        }

                                        .badge {
                                            padding: 6px 12px;
                                            border-radius: 6px;
                                            font-size: 0.7rem;
                                            font-weight: 700;
                                            text-transform: uppercase;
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
                                            padding: 6px 14px;
                                            border-radius: 20px;
                                            font-size: 0.8rem;
                                            font-weight: 600;
                                            text-decoration: none;
                                        }

                                        .status-active {
                                            background: #ecfdf5;
                                            color: #059669;
                                        }

                                        .status-inactive {
                                            background: #fef2f2;
                                            color: #dc2626;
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

                                        .btn-primary {
                                            background: var(--primary);
                                            color: white;
                                            padding: 10px 20px;
                                        }

                                        .btn-edit {
                                            background: #f0f7ff;
                                            color: #007bff;
                                            width: 36px;
                                            height: 36px;
                                            margin-right: 5px;
                                        }

                                        .btn-delete {
                                            background: #fff1f1;
                                            color: #dc3545;
                                            width: 36px;
                                            height: 36px;
                                        }

                                        /* ===== MODAL ===== */
                                        .modal {
                                            position: fixed;
                                            inset: 0;
                                            background: rgba(0, 0, 0, 0.5);
                                            backdrop-filter: blur(4px);
                                            display: flex;
                                            align-items: center;
                                            justify-content: center;
                                            z-index: 9999;
                                            opacity: 0;
                                            visibility: hidden;
                                            transition: all 0.3s ease;
                                        }

                                        .modal.show {
                                            opacity: 1;
                                            visibility: visible;
                                        }

                                        .modal-content {
                                            background: white;
                                            padding: 30px;
                                            border-radius: 20px;
                                            width: 580px;
                                            max-width: 95%;
                                            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.2);
                                            transform: translateY(-20px);
                                            transition: 0.3s;
                                        }

                                        .modal.show .modal-content {
                                            transform: translateY(0);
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
                                            padding: 11px 15px;
                                            border: 1px solid #ddd;
                                            border-radius: 10px;
                                            font-size: 0.95rem;
                                            outline: none;
                                            transition: 0.2s;
                                        }

                                        .form-group input:focus {
                                            border-color: var(--primary);
                                            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.1);
                                        }

                                        .user-meta {
                                            display: flex;
                                            flex-direction: column;
                                        }

                                        .user-name {
                                            font-weight: 600;
                                            color: var(--dark);
                                        }

                                        .user-un {
                                            font-size: 0.8rem;
                                            color: #7f8c8d;
                                        }
                                    </style>
                                </head>

                                <body>
                                    <div class="app-layout">
                                        <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />

                                        <div class="main-content">
                                            <div class="container">
                                                <% if (msg !=null) { %>
                                                    <div
                                                        style="background:#ecfdf5;border-left:4px solid var(--success);padding:15px;border-radius:8px;margin-bottom:20px; color:#065f46;">
                                                        <i class="fas fa-check-circle"></i>
                                                        <%= msg %>
                                                    </div>
                                                    <% } %>

                                                        <% if (error !=null) { %>
                                                            <div
                                                                style="background:#fef2f2;border-left:4px solid var(--danger);padding:15px;border-radius:8px;margin-bottom:20px; color:#991b1b;">
                                                                <i class="fas fa-exclamation-circle"></i>
                                                                <%= error %>
                                                            </div>
                                                            <% } %>

                                                                <div class="card">
                                                                    <div class="toolbar">
                                                                        <div class="search-box">
                                                                            <i class="fas fa-search"></i>
                                                                            <input type="text" id="userSearch"
                                                                                placeholder="Tìm tên, SĐT hoặc tên người dùng..."
                                                                                onkeyup="filterTable()">
                                                                        </div>
                                                                        <button class="btn btn-primary"
                                                                            onclick="openAddModal()">
                                                                            <i class="fas fa-user-plus"
                                                                                style="margin-right: 8px;"></i> Thêm
                                                                            thành viên
                                                                        </button>
                                                                    </div>

                                                                    <div class="table-responsive">
                                                                        <table id="userTable">
                                                                            <thead>
                                                                                <tr>
                                                                                    <th>Thông tin cơ bản</th>
                                                                                    <th>Liên hệ</th>
                                                                                    <th>Vai trò</th>
                                                                                    <th>Trạng thái</th>
                                                                                    <th style="text-align: right;">Hành
                                                                                        động</th>
                                                                                </tr>
                                                                            </thead>
                                                                            <tbody>
                                                                                <% if (users !=null && !users.isEmpty())
                                                                                    { for (User u : users) { String
                                                                                    roleCode=(u.getRole() !=null) ?
                                                                                    u.getRole().getCode() : "" ; String
                                                                                    roleClass="badge-staff" ;
                                                                                    if("ADMIN".equals(roleCode))
                                                                                    roleClass="badge-admin" ; else
                                                                                    if("OWNER".equals(roleCode))
                                                                                    roleClass="badge-resident" ; %>
                                                                                    <tr class="user-row"
                                                                                        data-filtered="true">
                                                                                        <td>
                                                                                            <div class="user-meta">
                                                                                                <span class="user-name">
                                                                                                    <%= u.getFullName()
                                                                                                        %>
                                                                                                </span>
                                                                                                <span class="user-un">@
                                                                                                    <%= u.getUsername()
                                                                                                        %>
                                                                                                </span>
                                                                                            </div>
                                                                                        </td>
                                                                                        <td>
                                                                                            <div
                                                                                                style="font-size: 0.85rem;">
                                                                                                <i class="fas fa-phone-alt"
                                                                                                    style="width:15px; color:#aaa"></i>
                                                                                                <%= u.getPhone() !=null
                                                                                                    ? u.getPhone()
                                                                                                    : "N/A" %>
                                                                                            </div>
                                                                                            <div
                                                                                                style="font-size: 0.85rem;">
                                                                                                <i class="fas fa-envelope"
                                                                                                    style="width:15px; color:#aaa"></i>
                                                                                                <%= u.getEmail() !=null
                                                                                                    ? u.getEmail()
                                                                                                    : "N/A" %>
                                                                                            </div>
                                                                                        </td>
                                                                                        <td>
                                                                                            <span
                                                                                                class="badge <%= roleClass %>">
                                                                                                <%= (u.getRole() !=null)
                                                                                                    ?
                                                                                                    u.getRole().getName()
                                                                                                    : "Chưa rõ" %>
                                                                                            </span>
                                                                                        </td>
                                                                                        <td>
                                                                                            <% String
                                                                                                statusClass=u.isActive()
                                                                                                ? "status-active"
                                                                                                : "status-inactive" ; %>
                                                                                                <a href="<%= ctx %>/admin/users?action=toggleStatus&id=<%= u.getId() %>"
                                                                                                    class="status-pill <%= statusClass %>">
                                                                                                    <span
                                                                                                        style="height: 6px; width: 6px; border-radius: 50%; background: currentColor; margin-right: 8px;"></span>
                                                                                                    <%= u.isActive()
                                                                                                        ? "Hoạt động"
                                                                                                        : "Đã khóa" %>
                                                                                                </a>
                                                                                        </td>
                                                                                        <td>
                                                                                            <div
                                                                                                style="display: flex; justify-content: flex-end;">
                                                                                                <button
                                                                                                    class="btn btn-edit btn-edit-trigger"
                                                                                                    data-id="<%= u.getId() %>"
                                                                                                    data-username="<%= u.getUsername() %>"
                                                                                                    data-fullname="<%= u.getFullName() %>"
                                                                                                    data-phone="<%= u.getPhone() != null ? u.getPhone() : "" %>"
                                                                                                    data-email="<%= u.getEmail() != null ? u.getEmail() : "" %>"
                                                                                                    data-roleid="<%= (u.getRole() != null) ? u.getRole().getId() : "" %>"
                                                                                                    data-active="<%= u.isActive() %>"
                                                                                                    title="Chỉnh sửa">
                                                                                                    <i
                                                                                                        class="fas fa-pen"></i>
                                                                                                </button>
                                                                                                <% if (currentUser==null
                                                                                                    || u.getId()
                                                                                                    !=currentUser.getId())
                                                                                                    { %>
                                                                                                    <button
                                                                                                        type="button"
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
                                                                                                Không tìm thấy người
                                                                                                dùng nào.</td>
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

                                        <div id="userModal" class="modal">
                                            <div class="modal-content">
                                                <div
                                                    style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 10px;">
                                                    <h2 id="modalTitle"
                                                        style="margin:0; color: var(--dark); font-size: 1.4rem;">Thêm
                                                        tài khoản</h2>
                                                    <button onclick="closeModal()"
                                                        style="background:none; border:none; font-size: 1.5rem; cursor:pointer; color:#999;">&times;</button>
                                                </div>

                                                <form method="post" action="<%= ctx %>/admin/users">
                                                    <input type="hidden" name="action" id="formAction" value="add">
                                                    <input type="hidden" name="id" id="userId">

                                                    <div class="form-grid">
                                                        <div class="form-group">
                                                            <label><i class="fas fa-user-circle"></i> Tên đăng nhập
                                                                *</label>
                                                            <input type="text" name="username" id="userName" required
                                                                placeholder="nva_01">
                                                        </div>
                                                        <div class="form-group" id="pwdGroup">
                                                            <label><i class="fas fa-lock"></i> Mật khẩu *</label>
                                                            <input type="password" name="password" id="userPwd"
                                                                placeholder="••••••••">
                                                        </div>
                                                        <div class="form-group full">
                                                            <label><i class="fas fa-address-card"></i> Họ và tên
                                                                *</label>
                                                            <input type="text" name="fullName" id="userFullName"
                                                                required placeholder="Nguyễn Văn A">
                                                        </div>
                                                        <div class="form-group">
                                                            <label><i class="fas fa-phone"></i> Số điện thoại</label>
                                                            <input type="text" name="phone" id="userPhone"
                                                                placeholder="09xxxxxxxx" pattern="[0-9]{10}"
                                                                maxlength="10"
                                                                title="Số điện thoại phải có đúng 10 chữ số">
                                                            <span id="phoneError"
                                                                style="color:#e74c3c; font-size:0.8rem; display:none;"><i
                                                                    class="fas fa-exclamation-circle"></i> Số điện thoại
                                                                phải có đúng 10 chữ số!</span>
                                                        </div>
                                                        <div class="form-group">
                                                            <label><i class="fas fa-envelope"></i> Email</label>
                                                            <input type="email" name="email" id="userEmail"
                                                                placeholder="email@vi-du.com">
                                                        </div>
                                                        <div class="form-group">
                                                            <label><i class="fas fa-shield-alt"></i> Quyền hạn *</label>
                                                            <select name="roleId" id="userRoleId" required>
                                                                <% if (roles !=null) { for (Role r : roles) { %>
                                                                    <option value="<%= r.getId() %>">
                                                                        <%= r.getName() %>
                                                                    </option>
                                                                    <% } } %>
                                                            </select>
                                                        </div>
                                                        <div class="form-group"
                                                            style="justify-content: center; padding-top: 25px;">
                                                            <label
                                                                style="display: flex; align-items: center; cursor: pointer; font-weight: 500;">
                                                                <input type="checkbox" name="active" id="userActive"
                                                                    value="true" checked
                                                                    style="width: 18px; height: 18px; margin-right: 10px;">
                                                                Trạng thái hoạt động
                                                            </label>
                                                        </div>
                                                    </div>

                                                    <div
                                                        style="margin-top:35px; display: flex; gap: 12px; justify-content: flex-end;">
                                                        <button type="button" class="btn"
                                                            style="padding: 10px 25px; background: #eee; color: #666;"
                                                            onclick="closeModal()">Hủy bỏ</button>
                                                        <button type="button" class="btn btn-primary"
                                                            style="padding: 10px 35px;" onclick="submitUserForm()">
                                                            <i class="fas fa-save" style="margin-right: 8px;"></i> Lưu
                                                            dữ liệu
                                                        </button>
                                                    </div>
                                                </form>
                                            </div>
                                        </div>

                                        <div id="deleteModal" class="modal">
                                            <div class="modal-content" style="width:400px;">
                                                <h3
                                                    style="margin-top:0;color:var(--dark); display:flex;align-items:center;">
                                                    <i class="fas fa-exclamation-triangle"
                                                        style="color:var(--danger);margin-right:12px;font-size:1.5rem;"></i>
                                                    Xác nhận xóa
                                                </h3>

                                                <p style="color:#555;line-height:1.5;margin:15px 0 25px 0;">
                                                    Bạn có chắc chắn muốn xóa tài khoản này?
                                                </p>

                                                <form method="post" action="<%= ctx %>/admin/users">
                                                    <input type="hidden" name="action" value="delete">
                                                    <input type="hidden" name="id" id="deleteUserId">

                                                    <div style="display:flex;justify-content:flex-end;gap:10px;">
                                                        <button type="button" class="btn"
                                                            style="background:#eee;padding:10px 20px;"
                                                            onclick="closeDeleteModal()">Hủy</button>

                                                        <button type="submit" class="btn"
                                                            style="background:var(--danger);color:white;padding:10px 25px;">
                                                            Xác nhận xóa
                                                        </button>
                                                    </div>
                                                </form>
                                            </div>
                                        </div>

                                        <script>
                                            const userModal = document.getElementById('userModal');
                                            const deleteModal = document.getElementById('deleteModal');
                                            const confirmDeleteBtn = document.getElementById('confirmDeleteBtn');

                                            function openAddModal() {
                                                document.getElementById('modalTitle').innerText = "Thêm tài khoản mới";
                                                document.getElementById('formAction').value = "add";
                                                document.getElementById('userId').value = "";
                                                document.getElementById('userName').value = "";
                                                document.getElementById('userName').disabled = false;
                                                document.getElementById('userFullName').value = "";
                                                document.getElementById('userPhone').value = "";
                                                document.getElementById('userEmail').value = "";
                                                document.getElementById('userPwd').required = true;
                                                document.getElementById('pwdGroup').style.display = "flex";
                                                userModal.classList.add('show');
                                            }

                                            function closeModal() {
                                                userModal.classList.remove('show');
                                                document.getElementById('phoneError').style.display = 'none';
                                            }

                                            function submitUserForm() {
                                                const action = document.getElementById('formAction').value;
                                                const pwdInput = document.getElementById('userPwd');

                                                // Khi thêm mới: bắt buộc phải nhập mật khẩu
                                                if (action === 'add') {
                                                    if (!pwdInput.value || pwdInput.value.trim() === '') {
                                                        pwdInput.style.borderColor = '#e74c3c';
                                                        pwdInput.style.boxShadow = '0 0 0 3px rgba(231,76,60,0.15)';
                                                        pwdInput.placeholder = '⚠ Mật khẩu là bắt buộc!';
                                                        pwdInput.focus();
                                                        return;
                                                    }
                                                    if (pwdInput.value.length < 6) {
                                                        pwdInput.style.borderColor = '#e74c3c';
                                                        pwdInput.style.boxShadow = '0 0 0 3px rgba(231,76,60,0.15)';
                                                        pwdInput.focus();
                                                        return;
                                                    }
                                                    pwdInput.style.borderColor = '';
                                                    pwdInput.style.boxShadow = '';
                                                }

                                                const phone = document.getElementById('userPhone').value.trim();
                                                const phoneErr = document.getElementById('phoneError');
                                                if (phone !== '' && !/^[0-9]{10}$/.test(phone)) {
                                                    phoneErr.style.display = 'block';
                                                    document.getElementById('userPhone').focus();
                                                    return;
                                                }
                                                phoneErr.style.display = 'none';
                                                document.getElementById('userPhone').closest('form').submit();
                                            }
                                            function closeDeleteModal() {
                                                deleteModal.classList.remove('show');
                                            }

                                            // Sửa lỗi: Lắng nghe sự kiện click cho các nút edit (kể cả khi tạo mới)
                                            document.addEventListener('click', function (e) {
                                                const btn = e.target.closest('.btn-edit-trigger');
                                                if (btn) {
                                                    const d = btn.dataset;
                                                    document.getElementById('modalTitle').innerText = "Cập nhật tài khoản";
                                                    document.getElementById('formAction').value = "edit";
                                                    document.getElementById('userId').value = d.id;
                                                    document.getElementById('userName').value = d.username;
                                                    document.getElementById('userName').disabled = true;
                                                    document.getElementById('userFullName').value = d.fullname;
                                                    document.getElementById('userPhone').value = d.phone;
                                                    document.getElementById('userEmail').value = d.email;
                                                    document.getElementById('userRoleId').value = d.roleid;
                                                    document.getElementById('userActive').checked = d.active === 'true';

                                                    document.getElementById('userPwd').required = false;
                                                    document.getElementById('pwdGroup').style.display = "none";
                                                    userModal.classList.add('show');
                                                }
                                            });

                                            function openDeleteModal(userId) {
                                                document.getElementById("deleteUserId").value = userId;
                                                deleteModal.classList.add('show');
                                            }

                                            window.onclick = function (e) {
                                                if (e.target === userModal)
                                                    closeModal();
                                                if (e.target === deleteModal)
                                                    closeDeleteModal();
                                            };
                                            function filterTable() {
                                                const input = document.getElementById("userSearch").value.trim().toLowerCase();
                                                const rows = document.querySelectorAll("#userTable tbody tr.user-row");

                                                rows.forEach(row => {
                                                    const text = row.textContent.toLowerCase();
                                                    row.setAttribute("data-filtered", text.includes(input) ? "true" : "false");
                                                });

                                                currentPg = 1;
                                                initPagination();
                                            }
                                        </script>

                                </body>

<<<<<<< HEAD
                                </html>
=======
                                </html>
=======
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
        <title>Quản lý người dùng | Apartment Pro</title>
        <link rel="stylesheet"
              href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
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
                background: var(--bg);
                color: #333;
            }

            .app-layout {
                display: flex;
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

            .toolbar {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 30px;
                gap: 20px;
            }

            .search-box {
                position: relative;
                flex: 1;
                max-width: 450px;
            }

            .search-box input {
                width: 100%;
                padding: 12px 15px 12px 45px;
                border-radius: 10px;
                border: 1px solid #dee2e6;
                box-sizing: border-box;
            }

            .search-box i {
                position: absolute;
                left: 15px;
                top: 14px;
                color: #999;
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
            }

            td {
                padding: 18px 15px;
                border-bottom: 1px solid #f1f1f1;
            }

            .badge {
                padding: 6px 12px;
                border-radius: 6px;
                font-size: 0.7rem;
                font-weight: 700;
                text-transform: uppercase;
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
                padding: 6px 14px;
                border-radius: 20px;
                font-size: 0.8rem;
                font-weight: 600;
                text-decoration: none;
            }

            .status-active {
                background: #ecfdf5;
                color: #059669;
            }

            .status-inactive {
                background: #fef2f2;
                color: #dc2626;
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

            .btn-primary {
                background: var(--primary);
                color: white;
                padding: 10px 20px;
            }

            .btn-edit {
                background: #f0f7ff;
                color: #007bff;
                width: 36px;
                height: 36px;
                margin-right: 5px;
            }

            .btn-delete {
                background: #fff1f1;
                color: #dc3545;
                width: 36px;
                height: 36px;
            }

            /* ===== MODAL ===== */
            .modal {
                position: fixed;
                inset: 0;
                background: rgba(0, 0, 0, 0.5);
                backdrop-filter: blur(4px);
                display: flex;
                align-items: center;
                justify-content: center;
                z-index: 9999;
                opacity: 0;
                visibility: hidden;
                transition: all 0.3s ease;
            }

            .modal.show {
                opacity: 1;
                visibility: visible;
            }

            .modal-content {
                background: white;
                padding: 30px;
                border-radius: 20px;
                width: 580px;
                max-width: 95%;
                box-shadow: 0 20px 50px rgba(0, 0, 0, 0.2);
                transform: translateY(-20px);
                transition: 0.3s;
            }

            .modal.show .modal-content {
                transform: translateY(0);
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
                padding: 11px 15px;
                border: 1px solid #ddd;
                border-radius: 10px;
                font-size: 0.95rem;
                outline: none;
                transition: 0.2s;
            }

            .form-group input:focus {
                border-color: var(--primary);
                box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.1);
            }

            .user-meta {
                display: flex;
                flex-direction: column;
            }

            .user-name {
                font-weight: 600;
                color: var(--dark);
            }

            .user-un {
                font-size: 0.8rem;
                color: #7f8c8d;
            }
        </style>
    </head>

    <body>
        <div class="app-layout">
            <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />

            <div class="main-content">
                <jsp:include page="/WEB-INF/jsp/common/header.jsp" />
                <div class="container">
                    <% if (msg !=null) { %>
                    <div
                        style="background:#ecfdf5;border-left:4px solid var(--success);padding:15px;border-radius:8px;margin-bottom:20px; color:#065f46;">
                        <i class="fas fa-check-circle"></i>
                        <%= msg %>
                    </div>
                    <% } %>

                    <% if (error !=null) { %>
                    <div
                        style="background:#fef2f2;border-left:4px solid var(--danger);padding:15px;border-radius:8px;margin-bottom:20px; color:#991b1b;">
                        <i class="fas fa-exclamation-circle"></i>
                        <%= error %>
                    </div>
                    <% } %>

                    <div class="card">
                        <div class="card-header">
                            <h2 class="page-title">
                                Quản lý người dùng
                            </h2>

                            <div class="header-actions">
                                <div class="search-box">
                                    <i class="fas fa-search"></i>
                                    <input type="text"
                                           id="userSearch"
                                           placeholder="Tìm tên, SĐT hoặc tên người dùng..."
                                           onkeyup="filterTable()">
                                </div>

                                <button class="btn btn-primary" onclick="openAddModal()">
                                    <i class="fas fa-user-plus" style="margin-right:8px;"></i>
                                    Thêm thành viên
                                </button>
                            </div>
                        </div>

                        <div class="table-responsive">
                            <table id="userTable">
                                <thead>
                                    <tr>
                                        <th>Thông tin cơ bản</th>
                                        <th>Liên hệ</th>
                                        <th>Vai trò</th>
                                        <th>Trạng thái</th>
                                        <th style="text-align: right;">Hành
                                            động</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% if (users !=null && !users.isEmpty())
                                        { for (User u : users) { String
                                        roleCode=(u.getRole() !=null) ?
                                        u.getRole().getCode() : "" ; String
                                        roleClass="badge-staff" ;
                                        if("ADMIN".equals(roleCode))
                                        roleClass="badge-admin" ; else
                                        if("OWNER".equals(roleCode))
                                        roleClass="badge-resident" ; %>
                                    <tr class="user-row"
                                        data-filtered="true">
                                        <td>
                                            <div class="user-meta">
                                                <span class="user-name">
                                                    <%= u.getFullName()
                                                    %>
                                                </span>
                                                <span class="user-un">@
                                                    <%= u.getUsername()
                                                    %>
                                                </span>
                                            </div>
                                        </td>
                                        <td>
                                            <div
                                                style="font-size: 0.85rem;">
                                                <i class="fas fa-phone-alt"
                                                   style="width:15px; color:#aaa"></i>
                                                <%= u.getPhone() !=null
                                                    ? u.getPhone()
                                                    : "N/A" %>
                                            </div>
                                            <div
                                                style="font-size: 0.85rem;">
                                                <i class="fas fa-envelope"
                                                   style="width:15px; color:#aaa"></i>
                                                <%= u.getEmail() !=null
                                                    ? u.getEmail()
                                                    : "N/A" %>
                                            </div>
                                        </td>
                                        <td>
                                            <span
                                                class="badge <%= roleClass %>">
                                                <%= (u.getRole() !=null)
                                                    ?
                                                    u.getRole().getName()
                                                    : "Chưa rõ" %>
                                            </span>
                                        </td>
                                        <td>
                                            <% String
                                                statusClass=u.isActive()
                                                ? "status-active"
                                                : "status-inactive" ; %>
                                            <a href="<%= ctx %>/admin/users?action=toggleStatus&id=<%= u.getId() %>"
                                               class="status-pill <%= statusClass %>">
                                                <span
                                                    style="height: 6px; width: 6px; border-radius: 50%; background: currentColor; margin-right: 8px;"></span>
                                                <%= u.isActive()
                                                    ? "Hoạt động"
                                                    : "Đã khóa" %>
                                            </a>
                                        </td>
                                        <td>
                                            <div
                                                style="display: flex; justify-content: flex-end;">
                                                <button
                                                    class="btn btn-edit btn-edit-trigger"
                                                    data-id="<%= u.getId() %>"
                                                    data-username="<%= u.getUsername() %>"
                                                    data-fullname="<%= u.getFullName() %>"
                                                    data-phone="<%= u.getPhone() != null ? u.getPhone() : "" %>"
                                                    data-email="<%= u.getEmail() != null ? u.getEmail() : "" %>"
                                                    data-roleid="<%= (u.getRole() != null) ? u.getRole().getId() : "" %>"
                                                    data-active="<%= u.isActive() %>"
                                                    title="Chỉnh sửa">
                                                    <i
                                                        class="fas fa-pen"></i>
                                                </button>
                                                <% if (currentUser==null
                                                    || u.getId()
                                                    !=currentUser.getId())
                                                    { %>
                                                <button
                                                    type="button"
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
                                            Không tìm thấy người
                                            dùng nào.</td>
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

            <div id="userModal" class="modal">
                <div class="modal-content">
                    <div
                        style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 10px;">
                        <h2 id="modalTitle"
                            style="margin:0; color: var(--dark); font-size: 1.4rem;">Thêm
                            tài khoản</h2>
                        <button onclick="closeModal()"
                                style="background:none; border:none; font-size: 1.5rem; cursor:pointer; color:#999;">&times;</button>
                    </div>

                    <form method="post" action="<%= ctx %>/admin/users">
                        <input type="hidden" name="action" id="formAction" value="add">
                        <input type="hidden" name="id" id="userId">

                        <div class="form-grid">
                            <div class="form-group">
                                <label><i class="fas fa-user-circle"></i> Tên đăng nhập
                                    *</label>
                                <input type="text" name="username" id="userName" required
                                       placeholder="nva_01">
                            </div>
                            <div class="form-group" id="pwdGroup">
                                <label><i class="fas fa-lock"></i> Mật khẩu *</label>
                                <input type="password" name="password" id="userPwd"
                                       placeholder="••••••••">
                            </div>
                            <div class="form-group full">
                                <label><i class="fas fa-address-card"></i> Họ và tên
                                    *</label>
                                <input type="text" name="fullName" id="userFullName"
                                       required placeholder="Nguyễn Văn A">
                            </div>
                            <div class="form-group">
                                <label><i class="fas fa-phone"></i> Số điện thoại</label>
                                <input type="text" name="phone" id="userPhone"
                                       placeholder="09xxxxxxxx" pattern="[0-9]{10}"
                                       maxlength="10"
                                       title="Số điện thoại phải có đúng 10 chữ số">
                                <span id="phoneError"
                                      style="color:#e74c3c; font-size:0.8rem; display:none;"><i
                                        class="fas fa-exclamation-circle"></i> Số điện thoại
                                    phải có đúng 10 chữ số!</span>
                            </div>
                            <div class="form-group">
                                <label><i class="fas fa-envelope"></i> Email</label>
                                <input type="email" name="email" id="userEmail"
                                       placeholder="email@vi-du.com">
                            </div>
                            <div class="form-group">
                                <label><i class="fas fa-shield-alt"></i> Quyền hạn *</label>
                                <select name="roleId" id="userRoleId" required>
                                    <% if (roles !=null) { for (Role r : roles) { %>
                                    <option value="<%= r.getId() %>">
                                        <%= r.getName() %>
                                    </option>
                                    <% } } %>
                                </select>
                            </div>
                            <div class="form-group"
                                 style="justify-content: center; padding-top: 25px;">
                                <label
                                    style="display: flex; align-items: center; cursor: pointer; font-weight: 500;">
                                    <input type="checkbox" name="active" id="userActive"
                                           value="true" checked
                                           style="width: 18px; height: 18px; margin-right: 10px;">
                                    Trạng thái hoạt động
                                </label>
                            </div>
                        </div>

                        <div
                            style="margin-top:35px; display: flex; gap: 12px; justify-content: flex-end;">
                            <button type="button" class="btn"
                                    style="padding: 10px 25px; background: #eee; color: #666;"
                                    onclick="closeModal()">Hủy bỏ</button>
                            <button type="button" class="btn btn-primary"
                                    style="padding: 10px 35px;" onclick="submitUserForm()">
                                <i class="fas fa-save" style="margin-right: 8px;"></i> Lưu
                                dữ liệu
                            </button>
                        </div>
                    </form>
                </div>
            </div>

            <div id="deleteModal" class="modal">
                <div class="modal-content" style="width:400px;">
                    <h3
                        style="margin-top:0;color:var(--dark); display:flex;align-items:center;">
                        <i class="fas fa-exclamation-triangle"
                           style="color:var(--danger);margin-right:12px;font-size:1.5rem;"></i>
                        Xác nhận xóa
                    </h3>

                    <p style="color:#555;line-height:1.5;margin:15px 0 25px 0;">
                        Bạn có chắc chắn muốn xóa tài khoản này?
                    </p>

                    <form method="post" action="<%= ctx %>/admin/users">
                        <input type="hidden" name="action" value="delete">
                        <input type="hidden" name="id" id="deleteUserId">

                        <div style="display:flex;justify-content:flex-end;gap:10px;">
                            <button type="button" class="btn"
                                    style="background:#eee;padding:10px 20px;"
                                    onclick="closeDeleteModal()">Hủy</button>

                            <button type="submit" class="btn"
                                    style="background:var(--danger);color:white;padding:10px 25px;">
                                Xác nhận xóa
                            </button>
                        </div>
                    </form>
                </div>
            </div>

            <script>
                const userModal = document.getElementById('userModal');
                const deleteModal = document.getElementById('deleteModal');
                const confirmDeleteBtn = document.getElementById('confirmDeleteBtn');

                function openAddModal() {
                    document.getElementById('modalTitle').innerText = "Thêm tài khoản mới";
                    document.getElementById('formAction').value = "add";
                    document.getElementById('userId').value = "";
                    document.getElementById('userName').value = "";
                    document.getElementById('userName').disabled = false;
                    document.getElementById('userFullName').value = "";
                    document.getElementById('userPhone').value = "";
                    document.getElementById('userEmail').value = "";
                    document.getElementById('userPwd').required = true;
                    document.getElementById('pwdGroup').style.display = "flex";
                    userModal.classList.add('show');
                }

                function closeModal() {
                    userModal.classList.remove('show');
                    document.getElementById('phoneError').style.display = 'none';
                }

                function submitUserForm() {
                    const action = document.getElementById('formAction').value;
                    const pwdInput = document.getElementById('userPwd');

                    // Khi thêm mới: bắt buộc phải nhập mật khẩu
                    if (action === 'add') {
                        if (!pwdInput.value || pwdInput.value.trim() === '') {
                            pwdInput.style.borderColor = '#e74c3c';
                            pwdInput.style.boxShadow = '0 0 0 3px rgba(231,76,60,0.15)';
                            pwdInput.placeholder = '⚠ Mật khẩu là bắt buộc!';
                            pwdInput.focus();
                            return;
                        }
                        if (pwdInput.value.length < 6) {
                            pwdInput.style.borderColor = '#e74c3c';
                            pwdInput.style.boxShadow = '0 0 0 3px rgba(231,76,60,0.15)';
                            pwdInput.focus();
                            return;
                        }
                        pwdInput.style.borderColor = '';
                        pwdInput.style.boxShadow = '';
                    }

                    const phone = document.getElementById('userPhone').value.trim();
                    const phoneErr = document.getElementById('phoneError');
                    if (phone !== '' && !/^[0-9]{10}$/.test(phone)) {
                        phoneErr.style.display = 'block';
                        document.getElementById('userPhone').focus();
                        return;
                    }
                    phoneErr.style.display = 'none';
                    document.getElementById('userPhone').closest('form').submit();
                }
                function closeDeleteModal() {
                    deleteModal.classList.remove('show');
                }

                // Sửa lỗi: Lắng nghe sự kiện click cho các nút edit (kể cả khi tạo mới)
                document.addEventListener('click', function (e) {
                    const btn = e.target.closest('.btn-edit-trigger');
                    if (btn) {
                        const d = btn.dataset;
                        document.getElementById('modalTitle').innerText = "Cập nhật tài khoản";
                        document.getElementById('formAction').value = "edit";
                        document.getElementById('userId').value = d.id;
                        document.getElementById('userName').value = d.username;
                        document.getElementById('userName').disabled = true;
                        document.getElementById('userFullName').value = d.fullname;
                        document.getElementById('userPhone').value = d.phone;
                        document.getElementById('userEmail').value = d.email;
                        document.getElementById('userRoleId').value = d.roleid;
                        document.getElementById('userActive').checked = d.active === 'true';

                        document.getElementById('userPwd').required = false;
                        document.getElementById('pwdGroup').style.display = "none";
                        userModal.classList.add('show');
                    }
                });

                function openDeleteModal(userId) {
                    document.getElementById("deleteUserId").value = userId;
                    deleteModal.classList.add('show');
                }

                window.onclick = function (e) {
                    if (e.target === userModal)
                        closeModal();
                    if (e.target === deleteModal)
                        closeDeleteModal();
                };
                function filterTable() {
                    const input = document.getElementById("userSearch").value.trim().toLowerCase();
                    const rows = document.querySelectorAll("#userTable tbody tr.user-row");

                    rows.forEach(row => {
                        const text = row.textContent.toLowerCase();
                        row.setAttribute("data-filtered", text.includes(input) ? "true" : "false");
                    });

                    currentPg = 1;
                    initPagination();
                }
            </script>

    </body>

</html>
>>>>>>> 9757fcf2646d430f82dbb360ca503eb92ca569c8
>>>>>>> 3e36dc487d9aab5a7baddf1ecb80dae6b4c6ec68
