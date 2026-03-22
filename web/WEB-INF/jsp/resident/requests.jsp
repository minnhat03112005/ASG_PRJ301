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
    <title>Yêu cầu sửa chữa | Apartment Pro</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap');

        :root {
            --primary: #4f46e5;      /* Màu xanh Indigo hiện đại */
            --primary-hover: #4338ca;
            --dark: #1e293b;
            --text-main: #334155;
            --text-muted: #64748b;
            --bg: #f8fafc;
            --border-color: #e2e8f0;
            --card-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
            --danger: #ef4444;
            --success: #10b981;
        }

        body {
            font-family: 'Inter', sans-serif;
            margin: 0;
            display: flex;
            background: var(--bg);
            min-height: 100vh;
            color: var(--text-main);
        }

        .main-content {
            flex-grow: 1;
            display: flex;
            flex-direction: column;
            min-width: 0;
        }

        .container {
            padding: 30px;
            max-width: 1400px;
            margin: 0 auto;
            width: 100%;
            box-sizing: border-box;
        }

        /* CARDS */
        .card {
            background: white;
            padding: 30px;
            border-radius: 16px;
            box-shadow: var(--card-shadow);
            border: 1px solid var(--border-color);
            margin-bottom: 30px;
        }

        .card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            padding-bottom: 15px;
            border-bottom: 1px solid var(--border-color);
        }

        .card-title {
            display: flex;
            align-items: center;
            gap: 12px;
            margin: 0;
            font-size: 1.25rem;
            font-weight: 700;
            color: var(--dark);
        }

        .card-title i {
            color: var(--primary);
            background: #eef2ff;
            padding: 10px;
            border-radius: 10px;
        }

        /* FORM STYLING */
        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            font-size: 0.9rem;
            color: var(--dark);
        }

        .form-control {
            width: 100%;
            padding: 12px 16px;
            border-radius: 10px;
            border: 1px solid var(--border-color);
            background: #f8fafc;
            font-family: 'Inter', sans-serif;
            font-size: 0.95rem;
            transition: all 0.3s ease;
            box-sizing: border-box;
            outline: none;
        }

        .form-control:focus {
            background: white;
            border-color: var(--primary);
            box-shadow: 0 0 0 4px #eef2ff;
        }

        textarea.form-control {
            min-height: 100px;
            resize: vertical;
        }

        .optional-box {
            background: #f8fafc;
            border: 1px dashed #cbd5e1;
            padding: 20px;
            border-radius: 12px;
            margin-bottom: 20px;
        }

        .optional-box-title {
            font-size: 0.85rem;
            font-weight: 700;
            color: var(--text-muted);
            text-transform: uppercase;
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        /* BUTTONS */
        .btn {
            padding: 12px 24px;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            font-size: 0.95rem;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            transition: 0.3s;
            text-decoration: none;
        }

        .btn-primary {
            background: var(--primary);
            color: white;
            width: 100%; /* Nút full width cho form */
            font-size: 1rem;
            padding: 14px;
        }

        .btn-primary:hover {
            background: var(--primary-hover);
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(79, 70, 229, 0.3);
        }

        .btn-sm {
            padding: 8px 16px;
            font-size: 0.85rem;
            width: auto;
            border-radius: 8px;
        }

        /* TABLE STYLING */
        .search-box {
            position: relative;
            width: 300px;
        }

        .search-box input {
            width: 100%;
            padding: 10px 15px 10px 40px;
            border-radius: 10px;
            border: 1px solid var(--border-color);
            background: #f8fafc;
            outline: none;
            transition: 0.3s;
            box-sizing: border-box;
        }
        .search-box input:focus { background: white; border-color: var(--primary); }

        .search-box i {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--text-muted);
        }

        .table-responsive {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            background: white;
            padding: 16px 15px;
            text-align: left;
            border-bottom: 2px solid var(--border-color);
            color: var(--text-muted);
            font-size: 0.8rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            font-weight: 700;
        }

        td {
            padding: 16px 15px;
            border-bottom: 1px solid var(--border-color);
            font-size: 0.95rem;
            vertical-align: middle;
            color: var(--dark);
        }

        tbody tr:hover { background: #f8fafc; }
        tbody tr:last-child td { border-bottom: none; }

        /* BADGES */
        .badge {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 0.75rem;
            font-weight: 700;
            display: inline-flex;
            align-items: center;
            justify-content: center;
        }

        /* Tinh chỉnh màu cho khớp với logic Java cũ của bạn */
        .status-new { background: #e0f2fe; color: #0284c7; }
        .status-approved { background: #dcfce7; color: #16a34a; }
        .status-processing { background: #fef9c3; color: #ca8a04; }
        .status-done { background: #f1f5f9; color: #475569; } /* Hoàn thành cho màu xám để đỡ rối mắt */

        /* ALERTS */
        .alert {
            padding: 16px 20px;
            border-radius: 12px;
            margin-bottom: 25px;
            display: flex;
            align-items: center;
            gap: 12px;
            font-weight: 500;
        }
        .alert-success { background: #ecfdf5; color: #065f46; border: 1px solid #a7f3d0; }
        .alert-error { background: #fef2f2; color: #991b1b; border: 1px solid #fecaca; }

        #reqTable tbody tr[data-filtered="false"] { display: none !important; }

        @media (max-width: 768px) {
            .form-grid { grid-template-columns: 1fr; }
            .card-header { flex-direction: column; align-items: flex-start; gap: 15px; }
            .search-box { width: 100%; }
        }
    </style>
</head>

<body>

    <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />

    <div class="main-content">
        <jsp:include page="/WEB-INF/jsp/common/header.jsp" />

        <div class="container">
            <% if ("added".equals(msg)) { %>
            <div class="alert alert-success">
                <i class="fas fa-check-circle" style="font-size: 1.25rem;"></i>
                Gửi yêu cầu thành công. Ban quản lý sẽ xử lý trong thời gian sớm nhất!
            </div>
            <% } %>
            
            <% if (error != null && !error.isEmpty()) { %>
            <div class="alert alert-error">
                <i class="fas fa-exclamation-triangle" style="font-size: 1.25rem;"></i>
                <%= error %>
            </div>
            <% } %>

            <div class="card">
                <div class="card-header" style="border-bottom: none; padding-bottom: 0;">
                    <h2 class="card-title">
                        <i class="fas fa-paper-plane"></i> Gửi Yêu Cầu Mới
                    </h2>
                </div>
                
                <form method="post" action="<%= ctx %>/resident/requests" style="margin-top: 15px;">
                    <input type="hidden" name="action" value="add">

                    <div class="form-grid">
                        <div class="form-group">
                            <label>Căn hộ *</label>
                            <% boolean singleApt = (apartments != null && apartments.size() == 1);
                               if (singleApt) { Apartment a0 = apartments.get(0); %>
                                <input type="text" class="form-control" value="Phòng <%= a0.getNumber() %>" readonly style="color:#94a3b8; cursor:not-allowed;">
                                <input type="hidden" name="apartmentId" value="<%= a0.getId() %>">
                            <% } else { %>
                                <select name="apartmentId" class="form-control" required>
                                    <option value="">-- Chọn căn hộ --</option>
                                    <% if (apartments != null) {
                                           boolean first = true;
                                           for (Apartment a : apartments) { %>
                                        <option value="<%= a.getId() %>" <%= first ? "selected" : "" %>>Phòng <%= a.getNumber() %></option>
                                    <% first = false; } } %>
                                </select>
                            <% } %>
                        </div>

                        <div class="form-group">
                            <label>Loại yêu cầu *</label>
                            <select name="requestTypeId" class="form-control" required>
                                <option value="">-- Chọn phân loại dịch vụ --</option>
                                <% if (requestTypes != null) {
                                       for (RequestType t : requestTypes) { %>
                                    <option value="<%= t.getId() %>"><%= t.getName() %></option>
                                <% } } %>
                            </select>
                        </div>
                    </div>

                    <div class="form-group">
                        <label>Tiêu đề *</label>
                        <input type="text" name="title" class="form-control" required placeholder="Ví dụ: Vòi nước nhà vệ sinh bị rò rỉ">
                    </div>

                    <div class="form-group">
                        <label>Mô tả chi tiết</label>
                        <textarea name="description" class="form-control" placeholder="Mô tả chi tiết tình trạng để kỹ thuật viên chuẩn bị dụng cụ phù hợp (Tùy chọn)"></textarea>
                    </div>

                    <div class="optional-box">
                        <div class="optional-box-title">
                            <i class="fas fa-truck-moving"></i> Phần dành riêng cho đăng ký Chuyển đồ
                        </div>
                        <div class="form-grid">
                            <div class="form-group" style="margin-bottom: 0;">
                                <label>Khung giờ chuyển</label>
                                <select name="moveSlotId" class="form-control">
                                    <option value="">-- Không áp dụng --</option>
                                    <% if (moveSlots != null) {
                                           for (MoveTimeSlot s : moveSlots) { %>
                                        <option value="<%= s.getId() %>"><%= s.getSlotName() %> (<%= s.getStartTime() %> - <%= s.getEndTime() %>)</option>
                                    <% } } %>
                                </select>
                            </div>

                            <div class="form-group" style="margin-bottom: 0;">
                                <label>Ngày dự kiến</label>
                                <input type="date" name="plannedDate" class="form-control">
                            </div>
                        </div>
                    </div>

                    <button type="submit" class="btn btn-primary">
                        Gửi Yêu Cầu Tới BQL <i class="fas fa-arrow-right" style="margin-left: 5px;"></i>
                    </button>
                </form>
            </div>

            <div class="card">
                <div class="card-header">
                    <h2 class="card-title">
                        <i class="fas fa-list-check"></i> Lịch Sử Yêu Cầu
                    </h2>
                    <div class="search-box">
                        <i class="fas fa-search"></i>
                        <input type="text" id="reqSearch" placeholder="Tìm ID, tiêu đề, trạng thái..." onkeyup="filterTable()">
                    </div>
                </div>

                <div class="table-responsive">
                    <table id="reqTable">
                        <thead>
                            <tr>
                                <th>Căn hộ</th>
                                <th>Phân loại</th>
                                <th>Tiêu đề</th>
                                <th>Trạng thái</th>
                                <th>Ngày tạo</th>
                                <th style="text-align: right;">Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (requests != null && !requests.isEmpty()) {
                                   for (Request r : requests) {
                                       String st = r.getStatus();
                                       String badgeClass = "status-new";
                                       if ("Đã phê duyệt".equals(st) || "Đã giao".equals(st)) badgeClass = "status-approved";
                                       if ("Đang xử lý".equals(st))   badgeClass = "status-processing";
                                       if ("Hoàn thành".equals(st))   badgeClass = "status-done";
                            %>
                            <tr class="req-row">
                                <td style="font-weight: 600;"><%= r.getApartment() != null ? "Phòng " + r.getApartment().getNumber() : "" %></td>
                                <td><%= r.getRequestType() != null ? r.getRequestType().getName() : "" %></td>
                                <td style="max-width: 250px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis;" title="<%= r.getTitle() %>">
                                    <%= r.getTitle() %>
                                </td>
                                <td><span class="badge <%= badgeClass %>"><%= st %></span></td>
                                <td style="color: var(--text-muted); font-size: 0.9rem;"><%= r.getCreatedAt() != null ? df.format(r.getCreatedAt()) : "" %></td>
                                <td style="text-align: right;">
                                    <a href="<%= ctx %>/resident/request-detail?id=<%= r.getId() %>" class="btn btn-primary btn-sm">
                                        Chi tiết
                                    </a>
                                </td>
                            </tr>
                            <% } } else { %>
                            <tr>
                                <td colspan="7" style="text-align: center; padding: 50px 0;">
                                    <i class="fas fa-inbox" style="font-size: 3rem; color: #e2e8f0; margin-bottom: 15px; display: block;"></i>
                                    <p style="color: var(--text-muted); margin: 0;">Bạn chưa gửi yêu cầu nào tới Ban quản lý.</p>
                                </td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>

                <div style="margin-top: 20px;">
                    <jsp:include page="/WEB-INF/jsp/common/pagination.jsp" />
                </div>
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