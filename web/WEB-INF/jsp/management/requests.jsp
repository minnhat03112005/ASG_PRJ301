<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List,java.text.SimpleDateFormat" %>
<%@ page import="com.chungcu.model.Request,com.chungcu.model.User" %>
<%
    final String ST_NEW = "Mới tạo";
    final String ST_APP = "Đã duyệt yêu cầu";
    final String ST_SENT = "Đã gửi";

    String ctx = request.getContextPath();
    String rawMsg = request.getParameter("msg");
    String msg = null;
    if ("assigned".equals(rawMsg)) msg = "Đã duyệt và đã chọn";
    else if ("approved".equals(rawMsg)) msg = "Phê duyệt thành công";
    else if ("rejected".equals(rawMsg)) msg = "Đã từ chối yêu cầu";
    else if (rawMsg != null) msg = rawMsg;
    String q = request.getParameter("q");
    List<Request> reqs = (List<Request>) request.getAttribute("requests");
    List<User> staffList = (List<User>) request.getAttribute("staffList");
    SimpleDateFormat df = new SimpleDateFormat("dd/MM/yyyy HH:mm");
%>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Quản lý Yêu cầu | Apartment Pro</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

        <style>
            :root {
                --primary: #3498db;
                --dark: #2c3e50;
                --success: #27ae60;
                --danger: #e74c3c;
                --warning: #f1c40f;
                --info: #16a085;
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
                overflow-y: auto;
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
                width: 100%;
                max-width: 480px;
                display: flex;
                align-items: center;
                gap: 8px;
            }

            .search-box input {
                flex: 1;
                min-width: 220px;
                width: 100%;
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


            .btn-search {
                padding: 10px 16px;
                border: none;
                border-radius: 10px;
                background: var(--primary);
                color: #fff;
                font-weight: 600;
                cursor: pointer;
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

            .col-apt {
                min-width: 180px;
                white-space: nowrap;
            }

            .col-apt .meta-text {
                white-space: nowrap;
            }

            .col-action {
                min-width: 240px;
            }

            th.col-action-head {
                text-align: center;
            }
            .badge {
                padding: 6px 12px;
                border-radius: 6px;
                font-size: 0.72rem;
                font-weight: 700;
                text-transform: uppercase;
                white-space: nowrap;
                display: inline-flex;
                align-items: center;
                justify-content: center;
            }

            .sn {
                background: #e3f2fd;
                color: #1565c0;
            }

            .sa {
                background: #dcfce7;
                color: #166534;
            }

            .ss {
                background: #fff3e0;
                color: #e65100;
            }

            .so {
                background: #f3e5f5;
                color: #6a1b9a;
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

            .btn-ok {
                background: var(--info);
                color: white;
                padding: 8px 12px;
                font-size: 0.85rem;
                white-space: nowrap;
            }

            .btn-danger {
                background: var(--danger);
                color: white;
                padding: 8px 12px;
                font-size: 0.85rem;
                white-space: nowrap;
            }
            .btn-ok:hover {
                opacity: 0.92;
            }

            .staff-select {
                padding: 8px 10px;
                border-radius: 10px;
                border: 1px solid #ddd;
                font-size: 12px;
                outline: none;
                min-width: 130px;
            }

            .staff-select:focus {
                border-color: var(--primary);
                box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.1);
            }

            .msg-box {
                background: #ecfdf5;
                border-left: 4px solid var(--success);
                padding: 15px;
                border-radius: 8px;
                margin-bottom: 20px;
                color: #065f46;
            }

            .req-title {
                font-weight: 600;
                color: var(--dark);
                display: block;
                margin-bottom: 4px;
            }

            .req-sub {
                font-size: 12px;
                color: #7f8c8d;
            }

            .meta-text {
                display: flex;
                align-items: center;
                gap: 8px;
                color: var(--dark);
            }

            .meta-text i {
                color: #aaa;
                width: 14px;
            }

            .action-wrap {
                display: flex;
                justify-content: flex-end;
                align-items: center;
                gap: 8px;
                flex-wrap: nowrap;
            }

            .action-wrap form {
                display: flex;
                align-items: center;
                gap: 8px;
                flex-wrap: nowrap;
            }



            .empty-text {
                text-align: center;
                color: #999;
                padding: 40px;
            }

            <%-- new nhat   ------------------------------------------------------------ ---%>


            .filter-tabs {
                display: flex;
                gap: 10px;
                margin-bottom: 20px;
                border-bottom: 2px solid #eee;
                padding-bottom: 10px;
            }

            .filter-tab {
                padding: 8px 16px;
                border: none;
                background: transparent;
                color: #7f8c8d;
                font-weight: 600;
                font-size: 0.9rem;
                cursor: pointer;
                border-radius: 6px;
                transition: all 0.3s ease;
            }

            .filter-tab:hover {
                background: #f1f3f5;
                color: var(--dark);
            }

            .filter-tab.active {
                background: var(--primary);
                color: white;
                box-shadow: 0 4px 10px rgba(52, 152, 219, 0.3);
            }


            #tbl tbody tr.row[data-filtered="false"] {
                display: none !important;
            }
        </style>
    </head>
    <body>
        <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />

        <div class="main-content">
            <jsp:include page="/WEB-INF/jsp/common/header.jsp" />

            <div class="container">
                <% if (msg != null) { %>
                <div class="msg-box">
                    <i class="fas fa-check-circle"></i> <%= msg %>
                </div>
                <% } %>

                <div class="card">
                    <div class="card-header">
                        <h2 class="page-title">
                            Phê duyệt Yêu cầu
                        </h2>

                        <div class="header-actions">
                            <form class="search-box" action="<%= ctx %>/management/requests" method="get">
                                <i class="fas fa-search"></i>
                                <input type="text" id="srch" name="q" value="<%= q != null ? q : "" %>" placeholder="Tìm căn hộ, tiêu đề, người gửi...">
                                <button type="submit" class="btn-search">Tìm kiếm</button>
                            </form>
                        </div>
                    </div>
                    <%-- newwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwww --%>
                    <div class="filter-tabs">
                        <button class="filter-tab active" onclick="filterByStatus('ALL', this)">Tất cả</button>
                        <button class="filter-tab" onclick="filterByStatus('Mới tạo', this)">Mới tạo</button>

                        <button class="filter-tab" onclick="filterByStatus('Đã giao', this)">Đã giao</button>
                        <button class="filter-tab" onclick="filterByStatus('Đang xử lý', this)">Đang xử lý</button>

                        <button class="filter-tab" onclick="filterByStatus('Đã hoàn thành', this)">Đã hoàn thành</button>
                    </div>
                    <div class="table-responsive">
                        <table id="tbl">
                            <thead>
                                <tr>
                                    <th class="col-apt">Căn hộ</th>
                                    <th>Loại yêu cầu</th>
                                    <th>Tiêu đề</th>
                                    <th>Người gửi</th>
                                    <th>Trạng thái</th>
                                    <th>Nhân viên</th>
                                    <th>Ngày tạo</th>
                                    <th class="col-action-head">Thao tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% if (reqs != null && !reqs.isEmpty()) { %>
                                <% for (Request r : reqs) { %>
                                <%
                                    String st = r.getStatus();
                                    String stLower = st != null ? st.toLowerCase() : "";
                                    boolean isDone = stLower.contains("hoàn thành") || stLower.contains("hoan thanh");
                                    String sc = ST_NEW.equals(st) ? "sn" : ST_APP.equals(st) ? "sa" : ST_SENT.equals(st) ? "ss" : "so";
                                %>
                                <tr class="row" data-filtered="true" data-status="<%= st %>">
                                    <td class="col-apt">
                                        <div class="meta-text">
                                            <strong>Phòng <%= r.getApartment() != null ? r.getApartment().getNumber() : "?" %></strong>
                                        </div>
                                    </td>

                                    <td>
                                        <span class="req-sub">
                                            <%= r.getRequestType() != null ? r.getRequestType().getName() : "" %>
                                        </span>
                                    </td>

                                    <td>
                                        <span class="req-title"><%= r.getTitle() %></span>
                                    </td>

                                    <td>
                                        <div class="meta-text">
                                            <span><%= r.getCreatedBy() != null ? r.getCreatedBy().getFullName() : "" %></span>
                                        </div>
                                    </td>

                                    <td>
                                        <span class="badge <%= sc %>"><%= st %></span>
                                    </td>

                                    <td>
                                        <div class="meta-text">
                                            <span><%= r.getAssignedStaff() != null ? r.getAssignedStaff().getFullName() : "-" %></span>
                                        </div>
                                    </td>

                                    <td>
                                        <div class="meta-text">
                                            <span><%= r.getCreatedAt() != null ? df.format(r.getCreatedAt()) : "" %></span>
                                        </div>
                                    </td>

                                    <td class="col-action">
                                        <div class="action-wrap">
                                            <% if (ST_NEW.equals(st)) { %>
                                            <form action="<%=ctx%>/management/requests" method="post" style="display:inline;">
                                                <input type="hidden" name="action" value="approve">
                                                <input type="hidden" name="id" value="<%=r.getId()%>">
                                                <button type="submit" class="btn btn-ok">
                                                    <i class="fas fa-check" style="margin-right: 6px;"></i>
                                                    Duyệt
                                                </button>
                                            </form>
                                            <% } else if (ST_APP.equals(st)) { %>
                                            <form action="<%=ctx%>/management/requests" method="post" style="display:flex; gap:8px; justify-content:flex-end; flex-wrap:nowrap; align-items:center;">
                                                <input type="hidden" name="action" value="assign">
                                                <input type="hidden" name="id" value="<%=r.getId()%>">
                                                <select name="staffId" class="staff-select" required>
                                                    <option value="">-- Chọn NV --</option>
                                                    <% if (staffList != null) { %>
                                                    <% for (User s : staffList) { %>
                                                    <option value="<%=s.getId()%>"><%=s.getFullName()%></option>
                                                    <% } %>
                                                    <% } %>
                                                </select>
                                                <button type="submit" class="btn btn-ok">
                                                    <i class="fas fa-paper-plane" style="margin-right: 6px;"></i>
                                                    Gửi
                                                </button>
                                            </form>
                                            <% } else if (isDone) { %>
                                            <form action="<%=ctx%>/management/requests" method="post" style="display:inline;" onsubmit="return confirm('Xóa yêu cầu này?')">
                                                <input type="hidden" name="action" value="delete">
                                                <input type="hidden" name="id" value="<%=r.getId()%>">
                                                <button type="submit" class="btn btn-danger">
                                                    <i class="fas fa-trash-alt" style="margin-right: 6px;"></i>
                                                    Xóa
                                                </button>
                                            </form><% } %>
                                        </div>
                                    </td>
                                </tr>
                                <% } %>
                                <% } else { %>
                                <tr>
                                    <td colspan="8" class="empty-text">Không có yêu cầu nào.</td>
                                </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>

                    <jsp:include page="/WEB-INF/jsp/common/pagination.jsp" />
                </div>
            </div>
        </div>

        <script>
            // Biến lưu trạng thái Tab hiện tại
            var currentStatusFilter = 'ALL';

            // Hàm gọi khi bấm Tab
            function filterByStatus(status, btnElement) {
                currentStatusFilter = status;

                // Đổi màu nút Tab
                document.querySelectorAll('.filter-tab').forEach(function (btn) {
                    btn.classList.remove('active');
                });
                btnElement.classList.add('active');

                // Gọi lại chính hàm ft() cũ của bạn!
                ft();
            }

            // GIỮ NGUYÊN HÀM CŨ CỦA BẠN - CHỈ BỔ SUNG ĐIỀU KIỆN
            function ft() {
                var v = document.getElementById("srch").value.trim().toLowerCase();

                document.querySelectorAll("#tbl tbody tr.row").forEach(function (r) {
                    // 1. Logic tìm kiếm text gốc của bạn
                    var textMatch = r.textContent.toLowerCase().indexOf(v) >= 0;

                    // 2. Logic tìm kiếm theo Tab (Mới thêm)
                    var rowStatus = r.getAttribute("data-status");
                    rowStatus = rowStatus ? rowStatus.toLowerCase() : "";
                    var statusMatch = (currentStatusFilter === 'ALL') || rowStatus.includes(currentStatusFilter.toLowerCase());

                    // Gộp 2 điều kiện lại và set thuộc tính y như code gốc của bạn
                    r.setAttribute("data-filtered", (textMatch && statusMatch) ? "true" : "false");
                });

                // Chạy lại phân trang của bạn
                if (typeof currentPg !== "undefined")
                    currentPg = 1;
                if (typeof initPagination === "function")
                    initPagination();
            }

            window.addEventListener("DOMContentLoaded", function () {
                if (typeof initPagination === "function")
                    initPagination();
            });
        </script>
    </body>
</html>
