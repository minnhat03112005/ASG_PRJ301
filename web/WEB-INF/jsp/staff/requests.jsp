<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="com.chungcu.model.Request" %>
<%
    String ctx = request.getContextPath();
    String msg = request.getParameter("msg");
    String error = (String) request.getAttribute("error");
    List<Request> requests = (List<Request>) request.getAttribute("requests");
    SimpleDateFormat df = new SimpleDateFormat("dd/MM/yyyy HH:mm");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Yêu cầu được giao | Apartment Pro</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

    <style>
        :root {
            --primary: #3498db;
            --dark: #2c3e50;
            --success: #27ae60;
            --danger: #e74c3c;
            --warning: #f39c12;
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
            max-width: 420px;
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
            white-space: nowrap;
            display: inline-flex;
            align-items: center;
            justify-content: center;
        }

        .st-new        { background: #e3f2fd; color: #1565c0; }
        .st-approved   { background: #dcfce7; color: #166534; }
        .st-processing { background: #fff3e0; color: #e65100; }
        .st-done       { background: #f3e5f5; color: #6a1b9a; }
        .st-other      { background: #f5f5f5; color: #555; }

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
            padding: 8px 14px;
            font-size: 0.85rem;
        }

        .btn-primary:hover { opacity: 0.9; }

        .btn-success {
            background: var(--success);
            color: white;
            padding: 8px 14px;
            font-size: 0.85rem;
        }

        .progress-form {
            display: flex;
            align-items: center;
            gap: 8px;
            flex-wrap: wrap;
        }

        .progress-form select,
        .progress-form input[type="text"] {
            padding: 8px 10px;
            border-radius: 8px;
            border: 1px solid #ddd;
            font-size: 12px;
            outline: none;
        }

        .progress-form select:focus,
        .progress-form input[type="text"]:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.1);
        }

        .progress-form input[type="text"] {
            min-width: 160px;
        }

        .msg-box {
            background: #ecfdf5;
            border-left: 4px solid var(--success);
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
            color: #065f46;
        }

        .error-box {
            background: #fef2f2;
            border-left: 4px solid var(--danger);
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
            color: #991b1b;
        }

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

        .req-title {
            font-weight: 600;
            color: var(--dark);
            display: block;
            margin-bottom: 3px;
        }

        .req-sub {
            font-size: 12px;
            color: #7f8c8d;
        }

        .empty-text {
            text-align: center;
            color: #999;
            padding: 40px;
        }

        #reqTable tbody tr.row[data-filtered="false"] {
            display: none !important;
        }
    </style>
</head>
<body>

    <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />

    <div class="main-content">
        <jsp:include page="/WEB-INF/jsp/common/header.jsp" />

        <div class="container">
            <% if ("updated".equals(msg)) { %>
            <div class="msg-box">
                <i class="fas fa-check-circle"></i> Đã cập nhật tiến độ thành công.
            </div>
            <% } %>
            <% if (error != null && !error.isEmpty()) { %>
            <div class="error-box">
                <i class="fas fa-exclamation-circle"></i> <%= error %>
            </div>
            <% } %>

            <div class="card">
                <div class="card-header">
                    <h2 class="page-title">
                        <i class="fas fa-clipboard-list"></i> Yêu cầu được giao cho tôi
                    </h2>
                    <div class="header-actions">
                        <div class="search-box">
                            <i class="fas fa-search"></i>
                            <input type="text" id="srch" placeholder="Tìm căn hộ, tiêu đề, trạng thái..." oninput="ft()">
                        </div>
                    </div>
                </div>

                <div class="filter-tabs">
                    <button class="filter-tab active" onclick="filterByStatus('ALL', this)">Tất cả</button>
                    <button class="filter-tab" onclick="filterByStatus('Đã giao', this)">Đã giao</button>
                    <button class="filter-tab" onclick="filterByStatus('Đang xử lý', this)">Đang xử lý</button>
                    <button class="filter-tab" onclick="filterByStatus('Đã hoàn thành', this)">Đã hoàn thành</button>
                    <button class="filter-tab" onclick="filterByStatus('Tạm hoãn', this)">Tạm hoãn</button>
                </div>

                <div class="table-responsive">
                    <table id="reqTable">
                        <thead>
                            <tr>
                                <th>Căn hộ</th>
                                <th>Nội dung yêu cầu</th>
                                <th>Trạng thái</th>
                                <th>Ngày tạo</th>
                                <th>Cập nhật tiến độ</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (requests != null && !requests.isEmpty()) {
                                   for (Request r : requests) {
                                       String st = r.getStatus();
                                       String stLower = st != null ? st.toLowerCase() : "";
                                       String badgeCls;
                                       if (st == null)                          badgeCls = "st-other";
                                       else if (stLower.contains("mới"))       badgeCls = "st-new";
                                       else if (stLower.contains("duyệt") || stLower.contains("giao")) badgeCls = "st-approved";
                                       else if (stLower.contains("xử lý"))     badgeCls = "st-processing";
                                       else if (stLower.contains("hoàn thành")) badgeCls = "st-done";
                                       else                                     badgeCls = "st-other";
                            %>
                            <tr class="row" data-filtered="true" data-status="<%= st != null ? st : "" %>">
                                <td><strong><%= r.getApartment() != null ? ("Phòng " + r.getApartment().getNumber()) : "" %></strong></td>
                                <td>
                                    <span class="req-title"><%= r.getTitle() %></span>
                                    <span class="req-sub"><%= r.getRequestType() != null ? r.getRequestType().getName() : "" %></span>
                                </td>
                                <td><span class="badge <%= badgeCls %>"><%= st != null ? st : "" %></span></td>
                                <td><%= r.getCreatedAt() != null ? df.format(r.getCreatedAt()) : "" %></td>
                                <td>
                                    <form action="<%= ctx %>/staff/requests" method="post" class="progress-form">
                                        <input type="hidden" name="action" value="progress">
                                        <input type="hidden" name="id" value="<%= r.getId() %>">
                                        <select name="status">
                                            <option value="Đang xử lý"<%= "Đang xử lý".equals(st) ? " selected" : "" %>>Đang xử lý</option>
                                            <option value="Đã hoàn thành"<%= "Đã hoàn thành".equals(st) ? " selected" : "" %>>Đã hoàn thành</option>
                                            <option value="Tạm hoãn"<%= "Tạm hoãn".equals(st) ? " selected" : "" %>>Tạm hoãn</option>
                                        </select>
                                        <input type="text" name="note" placeholder="Ghi chú (tùy chọn)">
                                        <button type="submit" class="btn btn-primary">
                                            <i class="fas fa-save" style="margin-right:5px;"></i>Cập nhật
                                        </button>
                                    </form>
                                </td>
                            </tr>
                            <% } } else { %>
                            <tr>
                                <td colspan="5" class="empty-text">Chưa có yêu cầu nào được giao.</td>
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
        var currentStatusFilter = 'ALL';

        function filterByStatus(status, btnEl) {
            currentStatusFilter = status;
            document.querySelectorAll('.filter-tab').forEach(function(b) { b.classList.remove('active'); });
            btnEl.classList.add('active');
            ft();
        }

        function ft() {
            var v = document.getElementById('srch').value.trim().toLowerCase();
            document.querySelectorAll('#reqTable tbody tr.row').forEach(function(r) {
                var textMatch = r.textContent.toLowerCase().indexOf(v) >= 0;
                var rowStatus = (r.getAttribute('data-status') || '').toLowerCase();
                var statusMatch = (currentStatusFilter === 'ALL') || rowStatus.includes(currentStatusFilter.toLowerCase());
                r.setAttribute('data-filtered', (textMatch && statusMatch) ? 'true' : 'false');
            });
            if (typeof currentPg !== 'undefined') currentPg = 1;
            if (typeof initPagination === 'function') initPagination();
        }

        window.addEventListener('DOMContentLoaded', function() {
            if (typeof initPagination === 'function') initPagination();
        });
    </script>
</body>
</html>
