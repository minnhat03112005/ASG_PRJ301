<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="com.chungcu.model.Request" %>
<%@ page import="com.chungcu.model.RequestProgress" %>
<%
    String ctx = request.getContextPath();
    Request reqObj = (Request) request.getAttribute("req");
    List<RequestProgress> progressList = reqObj != null ? reqObj.getProgressList() : null;
    SimpleDateFormat df = new SimpleDateFormat("dd/MM/yyyy HH:mm");
%>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <title>Chi tiết yêu cầu | Apartment Pro</title>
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
            max-width: 800px;
        }

        .card {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            margin-bottom: 20px;
        }

        .card h2 {
            margin-top: 0;
            border-bottom: 1px solid #eee;
            padding-bottom: 12px;
        }

        .info-row {
            margin-bottom: 12px;
            font-size: 14px;
        }

        .info-label {
            font-weight: 600;
            color: #34495e;
            display: inline-block;
            min-width: 160px;
        }

        .badge {
            padding: 4px 10px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: bold;
        }

        .status-new        { background: #e3f2fd; color: #1976d2; }
        .status-approved   { background: #e8f5e9; color: #2e7d32; }
        .status-processing { background: #fff3e0; color: #e65100; }
        .status-done       { background: #f1f8e9; color: #33691e; }

        .progress-list {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .progress-list li {
            padding: 12px 16px;
            border-left: 4px solid var(--primary-color);
            background: #f8f9fa;
            margin-bottom: 10px;
            border-radius: 0 8px 8px 0;
        }

        .progress-list li .date {
            font-size: 0.85rem;
            color: #7f8c8d;
            margin-top: 4px;
        }

        .btn {
            padding: 8px 16px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 13px;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            text-decoration: none;
            transition: 0.2s;
        }

        .btn-primary {
            background: var(--primary-color);
            color: white;
        }

        .btn-primary:hover {
            background: #1abc9c;
        }
    </style>
</head>

<body>

    <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />

    <div class="main-content">
        <jsp:include page="/WEB-INF/jsp/common/header.jsp" />

        <div class="container">
            <div class="card">
                <% if (reqObj != null) { %>
                <h2><i class="fas fa-file-alt" style="color: var(--primary-color);"></i> Yêu cầu #<%= reqObj.getId() %></h2>

                <div class="info-row">
                    <span class="info-label">Căn hộ:</span>
                    <%= reqObj.getApartment() != null ? reqObj.getApartment().getDisplayName() : "" %>
                </div>
                <div class="info-row">
                    <span class="info-label">Loại:</span>
                    <%= reqObj.getRequestType() != null ? reqObj.getRequestType().getName() : "" %>
                </div>
                <div class="info-row">
                    <span class="info-label">Tiêu đề:</span>
                    <%= reqObj.getTitle() %>
                </div>

                <% if (reqObj.getDescription() != null && !reqObj.getDescription().isEmpty()) { %>
                <div class="info-row">
                    <span class="info-label">Mô tả:</span>
                    <%= reqObj.getDescription() %>
                </div>
                <% } %>

                <div class="info-row">
                    <span class="info-label">Trạng thái:</span>
                    <%
                        String st = reqObj.getStatus();
                        String badgeClass = "status-new";
                        if ("Đã phê duyệt".equals(st)) badgeClass = "status-approved";
                        if ("Đang xử lý".equals(st))   badgeClass = "status-processing";
                        if ("Hoàn thành".equals(st))   badgeClass = "status-done";
                    %>
                    <span class="badge <%= badgeClass %>"><%= st %></span>
                </div>

                <% if (reqObj.getAssignedStaff() != null) { %>
                <div class="info-row">
                    <span class="info-label">Nhân viên xử lý:</span>
                    <i class="fas fa-user-wrench" style="color:#3498db;"></i>
                    <%= reqObj.getAssignedStaff().getFullName() %>
                </div>
                <% } %>

                <div class="info-row">
                    <span class="info-label">Ngày tạo:</span>
                    <%= reqObj.getCreatedAt() != null ? df.format(reqObj.getCreatedAt()) : "" %>
                </div>

                <h3 style="margin-top: 24px; border-top: 1px solid #eee; padding-top: 16px;">
                    <i class="fas fa-tasks" style="color: var(--primary-color);"></i> Tiến độ xử lý
                </h3>

                <ul class="progress-list">
                    <% if (progressList != null) {
                           for (RequestProgress p : progressList) { %>
                    <li>
                        <strong><%= p.getStatus() %></strong>
                        <% if (p.getNote() != null && !p.getNote().isEmpty()) { %>
                        &ndash; <%= p.getNote() %>
                        <% } %>
                        <div class="date">
                            <i class="fas fa-clock"></i>
                            <%= p.getCreatedAt() != null ? df.format(p.getCreatedAt()) : "" %>
                            &nbsp;&mdash;&nbsp;
                            <i class="fas fa-user-wrench"></i>
                            <%= p.getStaff() != null ? p.getStaff().getFullName() : "" %>
                        </div>
                    </li>
                    <% } } %>
                </ul>

                <% if (progressList == null || progressList.isEmpty()) { %>
                <p style="color:#7f8c8d;">Chưa có cập nhật tiến độ.</p>
                <% } %>

                <% } else { %>
                <p style="color:#7f8c8d;">Không tìm thấy yêu cầu.</p>
                <% } %>

                <div style="margin-top: 24px;">
                    <a href="<%= ctx %>/resident/requests" class="btn btn-primary">
                        <i class="fas fa-arrow-left"></i> Quay lại danh sách
                    </a>
                </div>
            </div>
        </div>
    </div>

</body>

</html>
