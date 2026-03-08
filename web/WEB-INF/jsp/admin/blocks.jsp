<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.util.List" %>
        <%@ page import="com.chungcu.model.Block" %>
            <% String ctx=request.getContextPath(); String msg=request.getParameter("msg"); List<Block> blocks = (List
                <Block>) request.getAttribute("blocks");
                    String errorMsg = (String) request.getAttribute("error");
                    %>
                    <!DOCTYPE html>
                    <html lang="vi">

                    <head>
                        <meta charset="UTF-8">
                        <title>Quản lý Tòa nhà | Apartment Pro</title>
                        <link rel="stylesheet"
                            href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
                        <style>
                            :root {
                                --primary-color: #3498db;
                                --bg-color: #f4f7f6;
                                --success: #27ae60;
                                --danger: #e74c3c;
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
                            }

                            .btn {
                                padding: 7px 14px;
                                border: none;
                                border-radius: 5px;
                                cursor: pointer;
                                font-size: 12px;
                                display: inline-flex;
                                align-items: center;
                                gap: 6px;
                                transition: 0.3s;
                            }

                            .btn-add {
                                background: var(--primary-color);
                                color: white;
                            }

                            .btn-edit {
                                color: var(--primary-color);
                                background: none;
                                border: 1px solid #3498db33;
                            }

                            .btn-edit:hover {
                                background: #3498db1a;
                            }

                            .modal {
                                display: none;
                                position: fixed;
                                z-index: 1000;
                                left: 0;
                                top: 0;
                                width: 100%;
                                height: 100%;
                                background: rgba(0, 0, 0, 0.5);
                            }

                            .modal-content {
                                background: white;
                                margin: 10% auto;
                                padding: 25px;
                                width: 400px;
                                border-radius: 10px;
                                animation: slideDown 0.3s;
                            }

                            @keyframes slideDown {
                                from {
                                    transform: translateY(-50px);
                                    opacity: 0
                                }

                                to {
                                    transform: translateY(0);
                                    opacity: 1
                                }
                            }

                            .form-group {
                                margin-bottom: 15px;
                            }

                            .form-group label {
                                display: block;
                                margin-bottom: 5px;
                                font-weight: 600;
                                font-size: 13px;
                            }

                            .form-group input {
                                width: 100%;
                                padding: 10px;
                                border: 1px solid #ddd;
                                border-radius: 6px;
                                box-sizing: border-box;
                            }

                            .alert-error {
                                background: #f8d7da;
                                color: #721c24;
                                padding: 10px;
                                border-radius: 5px;
                                margin-bottom: 15px;
                                border-left: 5px solid var(--danger);
                            }

                            .alert-success {
                                background: #d4edda;
                                color: #155724;
                                padding: 10px;
                                border-radius: 5px;
                                margin-bottom: 15px;
                                border-left: 5px solid var(--success);
                            }
                        </style>
                    </head>

                    <body>

                        <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />

                        <div class="main-content">
                            <jsp:include page="/WEB-INF/jsp/common/header.jsp" />

                            <div class="container">

                                <% if (errorMsg !=null) { %>
                                    <div class="alert-error"><i class="fas fa-exclamation-circle"></i>
                                        <%= errorMsg %>
                                    </div>
                                    <% } %>
                                        <% if (msg !=null) { %>
                                            <div class="alert-success"><i class="fas fa-check-circle"></i> Thao tác
                                                thành công!</div>
                                            <% } %>

                                                <div class="card">
                                                    <div class="card-header">
                                                        <h2 style="margin:0;"><i class="fas fa-city"
                                                                style="color:var(--primary-color);"></i> Quản lý Tòa nhà
                                                        </h2>
                                                        <button onclick="openAddModal()" class="btn btn-add">
                                                            <i class="fas fa-plus-circle"></i> Thêm tòa nhà
                                                        </button>
                                                    </div>

                                                    <table>
                                                        <thead>
                                                            <tr>
                                                                <th>ID</th>
                                                                <th>Mã tòa</th>
                                                                <th>Tên tòa nhà</th>
                                                                <th style="text-align:right;">Thao tác</th>
                                                            </tr>
                                                        </thead>
                                                        <tbody>
                                                            <% if (blocks !=null) { for (Block b : blocks) { %>
                                                                <tr>
                                                                    <td>
                                                                        <%= b.getId() %>
                                                                    </td>
                                                                    <td><strong>
                                                                            <%= b.getCode() %>
                                                                        </strong></td>
                                                                    <td>
                                                                        <%= b.getName() %>
                                                                    </td>
                                                                    <td style="text-align:right;">
                                                                        <button class="btn btn-edit"
                                                                            onclick="openEditModal(<%= b.getId() %>, '<%= b.getCode() %>', '<%= b.getName().replace("'","&#39;") %>'
                                                                            )">
                                                                            <i class="fas fa-edit"></i> Sửa
                                                                        </button>
                                                                        <form action="<%= ctx %>/admin/blocks"
                                                                            method="post" style="display:inline;"
                                                                            onsubmit="return confirm('Xóa tòa nhà này? Các căn hộ bên trong sẽ bị ảnh hưởng.')">
                                                                            <input type="hidden" name="action"
                                                                                value="delete">
                                                                            <input type="hidden" name="id"
                                                                                value="<%= b.getId() %>">
                                                                            <button type="submit" class="btn"
                                                                                style="color:var(--danger);background:none;border:none;">
                                                                                <i class="fas fa-trash"></i>
                                                                            </button>
                                                                        </form>
                                                                    </td>
                                                                </tr>
                                                                <% } } %>
                                                        </tbody>
                                                    </table>
                                                </div>
                            </div>
                        </div>

                        <!-- Modal Thêm/Sửa tòa nhà -->
                        <div id="blockModal" class="modal">
                            <div class="modal-content">
                                <h3 id="modalTitle"
                                    style="margin-top:0;border-bottom:1px solid #eee;padding-bottom:10px;">Thêm tòa nhà
                                </h3>
                                <form action="<%= ctx %>/admin/blocks" method="post">
                                    <input type="hidden" name="action" id="formAction" value="add">
                                    <input type="hidden" name="id" id="blockId">

                                    <div class="form-group">
                                        <label>Mã tòa nhà * (VD: A, B, C)</label>
                                        <input type="text" name="code" id="blockCode" placeholder="Ví dụ: A" required
                                            maxlength="10">
                                    </div>

                                    <div class="form-group">
                                        <label>Tên tòa nhà *</label>
                                        <input type="text" name="name" id="blockName" placeholder="Ví dụ: Tòa A - Lotus"
                                            required maxlength="100">
                                    </div>

                                    <div
                                        style="text-align:right;display:flex;justify-content:flex-end;gap:10px;margin-top:20px;">
                                        <button type="button" onclick="closeModal()" class="btn"
                                            style="background:#eee;">Hủy</button>
                                        <button type="submit" class="btn btn-add">Lưu</button>
                                    </div>
                                </form>
                            </div>
                        </div>

                        <script>
                            function openAddModal() {
                                document.getElementById('modalTitle').innerText = "Thêm tòa nhà mới";
                                document.getElementById('formAction').value = "add";
                                document.getElementById('blockId').value = "";
                                document.getElementById('blockCode').value = "";
                                document.getElementById('blockName').value = "";
                                document.getElementById('blockModal').style.display = 'block';
                            }

                            function openEditModal(id, code, name) {
                                document.getElementById('modalTitle').innerText = "Chỉnh sửa tòa nhà";
                                document.getElementById('formAction').value = "edit";
                                document.getElementById('blockId').value = id;
                                document.getElementById('blockCode').value = code;
                                document.getElementById('blockName').value = name;
                                document.getElementById('blockModal').style.display = 'block';
                            }

                            function closeModal() {
                                document.getElementById('blockModal').style.display = 'none';
                            }

                            window.onclick = function (event) {
                                if (event.target === document.getElementById('blockModal')) closeModal();
                            };
                        </script>
                    </body>

                    </html>