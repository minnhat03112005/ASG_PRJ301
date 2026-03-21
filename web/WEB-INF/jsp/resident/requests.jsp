<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List,java.text.SimpleDateFormat" %>
<%@ page import="com.chungcu.model.Apartment,com.chungcu.model.Request,com.chungcu.model.RequestType,com.chungcu.model.MoveTimeSlot" %>
<%
    String ctx = request.getContextPath();
    String msg = request.getParameter("msg");
    String error = (String) request.getAttribute("error");
    List<Apartment> apartments = (List<Apartment>) request.getAttribute("apartments");
    List<RequestType> requestTypes = (List<RequestType>) request.getAttribute("requestTypes");
    List<MoveTimeSlot> moveSlots = (List<MoveTimeSlot>) request.getAttribute("moveSlots");
    List<Request> requests = (List<Request>) request.getAttribute("requests");
    SimpleDateFormat df = new SimpleDateFormat("dd/MM/yyyy HH:mm");
%>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <title>Yêu cầu | Apartment Pro</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root {
            --primary-color: #16a085;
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
            margin-bottom: 20px;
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
            width: 300px;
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
            vertical-align: middle;
        }

        tbody tr:hover {
            background: #f9fbff;
        }

        .badge {
            padding: 4px 10px;
            border-radius: 4px;
            font-size: 11px;
            font-weight: bold;
        }

        .status-new        { background: #e3f2fd; color: #1976d2; }
        .status-approved   { background: #e8f5e9; color: #2e7d32; }
        .status-processing { background: #fff3e0; color: #e65100; }
        .status-done       { background: #f1f8e9; color: #33691e; }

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
            text-decoration: none;
        }

        .btn-primary {
            background: var(--primary-color);
            color: white;
        }

        .btn-primary:hover {
            background: #1abc9c;
        }

        .form-group {
            margin-bottom: 14px;
        }

        .form-group label {
            display: block;
            margin-bottom: 5px;
            font-weight: 500;
            font-size: 13px;
        }

        .form-group input,
        .form-group select,
        .form-group textarea {
            width: 100%;
            max-width: 420px;
            padding: 9px 11px;
            border: 1px solid #ddd;
            border-radius: 6px;
            box-sizing: border-box;
            font-size: 14px;
        }

        .form-group textarea {
            min-height: 80px;
            resize: vertical;
        }

        .req-title { font-weight: 600; color: #2c3e50; display: block; }
        .req-desc  { font-size: 12px; color: #7f8c8d; }

        .msg-box {
            background: #d4edda;
            color: #155724;
            padding: 12px;
            margin-bottom: 15px;
            border-radius: 8px;
            border-left: 5px solid var(--success);
        }

        .error-box {
            background: #fadbd8;
            color: #c0392b;
            padding: 12px;
            margin-bottom: 15px;
            border-radius: 8px;
            border-left: 5px solid var(--danger);
        }
    </style>
</head>

<body>

    <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />

    <div class="main-content">
        <jsp:include page="/WEB-INF/jsp/common/header.jsp" />

        <div class="container">
            <% if ("added".equals(msg)) { %>
            <div class="msg-box">
                <i class="fas fa-check-circle"></i> Đã gửi yêu cầu thành công.
            </div>
            <% } %>
            <% if (error != null && !error.isEmpty()) { %>
            <div class="error-box">
                <i class="fas fa-exclamation-circle"></i> <%= error %>
            </div>
            <% } %>

            <!-- Form đăng ký yêu cầu -->
            <div class="card">
                <div class="card-header">
                    <h2 style="margin:0;">
                        <i class="fas fa-comment-dots" style="color: var(--primary-color);"></i> Gửi yêu cầu
                    </h2>
                </div>
                <form method="post" action="<%= ctx %>/resident/requests">
                    <input type="hidden" name="action" value="add">

                    <div class="form-group">
                        <label>Căn hộ *</label>
                        <% boolean singleApt = (apartments != null && apartments.size() == 1);
                           if (singleApt) { Apartment a0 = apartments.get(0); %>
                            <input type="text" value="Phòng <%= a0.getNumber() %>" readonly
                                   style="background:#f5f5f5; color:#555; cursor:not-allowed;">
                            <input type="hidden" name="apartmentId" value="<%= a0.getId() %>">
                        <% } else { %>
                            <select name="apartmentId" required>
                                <option value="">-- Chọn căn hộ --</option>
                                <% if (apartments != null) {
                                       boolean first = true;
                                       for (Apartment a : apartments) { %>
                                    <option value="<%= a.getId() %>" <%= first ? "selected" : "" %>>Phòng <%= a.getNumber() %></option>
                                    <% first = false; }
                                   } %>
                            </select>
                        <% } %>
                    </div>

                    <div class="form-group">
                        <label>Loại yêu cầu *</label>
                        <select name="requestTypeId" required>
                            <option value="">-- Chọn loại --</option>
                            <% if (requestTypes != null) {
                                   for (RequestType t : requestTypes) { %>
                                <option value="<%= t.getId() %>"><%= t.getName() %></option>
                            <% } } %>
                        </select>
                    </div>

                    <div class="form-group">
                        <label>Tiêu đề *</label>
                        <input type="text" name="title" required placeholder="VD: Sửa chữa điều hòa">
                    </div>

                    <div class="form-group">
                        <label>Mô tả</label>
                        <textarea name="description" placeholder="Chi tiết (tùy chọn)"></textarea>
                    </div>

                    <div class="form-group">
                        <label>Khung giờ chuyển đồ (nếu là chuyển đồ vào/ra)</label>
                        <select name="moveSlotId">
                            <option value="">-- Không áp dụng --</option>
                            <option value="1">Sáng 8-10h</option>
                            <option value="2">Chiều 14-16h</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label>Ngày dự kiến</label>
                        <input type="date" name="plannedDate">
                    </div>

                    <button type="submit" class="btn btn-primary">
                        <i class="fas fa-paper-plane"></i> Gửi yêu cầu
                    </button>
                </form>
            </div>

            <!-- Danh sách yêu cầu -->
            <div class="card">
                <div class="card-header">
                    <h2 style="margin:0;">
                        <i class="fas fa-list-alt" style="color: var(--primary-color);"></i> Danh sách yêu cầu của tôi
                    </h2>
                    <div class="search-box">
                        <input type="text" id="reqSearch" placeholder="Tìm căn hộ, tiêu đề, trạng thái..." onkeyup="filterTable()">
                        <i class="fas fa-search"></i>
                    </div>
                </div>

                <div style="overflow-x: auto;">
                    <table id="reqTable">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Căn hộ</th>
                                <th>Loại</th>
                                <th>Tiêu đề</th>
                                <th>Trạng thái</th>
                                <th>Ngày tạo</th>
                                <th style="text-align: right;">Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (requests != null) {
                                   for (Request r : requests) {
                                       String st = r.getStatus();
                                       String badgeClass = "status-new";
                                       if ("Đã phê duyệt".equals(st)) badgeClass = "status-approved";
                                       if ("Đang xử lý".equals(st))   badgeClass = "status-processing";
                                       if ("Hoàn thành".equals(st))   badgeClass = "status-done";
                            %>
                            <tr class="req-row">
                                <td><%= r.getId() %></td>
                                <td><%= r.getApartment() != null ? ("Phòng " + r.getApartment().getNumber()) : "" %></td>
                                <td><%= r.getRequestType() != null ? r.getRequestType().getName() : "" %></td>
                                <td><%= r.getTitle() %></td>
                                <td><span class="badge <%= badgeClass %>"><%= st %></span></td>
                                <td><%= r.getCreatedAt() != null ? df.format(r.getCreatedAt()) : "" %></td>
                                <td style="text-align: right;">
                                    <a href="<%= ctx %>/resident/request-detail?id=<%= r.getId() %>" class="btn btn-primary">
                                        <i class="fas fa-eye"></i> Chi tiết
                                    </a>
                                </td>
                            </tr>
                            <% } } %>
                        </tbody>
                    </table>
                </div>

                <% if (requests == null || requests.isEmpty()) { %>
                <p style="color:#7f8c8d; text-align:center; padding: 20px;">Chưa có yêu cầu nào.</p>
                <% } %>

                <jsp:include page="/WEB-INF/jsp/common/pagination.jsp" />
            </div>
        </div>
    </div>

    <script>
        function filterTable() {
            const input = document.getElementById("reqSearch").value.trim().toLowerCase();
            const rows = document.querySelectorAll("#reqTable tbody tr.req-row");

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
