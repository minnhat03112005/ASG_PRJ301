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
    <title>Quản lý yêu cầu | Apartment Pro</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root {
            --primary-color: #16a085;
            --bg-color: #f4f7f6;
            --success: #27ae60;
            --info: #3498db;
            --warning: #f39c12;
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
        .search-box input { padding: 8px 35px 8px 15px; border-radius: 20px; border: 1px solid #ddd; width: 300px; }
        .search-box i { position: absolute; right: 12px; top: 10px; color: #999; }

        table { width: 100%; border-collapse: collapse; }
        th { background: #f8f9fa; padding: 12px; text-align: left; border-bottom: 2px solid #eee; color: #666; font-size: 13px; }
        td { padding: 12px; border-bottom: 1px solid #eee; font-size: 14px; vertical-align: middle; }

        /* Trạng thái yêu cầu */
        .badge { padding: 4px 10px; border-radius: 4px; font-size: 11px; font-weight: bold; }
        .status-new { background: #e3f2fd; color: #1976d2; }       /* Mới gửi */
        .status-approved { background: #e8f5e9; color: #2e7d32; }  /* Đã duyệt */
        .status-processing { background: #fff3e0; color: #e65100; }/* Đang xử lý */
        .status-done { background: #f1f8e9; color: #33691e; }      /* Hoàn thành */

        .btn { padding: 6px 12px; border: none; border-radius: 4px; cursor: pointer; font-size: 12px; transition: 0.2s; }
        .btn-ok { background: var(--primary-color); color: white; }
        .btn-ok:hover { background: #1abc9c; }
        
        select.staff-select { 
            padding: 5px; 
            border-radius: 4px; 
            border: 1px solid #ddd; 
            font-size: 12px;
            outline: none;
        }

        .req-title { font-weight: 600; color: #2c3e50; display: block; }
        .req-desc { font-size: 12px; color: #7f8c8d; }
    </style>
</head>
<body>

    <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />

    <div class="main-content">
        <jsp:include page="/WEB-INF/jsp/common/header.jsp" />

        <div class="container">
            <% if (msg != null) { %>
                <div style="background:#d4edda; color:#155724; padding:12px; margin-bottom:15px; border-radius:8px; border-left: 5px solid var(--success);">
                    <i class="fas fa-check-circle"></i> <%= msg %>
                </div>
            <% } %>

            <div class="card">
                <div class="card-header">
                    <h2 style="margin:0;"><i class="fas fa-tasks" style="color: var(--primary-color);"></i> Quản lý Yêu cầu</h2>
                    <div class="search-box">
                        <input type="text" id="userSearch" placeholder="Tìm phòng, tiêu đề, trạng thái..." onkeyup="filterTable()">
                        <i class="fas fa-search"></i>
                    </div>
                </div>

                <div style="overflow-x: auto;">
                    <table id="userTable">
                        <thead>
                            <tr>
                                <th>Căn hộ</th>
                                <th>Nội dung yêu cầu</th>
                                <th>Người gửi / Ngày tạo</th>
                                <th>Trạng thái</th>
                                <th>Nhân viên phụ trách</th>
                                <th style="text-align: right;">Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (requests != null) { for (Request r : requests) { 
                                String st = r.getStatus();
                            %>
                            <tr class="user-row">
                                <td><strong>Phòng <%= r.getApartment().getRoomNumber() %></strong></td>
                                <td>
                                    <span class="req-title"><%= r.getTitle() %></span>
                                    <span class="req-desc"><%= r.getRequestType().getName() %></span>
                                </td>
                                <td>
                                    <div style="font-size: 13px;"><%= r.getCreatedBy().getFullName() %></div>
                                    <div style="font-size: 11px; color: #999;"><%= df.format(r.getCreatedAt()) %></div>
                                </td>
                                <td>
                                    <%
                                        String badgeClass = "status-new";
                                        if ("Đã phê duyệt".equals(st)) badgeClass = "status-approved";
                                        if ("Đang xử lý".equals(st)) badgeClass = "status-processing";
                                        if ("Hoàn thành".equals(st)) badgeClass = "status-done";
                                    %>
                                    <span class="badge <%= badgeClass %>"><%= st %></span>
                                </td>
                                <td>
                                    <%= r.getAssignedStaff() != null ? 
                                        "<i class='fas fa-user-wrench'></i> " + r.getAssignedStaff().getFullName() : 
                                        "<span style='color:#ccc; font-style:italic;'>Chưa có người xử lý</span>" %>
                                </td>
                                <td style="text-align: right;">
                                    <% if ("Mới tạo".equals(st)) { %>
                                        <form action="<%= ctx %>/management/requests" method="post" style="display:inline;">
                                            <input type="hidden" name="action" value="approve">
                                            <input type="hidden" name="id" value="<%= r.getId() %>">
                                            <button type="submit" class="btn btn-ok" title="Duyệt yêu cầu">
                                                <i class="fas fa-check"></i> Duyệt
                                            </button>
                                        </form>
                                    <% } else if ("Đã phê duyệt".equals(st) && r.getAssignedStaff() == null) { %>
                                        <form action="<%= ctx %>/management/requests" method="post" style="display:inline; gap: 5px; display: flex; justify-content: flex-end;">
                                            <input type="hidden" name="action" value="assign">
                                            <input type="hidden" name="id" value="<%= r.getId() %>">
                                            <select name="staffId" class="staff-select" required>
                                                <option value="">Gán nhân viên...</option>
                                                <% if (staffList != null) { for (User s : staffList) { %>
                                                    <option value="<%= s.getId() %>"><%= s.getFullName() %></option>
                                                <% }} %>
                                            </select>
                                            <button type="submit" class="btn btn-ok">Gán</button>
                                        </form>
                                    <% } %>
                                    <button class="btn" style="color: #999; background: none;"><i class="fas fa-eye"></i></button>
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

            if (typeof currentPg !== 'undefined') currentPg = 1;
            if (typeof initPagination === 'function') initPagination();
        }

        window.addEventListener('DOMContentLoaded', () => {
            if (typeof initPagination === 'function') initPagination();
        });
    </script>
</body>
</html>