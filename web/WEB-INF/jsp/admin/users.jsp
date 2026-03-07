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
                                <html>

                                <head>
                                    <meta charset="UTF-8">
                                    <title>Quản lý người dùng</title>
                                    <style>
                                        body {
                                            font-family: 'Segoe UI', Tahoma, sans-serif;
                                            margin: 0;
                                            background: #ecf0f1;
                                        }

                                        .nav {
                                            background: #34495e;
                                            padding: 10px 20px;
                                        }

                                        .nav a {
                                            color: white;
                                            text-decoration: none;
                                            margin-right: 20px;
                                        }

                                        .container {
                                            max-width: 1100px;
                                            margin: 30px auto;
                                            padding: 0 20px;
                                        }

                                        .card {
                                            background: white;
                                            padding: 24px;
                                            border-radius: 8px;
                                            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
                                            margin-bottom: 20px;
                                        }

                                        table {
                                            width: 100%;
                                            border-collapse: collapse;
                                        }

                                        th,
                                        td {
                                            padding: 10px 12px;
                                            text-align: left;
                                            border-bottom: 1px solid #ddd;
                                        }

                                        th {
                                            background: #34495e;
                                            color: white;
                                        }

                                        .msg {
                                            padding: 10px;
                                            border-radius: 6px;
                                            margin-bottom: 16px;
                                        }

                                        .msg.ok {
                                            background: #d5f5e3;
                                            color: #1e8449;
                                        }

                                        .error {
                                            background: #fadbd8;
                                            color: #c0392b;
                                            padding: 10px;
                                            border-radius: 6px;
                                            margin-bottom: 16px;
                                        }

                                        .btn {
                                            padding: 8px 14px;
                                            border: none;
                                            border-radius: 6px;
                                            cursor: pointer;
                                            text-decoration: none;
                                            display: inline-block;
                                            font-size: 0.9rem;
                                        }

                                        .btn-primary {
                                            background: #2980b9;
                                            color: white;
                                        }

                                        .btn-danger {
                                            background: #c0392b;
                                            color: white;
                                        }

                                        .btn-small {
                                            padding: 4px 10px;
                                            font-size: 0.85rem;
                                        }

                                        .modal {
                                            display: none;
                                            position: fixed;
                                            top: 0;
                                            left: 0;
                                            right: 0;
                                            bottom: 0;
                                            background: rgba(0, 0, 0, 0.5);
                                            z-index: 100;
                                            align-items: center;
                                            justify-content: center;
                                        }

                                        .modal.show {
                                            display: flex;
                                        }

                                        .modal-content {
                                            background: white;
                                            padding: 24px;
                                            border-radius: 8px;
                                            max-width: 420px;
                                            width: 90%;
                                        }

                                        .form-group {
                                            margin-bottom: 12px;
                                        }

                                        .form-group label {
                                            display: block;
                                            margin-bottom: 4px;
                                            font-weight: 500;
                                        }

                                        .form-group input,
                                        .form-group select {
                                            width: 100%;
                                            padding: 8px 10px;
                                            border: 1px solid #bdc3c7;
                                            border-radius: 6px;
                                            box-sizing: border-box;
                                        }

                                        .hint {
                                            font-size: 0.78rem;
                                            color: #7f8c8d;
                                            margin-top: 3px;
                                        }
                                    </style>
                                </head>

                                <body>
                                    <jsp:include page="../common/header.jsp" />
                                    <div class="nav">
                                        <a href="<%= ctx %>/admin/home">Trang chủ</a>
                                        <a href="<%= ctx %>/admin/users"><strong>Người dùng</strong></a>
                                        <a href="<%= ctx %>/admin/apartments">Căn hộ</a>
                                        <a href="<%= ctx %>/admin/blocks">Tòa nhà</a>
                                    </div>
                                    <div class="container">
                                        <% if (msg !=null && !msg.isEmpty()) { %>
                                            <div class="msg ok">
                                                <% if ("added".equals(msg)) { %>Đã thêm người dùng.
                                                    <% } else if ("updated".equals(msg)) { %>Đã cập nhật.
                                                        <% } else if ("deleted".equals(msg)) { %>Đã xóa.
                                                            <% } else { %>
                                                                <%= msg %>
                                                                    <% } %>
                                            </div>
                                            <% } %>
                                                <% if (error !=null && !error.isEmpty()) { %>
                                                    <div class="error">
                                                        <%= error %>
                                                    </div>
                                                    <% } %>

                                                        <div class="card">
                                                            <h2>Danh sách người dùng</h2>
                                                            <button type="button" class="btn btn-primary"
                                                                onclick="openAddModal()">Thêm người dùng</button>
                                                            <table style="margin-top:16px;">
                                                                <thead>
                                                                    <tr>
                                                                        <th>STT</th>
                                                                        <th>Tên đăng nhập</th>
                                                                        <th>Họ tên</th>
                                                                        <th>Vai trò</th>
                                                                        <th>Trạng thái</th>
                                                                        <th>Thao tác</th>
                                                                    </tr>
                                                                </thead>
                                                                <tbody>
                                                                    <% if (users !=null) { int stt=1; for (User u :
                                                                        users) { %>
                                                                        <tr>
                                                                            <td>
                                                                                <%= stt++ %>
                                                                            </td>
                                                                            <td>
                                                                                <%= u.getUsername() %>
                                                                            </td>
                                                                            <td>
                                                                                <%= u.getFullName() %>
                                                                            </td>
                                                                            <td>
                                                                                <%= u.getRole() !=null ?
                                                                                    u.getRole().getName() : "" %>
                                                                            </td>
                                                                            <td>
                                                                                <%= u.isActive() ? "Hoạt động"
                                                                                    : "Không hoạt động" %>
                                                                            </td>
                                                                            <td>
                                                                                <button type="button"
                                                                                    class="btn btn-primary btn-small btn-edit"
                                                                                    data-id="<%= u.getId() %>"
                                                                                    data-username="<%= u.getUsername() %>"
                                                                                    data-fullname="<%= u.getFullName() %>"
                                                                                    data-phone="<%= u.getPhone() != null ? u.getPhone() : "" %>"
                                                                                    data-email="<%= u.getEmail() != null ? u.getEmail() : "" %>"
                                                                                    data-roleid="<%= u.getRole() != null ? u.getRole().getId() : 0 %>"
                                                                                    data-active="<%= u.isActive() %>">Sửa</button>
                                                                                <% if (currentUser==null || u.getId()
                                                                                    !=currentUser.getId()) { %>
                                                                                    <form method="post"
                                                                                        action="<%= ctx %>/admin/users"
                                                                                        style="display:inline;">
                                                                                        <input type="hidden"
                                                                                            name="action"
                                                                                            value="delete">
                                                                                        <input type="hidden" name="id"
                                                                                            value="<%= u.getId() %>">
                                                                                        <button type="submit"
                                                                                            class="btn btn-danger btn-small"
                                                                                            onclick="return confirm('Xóa người dùng này?');">Xóa</button>
                                                                                    </form>
                                                                                    <% } %>
                                                                            </td>
                                                                        </tr>
                                                                        <% } } %>
                                                                </tbody>
                                                            </table>
                                                        </div>
                                    </div>

                                    <!-- Modal Thêm người dùng -->
                                    <div id="addModal" class="modal">
                                        <div class="modal-content">
                                            <h3>Thêm người dùng</h3>
                                            <form method="post" action="<%= ctx %>/admin/users"
                                                onsubmit="return validateAddForm(this)">
                                                <input type="hidden" name="action" value="add">
                                                <div class="form-group">
                                                    <label>Tên đăng nhập *</label>
                                                    <input type="text" name="username" id="addUsername" required
                                                        minlength="4" placeholder="Ít nhất 4 ký tự">
                                                    <div class="hint">Tối thiểu 4 ký tự</div>
                                                </div>
                                                <div class="form-group">
                                                    <label>Mật khẩu *</label>
                                                    <input type="password" name="password" id="addPassword" required
                                                        minlength="6" placeholder="Ít nhất 6 ký tự">
                                                    <div class="hint">Tối thiểu 6 ký tự</div>
                                                </div>
                                                <div class="form-group">
                                                    <label>Họ tên *</label>
                                                    <input type="text" name="fullName" required>
                                                </div>
                                                <div class="form-group">
                                                    <label>Điện thoại *</label>
                                                    <input type="text" name="phone" id="addPhone" required
                                                        placeholder="VD: 0900000001">
                                                </div>
                                                <div class="form-group">
                                                    <label>Email</label>
                                                    <input type="email" name="email">
                                                </div>
                                                <div class="form-group">
                                                    <label>Vai trò *</label>
                                                    <select name="roleId" required>
                                                        <% if (roles !=null) { for (Role r : roles) { %>
                                                            <option value="<%= r.getId() %>">
                                                                <%= r.getName() %>
                                                            </option>
                                                            <% } } %>
                                                    </select>
                                                </div>
                                                <div style="margin-top:16px;">
                                                    <button type="submit" class="btn btn-primary">Thêm</button>
                                                    <button type="button" class="btn"
                                                        onclick="closeAddModal()">Hủy</button>
                                                </div>
                                            </form>
                                        </div>
                                    </div>

                                    <!-- Modal Sửa người dùng -->
                                    <div id="editModal" class="modal">
                                        <div class="modal-content">
                                            <h3>Sửa người dùng</h3>
                                            <form method="post" action="<%= ctx %>/admin/users">
                                                <input type="hidden" name="action" value="edit">
                                                <input type="hidden" name="id" id="editId">
                                                <div class="form-group">
                                                    <label>Tên đăng nhập</label>
                                                    <input type="text" id="editUsername" disabled>
                                                </div>
                                                <div class="form-group">
                                                    <label>Họ tên *</label>
                                                    <input type="text" name="fullName" id="editFullName" required>
                                                </div>
                                                <div class="form-group">
                                                    <label>Điện thoại</label>
                                                    <input type="text" name="phone" id="editPhone">
                                                </div>
                                                <div class="form-group">
                                                    <label>Email</label>
                                                    <input type="email" name="email" id="editEmail">
                                                </div>
                                                <div class="form-group">
                                                    <label>Vai trò *</label>
                                                    <select name="roleId" id="editRoleId" required>
                                                        <% if (roles !=null) { for (Role r : roles) { %>
                                                            <option value="<%= r.getId() %>">
                                                                <%= r.getName() %>
                                                            </option>
                                                            <% } } %>
                                                    </select>
                                                </div>
                                                <div
                                                    style="margin-bottom:12px; display:flex; align-items:center; gap:8px;">
                                                    <input type="checkbox" name="active" id="editActive" value="1">
                                                    <label for="editActive" style="font-weight:500; margin:0;">Hoạt
                                                        động</label>
                                                </div>
                                                <div style="margin-top:16px;">
                                                    <button type="submit" class="btn btn-primary">Cập nhật</button>
                                                    <button type="button" class="btn"
                                                        onclick="closeEditModal()">Hủy</button>
                                                </div>
                                            </form>
                                        </div>
                                    </div>

                                    <script>
                                        function openAddModal() { document.getElementById('addModal').classList.add('show'); }
                                        function closeAddModal() { document.getElementById('addModal').classList.remove('show'); }

                                        function validateAddForm(form) {
                                            var username = document.getElementById('addUsername').value.trim();
                                            var password = document.getElementById('addPassword').value;
                                            var phone = document.getElementById('addPhone').value.trim();
                                            if (username.length < 4) {
                                                alert('Tên đăng nhập phải có ít nhất 4 ký tự.');
                                                return false;
                                            }
                                            if (password.length < 6) {
                                                alert('Mật khẩu phải có ít nhất 6 ký tự.');
                                                return false;
                                            }
                                            if (phone.length === 0) {
                                                alert('Số điện thoại là bắt buộc.');
                                                return false;
                                            }
                                            return true;
                                        }

                                        function openEditModal(btn) {
                                            var d = btn.dataset;
                                            document.getElementById('editId').value = d.id;
                                            document.getElementById('editUsername').value = d.username || '';
                                            document.getElementById('editFullName').value = d.fullname || '';
                                            document.getElementById('editPhone').value = d.phone || '';
                                            document.getElementById('editEmail').value = d.email || '';
                                            document.getElementById('editRoleId').value = d.roleid || '';
                                            document.getElementById('editActive').checked = d.active === 'true';
                                            document.getElementById('editModal').classList.add('show');
                                        }
                                        function closeEditModal() { document.getElementById('editModal').classList.remove('show'); }
                                        document.querySelectorAll('.btn-edit').forEach(function (btn) {
                                            btn.addEventListener('click', function () { openEditModal(this); });
                                        });
                                    </script>
                                </body>

                                </html>