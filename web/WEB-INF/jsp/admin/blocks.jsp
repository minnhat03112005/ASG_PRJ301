<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.util.List" %>
        <%@ page import="com.chungcu.model.Block" %>
            <% String ctx=request.getContextPath(); String msg=request.getParameter("msg"); String error=(String)
                request.getAttribute("error"); List<Block> blocks = (List<Block>) request.getAttribute("blocks");
                    %>
                    <!DOCTYPE html>
                    <html>

                    <head>
                        <meta charset="UTF-8">
                        <title>Quản lý Tòa nhà</title>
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
                                font-size: 0.95rem;
                            }

                            .nav a:hover {
                                text-decoration: underline;
                            }

                            .container {
                                max-width: 900px;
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

                            h2 {
                                color: #2c3e50;
                                margin-top: 0;
                            }

                            table {
                                width: 100%;
                                border-collapse: collapse;
                                margin-top: 16px;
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

                            tr:hover {
                                background: #f8f9fa;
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
                                max-width: 400px;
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

                            .form-group input {
                                width: 100%;
                                padding: 8px 10px;
                                border: 1px solid #bdc3c7;
                                border-radius: 6px;
                                box-sizing: border-box;
                            }

                            .modal-actions {
                                margin-top: 16px;
                                display: flex;
                                gap: 8px;
                            }
                        </style>
                    </head>

                    <body>
                        <jsp:include page="../common/header.jsp" />
                        <div class="nav">
                            <a href="<%= ctx %>/admin/home">Trang chủ</a>
                            <a href="<%= ctx %>/admin/users">Người dùng</a>
                            <a href="<%= ctx %>/admin/apartments">Căn hộ</a>
                            <a href="<%= ctx %>/admin/blocks"><strong>Tòa nhà</strong></a>
                        </div>
                        <div class="container">
                            <% if (msg !=null && !msg.isEmpty()) { %>
                                <div class="msg ok">
                                    <% if ("added".equals(msg)) { %>Đã thêm tòa nhà.
                                        <% } else if ("updated".equals(msg)) { %>Đã cập nhật tòa nhà.
                                            <% } else if ("deleted".equals(msg)) { %>Đã xóa tòa nhà.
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
                                                <h2>Danh sách Tòa nhà</h2>
                                                <button type="button" class="btn btn-primary" onclick="openAddModal()">+
                                                    Thêm tòa nhà</button>
                                                <table>
                                                    <thead>
                                                        <tr>
                                                            <th>STT</th>
                                                            <th>Mã</th>
                                                            <th>Tên</th>
                                                            <th>Thao tác</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <% if (blocks !=null) { int stt=1; for (Block b : blocks) { %>
                                                            <tr>
                                                                <td>
                                                                    <%= stt++ %>
                                                                </td>
                                                                <td>
                                                                    <%= b.getCode() %>
                                                                </td>
                                                                <td>
                                                                    <%= b.getName() %>
                                                                </td>
                                                                <td>
                                                                    <button type="button"
                                                                        class="btn btn-primary btn-small btn-edit"
                                                                        data-id="<%= b.getId() %>"
                                                                        data-code="<%= b.getCode() %>"
                                                                        data-name="<%= b.getName() %>">Sửa</button>
                                                                    <form method="post" action="<%= ctx %>/admin/blocks"
                                                                        style="display:inline;">
                                                                        <input type="hidden" name="action"
                                                                            value="delete">
                                                                        <input type="hidden" name="id"
                                                                            value="<%= b.getId() %>">
                                                                        <button type="submit"
                                                                            class="btn btn-danger btn-small"
                                                                            onclick="return confirm('Xóa tòa nhà này? Lưu ý: không thể xóa nếu còn căn hộ.');">Xóa</button>
                                                                    </form>
                                                                </td>
                                                            </tr>
                                                            <% } } %>
                                                    </tbody>
                                                </table>
                                            </div>
                        </div>

                        <!-- Modal Thêm -->
                        <div id="addModal" class="modal">
                            <div class="modal-content">
                                <h3>Thêm Tòa nhà</h3>
                                <form method="post" action="<%= ctx %>/admin/blocks">
                                    <input type="hidden" name="action" value="add">
                                    <div class="form-group">
                                        <label>Mã tòa nhà *</label>
                                        <input type="text" name="code" placeholder="Ví dụ: A, B, C" maxlength="10"
                                            required>
                                    </div>
                                    <div class="form-group">
                                        <label>Tên tòa nhà *</label>
                                        <input type="text" name="name" placeholder="Ví dụ: Tòa A" maxlength="100"
                                            required>
                                    </div>
                                    <div class="modal-actions">
                                        <button type="submit" class="btn btn-primary">Thêm</button>
                                        <button type="button" class="btn" onclick="closeAddModal()">Hủy</button>
                                    </div>
                                </form>
                            </div>
                        </div>

                        <!-- Modal Sửa -->
                        <div id="editModal" class="modal">
                            <div class="modal-content">
                                <h3>Sửa Tòa nhà</h3>
                                <form method="post" action="<%= ctx %>/admin/blocks">
                                    <input type="hidden" name="action" value="edit">
                                    <input type="hidden" name="id" id="editId">
                                    <div class="form-group">
                                        <label>Mã tòa nhà *</label>
                                        <input type="text" name="code" id="editCode" maxlength="10" required>
                                    </div>
                                    <div class="form-group">
                                        <label>Tên tòa nhà *</label>
                                        <input type="text" name="name" id="editName" maxlength="100" required>
                                    </div>
                                    <div class="modal-actions">
                                        <button type="submit" class="btn btn-primary">Cập nhật</button>
                                        <button type="button" class="btn" onclick="closeEditModal()">Hủy</button>
                                    </div>
                                </form>
                            </div>
                        </div>

                        <script>
                            function openAddModal() { document.getElementById('addModal').classList.add('show'); }
                            function closeAddModal() { document.getElementById('addModal').classList.remove('show'); }
                            function closeEditModal() { document.getElementById('editModal').classList.remove('show'); }
                            document.querySelectorAll('.btn-edit').forEach(function (btn) {
                                btn.addEventListener('click', function () {
                                    var d = btn.dataset;
                                    document.getElementById('editId').value = d.id;
                                    document.getElementById('editCode').value = d.code;
                                    document.getElementById('editName').value = d.name;
                                    document.getElementById('editModal').classList.add('show');
                                });
                            });
                            // Đóng modal khi click ra ngoài
                            ['addModal', 'editModal'].forEach(function (id) {
                                document.getElementById(id).addEventListener('click', function (e) {
                                    if (e.target === this) this.classList.remove('show');
                                });
                            });
                        </script>
                    </body>

                    </html>