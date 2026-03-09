<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="com.chungcu.model.Request" %>
<%@ page import="com.chungcu.model.User" %>
<%
    String ctx = request.getContextPath();
    String msg = request.getParameter("msg");
    List<Request> requests = (List<Request>) request.getAttribute("requests");
    List<User> staffList = (List<User>) request.getAttribute("staffList");
    SimpleDateFormat df = new SimpleDateFormat("dd/MM/yyyy HH:mm");
%>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>Quản lý Yêu cầu - Ban Quản Lý</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <style>
            :root {
                --primary-color: #16a085;
                --bg-color: #f4f7f6;
            }
            body {
                font-family: 'Segoe UI', sans-serif;
                margin: 0;
                display: flex;
                background: var(--bg-color);
                min-height: 100vh;
            }

            /* Layout chính */
            .main-content {
                flex-grow: 1;
                display: flex;
                flex-direction: column;
                min-width: 0;
                overflow-y: auto;
            }
            .container {
                padding: 25px;
            }

            /* Card & Table */
            .card {
                background: white;
                padding: 20px;
                border-radius: 10px;
                box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            }
            .card-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 20px;
                flex-wrap: wrap;
                gap: 10px;
            }

            .search-box {
                position: relative;
            }
            .search-box input {
                padding: 8px 35px 8px 15px;
                border-radius: 20px;
                border: 1px solid #ddd;
                width: 250px;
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
            .status-new {
                background: #e3f2fd;
                color: #1976d2;
            }
            .status-approved {
                background: #e8f5e9;
                color: #2e7d32;
            }

            .btn {
                padding: 6px 12px;
                border: none;
                border-radius: 4px;
                cursor: pointer;
                font-size: 12px;
            }
            .btn-ok {
                background: var(--primary-color);
                color: white;
            }
            .btn-no {
                background: #e74c3c;
                color: white;
            }
            select {
                padding: 5px;
                border-radius: 4px;
                border: 1px solid #ddd;
            }
        </style>
    </head>
    <body>

        <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />

        <div class="main-content">
            <jsp:include page="/WEB-INF/jsp/common/header.jsp" />

            <div class="container">
                <% if (msg != null) { %>
                <div style="background:#d4edda; color:#155724; padding:10px; margin-bottom:15px; border-radius:5px;">
                    <i class="fas fa-check"></i> <%= msg %>
                </div>
                <% } %>

                <div class="card">
                    <div class="card-header">
                        <h2 style="margin:0;">📩 Phê duyệt Yêu cầu</h2>
                        <div class="search-box">
                            <input type="text" id="userSearch" placeholder="Tìm theo căn hộ, tiêu đề, trạng thái..." onkeyup="filterTable()">
                            <i class="fas fa-search"></i>
                        </div>
                    </div>

                    <div style="overflow-x: auto;">
                        <table id="userTable">
                            <thead>
                                <tr>
                                    <th>Căn hộ</th>
                                    <th>Loại</th>
                                    <th>Tiêu đề</th>
                                    <th>Người gửi</th>
                                    <th>Trạng thái</th>
                                    <th>Nhân viên</th>
                                    <th>Ngày tạo</th>
                                    <th>Thao tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    if (requests != null) {
                                        for (Request r : requests) {
                                            String st = r.getStatus();
                                %>
                                <tr class="user-row">
                                    <td><strong><%= r.getApartment().getDisplayName() %></strong></td>
                                    <td><%= r.getRequestType().getName() %></td>
                                    <td><%= r.getTitle() %></td>
                                    <td><%= r.getCreatedBy().getFullName() %></td>
                                    <td>
                                        <span class="badge <%= "Mới tạo".equals(st) ? "status-new" : "status-approved" %>">
                                            <%= st %>
                                        </span>
                                    </td>
                                    <td><%= r.getAssignedStaff() != null ? r.getAssignedStaff().getFullName() : "-" %></td>
                                    <td><%= df.format(r.getCreatedAt()) %></td>
                                    <td>
                                        <% if ("Mới tạo".equals(st)) { %>
                                        <form action="<%= ctx %>/management/requests" method="post" style="display:inline;">
                                            <input type="hidden" name="action" value="approve">
                                            <input type="hidden" name="id" value="<%= r.getId() %>">
                                            <button type="submit" class="btn btn-ok">Duyệt</button>
                                        </form>
                                        <% } else if ("Đã phê duyệt".equals(st) && r.getAssignedStaff() == null) { %>
                                        <form action="<%= ctx %>/management/requests" method="post" style="display:inline;">
                                            <input type="hidden" name="action" value="assign">
                                            <input type="hidden" name="id" value="<%= r.getId() %>">
                                            <select name="staffId" required>
                                                <option value="">Gán NV...</option>
                                                <% for (User s : staffList) { %>
                                                <option value="<%= s.getId() %>"><%= s.getFullName() %></option>
                                                <% } %>
                                            </select>
                                            <button type="submit" class="btn btn-ok">Gán</button>
                                        </form>
                                        <% } %>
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

        <script>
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
            window.addEventListener('DOMContentLoaded', () => {
                if (typeof initPagination === 'function') {
                    initPagination();
                }
            });
        </script>
    </body>
</html>