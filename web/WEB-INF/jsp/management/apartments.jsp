<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<<<<<<< HEAD
=======
<<<<<<< HEAD
>>>>>>> 3e36dc487d9aab5a7baddf1ecb80dae6b4c6ec68
    <%@ page import="java.util.List" %>
        <%@ page import="com.chungcu.model.Apartment" %>
            <%@ page import="com.chungcu.model.User" %>
                <% String ctx=request.getContextPath(); List<Apartment> apartments = (List<Apartment>)
                        request.getAttribute("apartments");
                        List<User> owners = (List<User>) request.getAttribute("owners");
                                List<User> tenants = (List<User>) request.getAttribute("tenants");
                                        String msg = (String) request.getAttribute("msg");
                                        String err = (String) request.getAttribute("error");
                                        %>
                                        <!DOCTYPE html>
                                        <html lang="vi">

                                        <head>
                                            <meta charset="UTF-8">
                                            <meta name="viewport" content="width=device-width, initial-scale=1.0">
                                            <title>Quản lý Căn hộ | Apartment Pro</title>
                                            <link rel="stylesheet"
                                                href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
                                            <style>
                                                :root {
                                                    --primary: #16a085;
                                                    --dark: #2c3e50;
                                                    --success: #27ae60;
                                                    --danger: #e74c3c;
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
                                                    flex: 1;
                                                    padding: 30px;
                                                    overflow-x: auto;
                                                }

                                                .container {
                                                    max-width: 1400px;
                                                    margin: auto;
                                                }

                                                /* CARD & TOOLBAR */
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
                                                }

                                                .search-box i {
                                                    position: absolute;
                                                    left: 15px;
                                                    top: 14px;
                                                    color: #999;
                                                }

                                                /* TABLE STYLING */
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

                                                /* BADGES */
                                                .badge {
                                                    padding: 6px 12px;
                                                    border-radius: 6px;
                                                    font-size: 0.7rem;
                                                    font-weight: 700;
                                                    text-transform: uppercase;
                                                }

                                                .badge-owner {
                                                    background: #e8f5e9;
                                                    color: #2e7d32;
                                                }

                                                .badge-tenant {
                                                    background: #fff3e0;
                                                    color: #e65100;
                                                }

                                                /* BUTTONS */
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

                                                /* MODAL */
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
                                                    width: 550px;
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
                                                }

                                                .form-group input,
                                                .form-group select {
                                                    padding: 11px 15px;
                                                    border: 1px solid #ddd;
                                                    border-radius: 10px;
                                                    outline: none;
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
                                                                style="background:#ecfdf5; border-left:4px solid var(--success); padding:15px; border-radius:8px; margin-bottom:20px; color:#065f46;">
                                                                <i class="fas fa-check-circle"></i>
                                                                <%= msg %>
                                                            </div>
                                                            <% } %>
                                                                <% if (err !=null) { %>
                                                                    <div
                                                                        style="background:#fef2f2; border-left:4px solid var(--danger); padding:15px; border-radius:8px; margin-bottom:20px; color:#991b1b;">
                                                                        <i class="fas fa-exclamation-circle"></i>
                                                                        <%= err %>
                                                                    </div>
                                                                    <% } %>

                                                                        <div class="card">
                                                                            <div class="toolbar">
                                                                                <div class="search-box">
                                                                                    <i class="fas fa-search"></i>
                                                                                    <input type="text" id="aptSearch"
                                                                                        placeholder="Tìm số phòng, tên chủ hộ..."
                                                                                        onkeyup="filterTable()">
                                                                                </div>
                                                                                <button class="btn btn-primary"
                                                                                    onclick="openAddModal()">
                                                                                    <i class="fas fa-plus-circle"
                                                                                        style="margin-right: 8px;"></i>
                                                                                    Thêm căn hộ
                                                                                </button>
                                                                            </div>

                                                                            <table>
                                                                                <thead>
                                                                                    <tr>
                                                                                        <th>Căn hộ</th>
                                                                                        <th>Diện tích</th>
                                                                                        <th>Chủ hộ</th>
                                                                                        <th>Đại diện thuê</th>
                                                                                        <th style="text-align: right;">
                                                                                            Hành động</th>
                                                                                    </tr>
                                                                                </thead>
                                                                                <tbody>
                                                                                    <% if (apartments !=null) { for
                                                                                        (Apartment a : apartments) { %>
                                                                                        <tr class="apt-row">
                                                                                            <td><strong>Phòng <%=
                                                                                                        a.getNumber() %>
                                                                                                        </strong></td>
                                                                                            <td>
                                                                                                <%= a.getArea() %> m²
                                                                                            </td>
                                                                                            <td><span
                                                                                                    class="badge badge-owner">
                                                                                                    <%= a.getOwner()
                                                                                                        !=null ?
                                                                                                        a.getOwner().getFullName()
                                                                                                        : "Chưa có" %>
                                                                                                </span></td>
                                                                                            <td><span
                                                                                                    class="badge badge-tenant">
                                                                                                    <%= a.getTenantRep()
                                                                                                        !=null ?
                                                                                                        a.getTenantRep().getFullName()
                                                                                                        : "-" %>
                                                                                                </span></td>
                                                                                            <td
                                                                                                style="text-align: right;">
                                                                                                <% int
                                                                                                    aptOwnerId=(a.getOwner()
                                                                                                    !=null) ?
                                                                                                    a.getOwner().getId()
                                                                                                    : 0; %>
                                                                                                    <% int
                                                                                                        aptTenantId=(a.getTenantRep()
                                                                                                        !=null) ?
                                                                                                        a.getTenantRep().getId()
                                                                                                        : 0; %>
                                                                                                        <button
                                                                                                            class="btn btn-edit"
                                                                                                            onclick="openEditModal(<%= a.getId() %>, '<%= a.getNumber() %>', '<%= a.getArea() %>', <%= aptOwnerId %>, <%= aptTenantId %>)">
                                                                                                            <i
                                                                                                                class="fas fa-pen"></i>
                                                                                                        </button>
                                                                                                        <button
                                                                                                            class="btn btn-delete"
                                                                                                            onclick="openDeleteModal(<%= a.getId() %>)">
                                                                                                            <i
                                                                                                                class="fas fa-trash-alt"></i>
                                                                                                        </button>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <% } } %>
                                                                                </tbody>
                                                                            </table>
                                                                            <jsp:include
                                                                                page="/WEB-INF/jsp/common/pagination.jsp" />
                                                                        </div>
                                                    </div>
                                                </div>
                                            </div>

                                            <!-- Add/Edit Modal -->
                                            <div id="aptModal" class="modal">
                                                <div class="modal-content">
                                                    <div
                                                        style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px;">
                                                        <h2 id="modalTitle" style="margin:0; font-size: 1.4rem;">Thêm
                                                            căn hộ</h2>
                                                        <button onclick="closeModal()"
                                                            style="background:none; border:none; font-size: 1.5rem; cursor:pointer; color:#999;">&times;</button>
                                                    </div>
                                                    <form method="post" action="<%= ctx %>/management/apartments">
                                                        <input type="hidden" name="action" id="formAction" value="add">
                                                        <input type="hidden" name="id" id="aptId">
                                                        <div class="form-grid">
                                                            <div class="form-group">
                                                                <label>Số phòng *</label>
                                                                <input type="text" name="roomNumber" id="aptRoom"
                                                                    required placeholder="101">
                                                            </div>
                                                            <div class="form-group">
                                                                <label>Diện tích (m²) *</label>
                                                                <input type="number" step="0.1" name="area" id="aptArea"
                                                                    required>
                                                            </div>
                                                            <div class="form-group full">
                                                                <label>Chủ hộ</label>
                                                                <select name="ownerId" id="aptOwner">
                                                                    <option value="0">-- Chọn chủ hộ --</option>
                                                                    <% if (owners !=null) { for (User u : owners) { %>
                                                                        <option value="<%= u.getId() %>">
                                                                            <%= u.getFullName() %>
                                                                        </option>
                                                                        <% } } %>
                                                                </select>
                                                            </div>
                                                            <div class="form-group full">
                                                                <label>Đại diện thuê (nếu có)</label>
                                                                <select name="tenantId" id="aptTenant">
                                                                    <option value="0">-- Trống --</option>
                                                                    <% if (tenants !=null) { for (User u : tenants) { %>
                                                                        <option value="<%= u.getId() %>">
                                                                            <%= u.getFullName() %>
                                                                        </option>
                                                                        <% } } %>
                                                                </select>
                                                            </div>
                                                        </div>
                                                        <div
                                                            style="margin-top:30px; display: flex; gap: 12px; justify-content: flex-end;">
                                                            <button type="button" class="btn"
                                                                style="background: #eee; padding: 10px 25px;"
                                                                onclick="closeModal()">Hủy</button>
                                                            <button type="submit" class="btn btn-primary"
                                                                style="padding: 10px 30px;">Lưu căn hộ</button>
                                                        </div>
                                                    </form>
                                                </div>
                                            </div>

                                            <!-- Delete Modal -->
                                            <div id="deleteModal" class="modal">
                                                <div class="modal-content" style="width:400px;">
                                                    <h3 style="color:var(--dark); display:flex; align-items:center;">
                                                        <i class="fas fa-exclamation-triangle"
                                                            style="color:var(--danger); margin-right:12px;"></i> Xác
                                                        nhận xóa
                                                    </h3>
                                                    <p style="color:#555; margin: 15px 0 25px 0;">Bạn có chắc muốn xóa
                                                        căn hộ này khỏi hệ thống?</p>
                                                    <form method="post" action="<%= ctx %>/management/apartments">
                                                        <input type="hidden" name="action" value="delete">
                                                        <input type="hidden" name="id" id="deleteId">
                                                        <div style="display:flex; justify-content:flex-end; gap:10px;">
                                                            <button type="button" class="btn"
                                                                style="background:#eee; padding:10px 20px;"
                                                                onclick="closeDeleteModal()">Hủy</button>
                                                            <button type="submit" class="btn"
                                                                style="background:var(--danger); color:white; padding:10px 25px;">Xóa
                                                                ngay</button>
                                                        </div>
                                                    </form>
                                                </div>
                                            </div>

                                            <script>
                                                const aptModal = document.getElementById('aptModal');
                                                const deleteModal = document.getElementById('deleteModal');

                                                function openAddModal() {
                                                    document.getElementById('modalTitle').innerText = "Thêm căn hộ mới";
                                                    document.getElementById('formAction').value = "add";
                                                    document.getElementById('aptId').value = "";
                                                    document.getElementById('aptRoom').value = "";
                                                    document.getElementById('aptArea').value = "";
                                                    document.getElementById('aptOwner').value = "0";
                                                    document.getElementById('aptTenant').value = "0";
                                                    aptModal.classList.add('show');
                                                }

                                                function openEditModal(id, room, area, ownerId, tenantId) {
                                                    document.getElementById('modalTitle').innerText = "Cập nhật căn hộ";
                                                    document.getElementById('formAction').value = "edit";
                                                    document.getElementById('aptId').value = id;
                                                    document.getElementById('aptRoom').value = room;
                                                    document.getElementById('aptArea').value = area;
                                                    document.getElementById('aptOwner').value = ownerId;
                                                    document.getElementById('aptTenant').value = tenantId;
                                                    aptModal.classList.add('show');
                                                }

                                                function openDeleteModal(id) {
                                                    document.getElementById('deleteId').value = id;
                                                    deleteModal.classList.add('show');
                                                }

                                                function closeModal() { aptModal.classList.remove('show'); }
                                                function closeDeleteModal() { deleteModal.classList.remove('show'); }

                                                window.onclick = function (e) {
                                                    if (e.target === aptModal) closeModal();
                                                    if (e.target === deleteModal) closeDeleteModal();
                                                }

                                                function filterTable() {
                                                    const input = document.getElementById("aptSearch").value.toLowerCase();
                                                    const rows = document.querySelectorAll(".apt-row");
                                                    rows.forEach(row => {
                                                        row.style.display = row.textContent.toLowerCase().includes(input) ? "" : "none";
                                                    });
                                                }
                                            </script>
                                        </body>

<<<<<<< HEAD
                                        </html>
=======
                                        </html>
=======
<%@ page import="java.util.List" %>
<%@ page import="com.chungcu.model.Apartment" %>
<%@ page import="com.chungcu.model.User" %>
<%
    String ctx = request.getContextPath();
    String msg = request.getParameter("msg");
    List<Apartment> apartments = (List<Apartment>) request.getAttribute("apartments");
    List<User> owners = (List<User>) request.getAttribute("owners");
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
        }

        .search-box input {
            width: 280px;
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

        .btn-delete {
            background: #fff1f1;
            color: #dc3545;
            width: 36px;
            height: 36px;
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
            margin: 5% auto;
            padding: 30px;
            width: 580px;
            max-width: 95%;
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

            <div class="card">
                <div class="card-header">
                    <h2 class="page-title">
                        Quản lý Chung cư
                    </h2>

                    <div class="header-actions">
                        <div class="search-box">
                            <i class="fas fa-search"></i>
                            <input type="text" id="userSearch" placeholder="Tìm số phòng, chủ hộ, tầng..." onkeyup="filterTable()">
                        </div>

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
                                <th>Số phòng</th>
                                <th>Tầng</th>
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
                                        <td><strong><%= a.getNumber() %></strong></td>
                                        <td>Tầng <%= a.getFloor() %></td>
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
                                                <button type="button" class="btn btn-edit" title="Chỉnh sửa" onclick="editApartment('<%= a.getId() %>')">
                                                    <i class="fas fa-pen"></i>&nbsp;
                                                </button>

                                                <form action="<%= ctx %>/admin/apartments" method="post" style="display:inline;" onsubmit="return confirm('Xóa căn hộ này?')">
                                                    <input type="hidden" name="action" value="delete">
                                                    <input type="hidden" name="id" value="<%= a.getId() %>">
                                                    <button type="submit" class="btn btn-delete" title="Xóa căn hộ">
                                                        <i class="fas fa-trash-alt"></i>
                                                    </button>
                                                </form>
                                            </div>
                                        </td>
                                    </tr>
                                <% } %>
                            <% } else { %>
                                <tr>
                                    <td colspan="6" class="empty-text">Không có căn hộ nào.</td>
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

            <form action="<%= ctx %>/admin/apartments" method="post">
                <input type="hidden" name="action" id="formAction" value="add">
                <input type="hidden" name="id" id="aptId">

                <div class="form-group full">
                    <label><i class="fas fa-door-open"></i> Số phòng *</label>
                    <input type="text" name="number" id="roomNumber" placeholder="Ví dụ: P.102" required>
                </div>

                <div class="form-grid">
                    <div class="form-group">
                        <label><i class="fas fa-layer-group"></i> Tầng *</label>
                        <input type="number" name="floor" id="floor" required>
                    </div>

                    <div class="form-group">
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

        window.onclick = function (event) {
            if (event.target === document.getElementById('aptModal')) {
                closeModal();
            }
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
>>>>>>> 9757fcf2646d430f82dbb360ca503eb92ca569c8
>>>>>>> 3e36dc487d9aab5a7baddf1ecb80dae6b4c6ec68
