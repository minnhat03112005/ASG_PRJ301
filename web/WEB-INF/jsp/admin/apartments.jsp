<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.util.List" %>
        <%@ page import="com.chungcu.model.Apartment" %>
            <%@ page import="com.chungcu.model.Block" %>
                <%@ page import="com.chungcu.model.User" %>
                    <% String ctx=request.getContextPath(); String msg=request.getParameter("msg"); List<Apartment>
                        apartments = (List<Apartment>) request.getAttribute("apartments");
                            List<Block> blocks = (List<Block>) request.getAttribute("blocks");
                                    List<User> owners = (List<User>) request.getAttribute("owners");
                                            List<User> tenants = (List<User>) request.getAttribute("tenants");
                                                    String errorMsg = (String) request.getAttribute("error");
                                                    %>
                                                    <!DOCTYPE html>
                                                    <html lang="vi">

                                                    <head>
                                                        <meta charset="UTF-8">
                                                        <title>Quản lý Căn hộ | Apartment Pro</title>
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
                                                                gap: 10px;
                                                            }

                                                            .search-box {
                                                                position: relative;
                                                            }

                                                            .search-box input {
                                                                padding: 8px 35px 8px 15px;
                                                                border-radius: 20px;
                                                                border: 1px solid #ddd;
                                                                width: 280px;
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
                                                            }

                                                            .badge {
                                                                padding: 4px 8px;
                                                                border-radius: 4px;
                                                                font-size: 11px;
                                                                font-weight: bold;
                                                            }

                                                            .status-occupied {
                                                                background: #e8f5e9;
                                                                color: #2e7d32;
                                                            }

                                                            .status-empty {
                                                                background: #fff3cd;
                                                                color: #856404;
                                                            }

                                                            .status-maintenance {
                                                                background: #f8d7da;
                                                                color: #721c24;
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
                                                                text-decoration: none;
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
                                                                margin: 5% auto;
                                                                padding: 25px;
                                                                width: 480px;
                                                                border-radius: 10px;
                                                                animation: slideDown 0.3s;
                                                                max-height: 85vh;
                                                                overflow-y: auto;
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

                                                            .form-group input,
                                                            .form-group select {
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
                                                                    <div class="alert-error"><i
                                                                            class="fas fa-exclamation-circle"></i>
                                                                        <%= errorMsg %>
                                                                    </div>
                                                                    <% } %>
                                                                        <% if (msg !=null) { %>
                                                                            <div class="alert-success"><i
                                                                                    class="fas fa-check-circle"></i>
                                                                                Thao tác thành công!</div>
                                                                            <% } %>

                                                                                <div class="card">
                                                                                    <div class="card-header">
                                                                                        <h2 style="margin:0;"><i
                                                                                                class="fas fa-building"
                                                                                                style="color:var(--primary-color);"></i>
                                                                                            Quản lý Căn hộ</h2>
                                                                                        <div
                                                                                            style="display:flex;gap:10px;">
                                                                                            <div class="search-box">
                                                                                                <input type="text"
                                                                                                    id="aptSearch"
                                                                                                    placeholder="Tìm số phòng, chủ hộ..."
                                                                                                    onkeyup="filterTable()">
                                                                                                <i
                                                                                                    class="fas fa-search"></i>
                                                                                            </div>
                                                                                            <button
                                                                                                onclick="openAddModal()"
                                                                                                class="btn btn-add">
                                                                                                <i
                                                                                                    class="fas fa-plus-circle"></i>
                                                                                                Thêm căn hộ
                                                                                            </button>
                                                                                        </div>
                                                                                    </div>

                                                                                    <div style="overflow-x:auto;">
                                                                                        <table id="aptTable">
                                                                                            <thead>
                                                                                                <tr>
                                                                                                    <th>Phòng</th>
                                                                                                    <th>Tầng</th>
                                                                                                    <th>Diện tích</th>
                                                                                                    <th>Chủ sở hữu</th>
                                                                                                    <th>Đại diện thuê
                                                                                                    </th>
                                                                                                    <th>Trạng thái</th>
                                                                                                    <th
                                                                                                        style="text-align:right;">
                                                                                                        Thao tác</th>
                                                                                                </tr>
                                                                                            </thead>
                                                                                            <tbody>
                                                                                                <% if (apartments
                                                                                                    !=null) { for
                                                                                                    (Apartment a :
                                                                                                    apartments) { String
                                                                                                    statusClass,
                                                                                                    statusLabel; if
                                                                                                    (a.isRented()) {
                                                                                                    statusClass="status-maintenance"
                                                                                                    ;
                                                                                                    statusLabel="Đang cho thuê"
                                                                                                    ; } else if
                                                                                                    (a.getOwner()
                                                                                                    !=null) {
                                                                                                    statusClass="status-occupied"
                                                                                                    ;
                                                                                                    statusLabel="Có chủ"
                                                                                                    ; } else {
                                                                                                    statusClass="status-empty"
                                                                                                    ;
                                                                                                    statusLabel="Trống"
                                                                                                    ; } %>
                                                                                                    <tr class="apt-row">
                                                                                                        <td><strong>
                                                                                                                <%= a.getDisplayName()
                                                                                                                    %>
                                                                                                            </strong>
                                                                                                        </td>
                                                                                                        <td>Tầng <%=
                                                                                                                a.getFloor()
                                                                                                                %>
                                                                                                        </td>
                                                                                                        <td>
                                                                                                            <%= a.getArea()
                                                                                                                %> m²
                                                                                                        </td>
                                                                                                        <td>
                                                                                                            <%= a.getOwner()
                                                                                                                !=null ?
                                                                                                                a.getOwner().getFullName()
                                                                                                                : "<span style='color:#999'>Chưa có</span>"
                                                                                                                %>
                                                                                                        </td>
                                                                                                        <td>
                                                                                                            <%= a.getTenantRep()
                                                                                                                !=null ?
                                                                                                                a.getTenantRep().getFullName()
                                                                                                                : "<span style='color:#999'>-</span>"
                                                                                                                %>
                                                                                                        </td>
                                                                                                        <td><span
                                                                                                                class="badge <%= statusClass %>">
                                                                                                                <%= statusLabel
                                                                                                                    %>
                                                                                                            </span></td>
                                                                                                        <td
                                                                                                            style="text-align:right;">
                                                                                                            <button
                                                                                                                class="btn btn-edit"
                                                                                                                onclick="openEditModal(
                                        <%= a.getId() %>,
                                        '<%= a.getBlock() != null ? a.getBlock().getId() : "" %>',
                                        <%= a.getFloor() %>,
                                        '<%= a.getNumber() %>',
                                        '<%= a.getArea() %>',
                                        '<%= a.getOwner() != null ? a.getOwner().getId() : "" %>',
                                        '<%= a.getTenantRep() != null ? a.getTenantRep().getId() : "" %>',
                                        <%= a.isRented() ? 1 : 0 %>
                                    )">
                                                                                                                <i
                                                                                                                    class="fas fa-edit"></i>
                                                                                                                Sửa
                                                                                                            </button>
                                                                                                            <form
                                                                                                                action="<%= ctx %>/admin/apartments"
                                                                                                                method="post"
                                                                                                                style="display:inline;"
                                                                                                                onsubmit="return confirm('Xóa căn hộ này?')">
                                                                                                                <input
                                                                                                                    type="hidden"
                                                                                                                    name="action"
                                                                                                                    value="delete">
                                                                                                                <input
                                                                                                                    type="hidden"
                                                                                                                    name="id"
                                                                                                                    value="<%= a.getId() %>">
                                                                                                                <button
                                                                                                                    type="submit"
                                                                                                                    class="btn"
                                                                                                                    style="color:var(--danger);background:none;border:none;">
                                                                                                                    <i
                                                                                                                        class="fas fa-trash"></i>
                                                                                                                </button>
                                                                                                            </form>
                                                                                                        </td>
                                                                                                    </tr>
                                                                                                    <% } } %>
                                                                                            </tbody>
                                                                                        </table>
                                                                                    </div>

                                                                                    <jsp:include
                                                                                        page="/WEB-INF/jsp/common/pagination.jsp" />
                                                                                </div>
                                                            </div>
                                                        </div>

                                                        <!-- Modal Thêm/Sửa căn hộ -->
                                                        <div id="aptModal" class="modal">
                                                            <div class="modal-content">
                                                                <h3 id="modalTitle"
                                                                    style="margin-top:0;border-bottom:1px solid #eee;padding-bottom:10px;">
                                                                    Thêm căn hộ mới</h3>
                                                                <form action="<%= ctx %>/admin/apartments"
                                                                    method="post">
                                                                    <input type="hidden" name="action" id="formAction"
                                                                        value="add">
                                                                    <input type="hidden" name="id" id="aptId">

                                                                    <div class="form-group">
                                                                        <label>Tòa nhà *</label>
                                                                        <select name="blockId" id="blockId" required>
                                                                            <option value="">-- Chọn tòa --</option>
                                                                            <% if (blocks !=null) { for (Block blk :
                                                                                blocks) { %>
                                                                                <option value="<%= blk.getId() %>">
                                                                                    <%= blk.getCode() %> - <%=
                                                                                            blk.getName() %>
                                                                                </option>
                                                                                <% } } %>
                                                                        </select>
                                                                    </div>

                                                                    <div class="form-group">
                                                                        <label>Số phòng *</label>
                                                                        <input type="text" name="number" id="aptNumber"
                                                                            placeholder="Ví dụ: 101" required>
                                                                    </div>

                                                                    <div
                                                                        style="display:grid;grid-template-columns:1fr 1fr;gap:15px;">
                                                                        <div class="form-group">
                                                                            <label>Tầng *</label>
                                                                            <input type="number" name="floor" id="floor"
                                                                                required>
                                                                        </div>
                                                                        <div class="form-group">
                                                                            <label>Diện tích (m²) *</label>
                                                                            <input type="number" step="0.1" name="area"
                                                                                id="area" required>
                                                                        </div>
                                                                    </div>

                                                                    <div class="form-group">
                                                                        <label>Chủ sở hữu (OWNER)</label>
                                                                        <select name="ownerId" id="ownerId">
                                                                            <option value="">-- Chưa có chủ --</option>
                                                                            <% if (owners !=null) { for (User u :
                                                                                owners) { %>
                                                                                <option value="<%= u.getId() %>">
                                                                                    <%= u.getFullName() %> (<%=
                                                                                            u.getUsername() %>)
                                                                                </option>
                                                                                <% } } %>
                                                                        </select>
                                                                    </div>

                                                                    <div class="form-group">
                                                                        <label>Người đại diện thuê (TENANT_REP)</label>
                                                                        <select name="tenantRepId" id="tenantRepId">
                                                                            <option value="">-- Không có --</option>
                                                                            <% if (tenants !=null) { for (User u :
                                                                                tenants) { %>
                                                                                <option value="<%= u.getId() %>">
                                                                                    <%= u.getFullName() %> (<%=
                                                                                            u.getUsername() %>)
                                                                                </option>
                                                                                <% } } %>
                                                                        </select>
                                                                    </div>

                                                                    <div class="form-group">
                                                                        <label>Đang cho thuê?</label>
                                                                        <select name="isRented" id="isRented">
                                                                            <option value="0">Không</option>
                                                                            <option value="1">Có</option>
                                                                        </select>
                                                                    </div>

                                                                    <div
                                                                        style="text-align:right;display:flex;justify-content:flex-end;gap:10px;margin-top:20px;">
                                                                        <button type="button" onclick="closeModal()"
                                                                            class="btn"
                                                                            style="background:#eee;">Hủy</button>
                                                                        <button type="submit" class="btn btn-add">Lưu
                                                                            thông tin</button>
                                                                    </div>
                                                                </form>
                                                            </div>
                                                        </div>

                                                        <script>
                                                            function filterTable() {
                                                                const input = document.getElementById("aptSearch").value.trim().toLowerCase();
                                                                document.querySelectorAll("#aptTable tbody tr.apt-row").forEach(row => {
                                                                    row.setAttribute("data-filtered", row.textContent.toLowerCase().includes(input) ? "true" : "false");
                                                                });
                                                                if (typeof initPagination === 'function') { currentPg = 1; initPagination(); }
                                                            }

                                                            window.addEventListener('DOMContentLoaded', () => {
                                                                if (typeof initPagination === 'function') initPagination();
                                                            });

                                                            function openAddModal() {
                                                                document.getElementById('modalTitle').innerText = "Thêm căn hộ mới";
                                                                document.getElementById('formAction').value = "add";
                                                                document.getElementById('aptId').value = "";
                                                                document.getElementById('blockId').value = "";
                                                                document.getElementById('aptNumber').value = "";
                                                                document.getElementById('floor').value = "";
                                                                document.getElementById('area').value = "";
                                                                document.getElementById('ownerId').value = "";
                                                                document.getElementById('tenantRepId').value = "";
                                                                document.getElementById('isRented').value = "0";
                                                                document.getElementById('aptModal').style.display = 'block';
                                                            }

                                                            function openEditModal(id, blockId, floor, number, area, ownerId, tenantRepId, isRented) {
                                                                document.getElementById('modalTitle').innerText = "Chỉnh sửa căn hộ";
                                                                document.getElementById('formAction').value = "edit";
                                                                document.getElementById('aptId').value = id;
                                                                document.getElementById('blockId').value = blockId;
                                                                document.getElementById('floor').value = floor;
                                                                document.getElementById('aptNumber').value = number;
                                                                document.getElementById('area').value = area;
                                                                document.getElementById('ownerId').value = ownerId;
                                                                document.getElementById('tenantRepId').value = tenantRepId;
                                                                document.getElementById('isRented').value = isRented;
                                                                document.getElementById('aptModal').style.display = 'block';
                                                            }

                                                            function closeModal() {
                                                                document.getElementById('aptModal').style.display = 'none';
                                                            }

                                                            window.onclick = function (event) {
                                                                if (event.target === document.getElementById('aptModal')) closeModal();
                                                            };
                                                        </script>
                                                    </body>

                                                    </html>