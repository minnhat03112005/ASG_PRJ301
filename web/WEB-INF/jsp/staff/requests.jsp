<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="com.chungcu.model.Request" %>
<%
    String ctx = request.getContextPath();
    String msg = request.getParameter("msg");
    String error = (String) request.getAttribute("error");
    
    // Lấy từ khóa tìm kiếm và trạng thái tab từ URL
    String q = request.getParameter("q"); 
    String currentStatus = request.getParameter("status");
    if (currentStatus == null || currentStatus.isEmpty()) {
        currentStatus = "ALL";
    }

    List<Request> requests = (List<Request>) request.getAttribute("requests");
    SimpleDateFormat df = new SimpleDateFormat("dd/MM/yyyy HH:mm");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Công việc kỹ thuật | Apartment Pro</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap');

        :root {
            --primary: #3b82f6;
            --primary-hover: #2563eb;
            --dark: #1e293b;
            --text-main: #334155;
            --text-muted: #64748b;
            --success: #10b981;
            --danger: #ef4444;
            --bg: #f8fafc;
            --border-color: #e2e8f0;
            --card-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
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
            overflow-y: auto;
        }

        .container {
            padding: 24px 32px;
            max-width: 1400px;
            margin: 0 auto;
            width: 100%;
            box-sizing: border-box;
        }

        /* CARD HEADER & TÌM KIẾM */
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 24px;
            flex-wrap: wrap;
            gap: 16px;
        }

        .page-title {
            margin: 0;
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--dark);
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .page-title i {
            color: var(--primary);
            background: #eff6ff;
            padding: 10px;
            border-radius: 10px;
            font-size: 1.2rem;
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
            box-sizing: border-box;
            outline: none;
            font-size: 0.95rem;
            font-family: 'Inter', sans-serif;
            color: var(--text-main);
        }

        .search-box input:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.15);
        }

        .search-box i {
            position: absolute;
            left: 15px;
            top: 14px;
            color: #999;
        }

        /* CARD CHÍNH */
        .card {
            background: white;
            padding: 24px;
            border-radius: 16px;
            box-shadow: var(--card-shadow);
            border: 1px solid #f1f5f9;
        }

        /* TABS LỌC (STYLE PILL) */
        .filter-tabs {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
            overflow-x: auto;
            padding-bottom: 8px;
        }

        .filter-tabs::-webkit-scrollbar { height: 4px; }
        .filter-tabs::-webkit-scrollbar-thumb { background: #cbd5e1; border-radius: 4px; }

        .filter-tab {
            padding: 8px 18px;
            background: white;
            color: var(--text-muted);
            border: 1px solid var(--border-color);
            font-weight: 600;
            font-size: 0.85rem;
            border-radius: 20px;
            transition: all 0.2s;
            text-decoration: none;
            display: inline-block;
            white-space: nowrap;
        }

        .filter-tab:hover {
            background: #f8fafc;
            color: var(--dark);
            border-color: #cbd5e1;
        }

        .filter-tab.active {
            background: var(--primary);
            color: white;
            border-color: var(--primary);
            box-shadow: 0 4px 6px -1px rgba(59, 130, 246, 0.4);
        }

        /* BẢNG DỮ LIỆU TỐI ƯU */
        .table-responsive {
            overflow-x: auto;
            border-radius: 8px;
            border: 1px solid var(--border-color);
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            padding: 14px 20px;
            background: #f8fafc;
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            border-bottom: 1px solid var(--border-color);
            text-align: left;
            color: var(--text-muted);
            font-weight: 600;
        }

        td {
            padding: 16px 20px;
            border-bottom: 1px solid var(--border-color);
            font-size: 0.9rem;
            vertical-align: middle;
            color: var(--text-main);
        }

        tr:last-child td { border-bottom: none; }
        tr:hover { background-color: #f8fafc; }

        .req-info { display: flex; flex-direction: column; gap: 4px; }
        .req-title { font-weight: 600; color: var(--dark); font-size: 0.95rem; }
        .req-sub { font-size: 0.8rem; color: var(--text-muted); display: flex; align-items: center; gap: 6px; }
        .req-desc { font-size: 0.85rem; color: #94a3b8; max-width: 250px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }

        /* BADGES PASTEL */
        .badge {
            padding: 4px 10px; border-radius: 6px; font-size: 0.75rem; font-weight: 600; display: inline-flex; align-items: center; justify-content: center;
        }
        .st-new        { background: #e0f2fe; color: #0369a1; border: 1px solid #bae6fd; }
        .st-approved   { background: #dcfce7; color: #15803d; border: 1px solid #bbf7d0; } /* Đã giao */
        .st-processing { background: #fef9c3; color: #a16207; border: 1px solid #fef08a; } /* Đang xử lý */
        .st-done       { background: #f3e8ff; color: #6b21a8; border: 1px solid #e9d5ff; } /* Đã hoàn thành */
        .st-other      { background: #f1f5f9; color: #475569; border: 1px solid #e2e8f0; }

        /* FORM CẬP NHẬT GỌN GÀNG */
        .progress-form { 
            display: flex; align-items: center; gap: 8px; flex-wrap: nowrap; 
        }
        
        .progress-form select, .progress-form input[type="text"] {
            padding: 8px 12px; 
            border-radius: 6px; 
            border: 1px solid #cbd5e1; 
            font-size: 0.85rem; 
            outline: none; 
            background: #fff;
            color: var(--text-main);
            font-family: 'Inter', sans-serif;
            transition: all 0.2s;
        }
        
        .progress-form select { min-width: 130px; cursor: pointer; }
        .progress-form input[type="text"] { min-width: 160px; flex: 1; }
        .progress-form select:focus, .progress-form input[type="text"]:focus { 
            border-color: var(--primary); 
            box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1); 
        }

        /* NÚT ACTION TINH GỌN */
        .action-btns {
            display: flex;
            gap: 6px;
        }

        .btn-update, .btn-detail {
            height: 34px;
            border: none; 
            border-radius: 6px; 
            font-weight: 600; 
            font-size: 0.85rem; 
            cursor: pointer; 
            display: flex; align-items: center; justify-content: center;
            transition: all 0.2s;
        }

        .btn-update {
            background: var(--primary); 
            color: white; 
            padding: 0 12px;
            gap: 6px;
        }
        
        .btn-update:hover { background: var(--primary-hover); transform: translateY(-1px); }

        .btn-detail { 
            background: #f1f5f9; 
            color: var(--text-muted); 
            width: 34px; 
            text-decoration: none; 
        }
        
        .btn-detail:hover { background: #e2e8f0; color: var(--dark); }

        /* MESSAGES & EMPTY STATE */
        .alert-box {
            padding: 14px 20px; border-radius: 8px; margin-bottom: 24px; display: flex; align-items: center; gap: 10px; font-weight: 500; font-size: 0.95rem; border: 1px solid transparent;
        }
        .alert-success { background: #f0fdf4; border-color: #bbf7d0; color: #166534; }
        .alert-danger { background: #fef2f2; border-color: #fecaca; color: #991b1b; }

        .empty-state { text-align: center; padding: 60px 20px; }
        .empty-state .icon-bg {
            display: inline-flex; justify-content: center; align-items: center; width: 80px; height: 80px; background: #f1f5f9; border-radius: 50%; margin-bottom: 16px;
        }
        .empty-state i { font-size: 2.5rem; color: #94a3b8; }
        .empty-state h3 { margin: 0 0 8px 0; color: var(--dark); font-size: 1.2rem;}
        .empty-state p { margin: 0; color: var(--text-muted); font-size: 0.95rem;}
    </style>
</head>
<body>

    <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />

    <div class="main-content">
        <jsp:include page="/WEB-INF/jsp/common/header.jsp" />

        <div class="container">
            <% if ("updated".equals(msg)) { %>
            <div class="alert-box alert-success">
                <i class="fas fa-check-circle"></i> Đã cập nhật tiến độ công việc thành công!
            </div>
            <% } %>
            <% if (error != null && !error.isEmpty()) { %>
            <div class="alert-box alert-danger">
                <i class="fas fa-exclamation-triangle"></i> <%= error %>
            </div>
            <% } %>

            <div class="page-header">
                <h2 class="page-title"><i class="fas fa-toolbox"></i> Công việc của tôi</h2>
                
                <div class="header-actions" style="display: flex; gap: 15px; align-items: center;">
                    <form action="<%= ctx %>/staff/requests" method="get" style="display: flex; gap: 10px; align-items: center;">
                        <div class="search-box">
                            <i class="fas fa-search"></i>
                            <input type="text" name="q" value="<%= q != null ? q : "" %>" placeholder="Tìm kiếm P.101, thay đèn...">
                        </div>
                        <input type="hidden" name="status" value="<%= currentStatus %>">
                        <button type="submit" class="btn btn-primary" style="background: var(--primary); color: white; padding: 10px 20px; border: none; border-radius: 8px; cursor: pointer; font-weight: 600;">Tìm kiếm</button>
                    </form>
                </div>
            </div>

            <div class="card">
                <div class="filter-tabs">
                    <% String searchParam = (q != null && !q.isEmpty()) ? "&q=" + q : ""; %>
                    
                    <a href="?status=ALL<%= searchParam %>" class="filter-tab <%= "ALL".equals(currentStatus) ? "active" : "" %>">Tất cả</a>
                    <a href="?status=Đã giao<%= searchParam %>" class="filter-tab <%= "Đã giao".equals(currentStatus) ? "active" : "" %>">Mới nhận</a>
                    <a href="?status=Đang xử lý<%= searchParam %>" class="filter-tab <%= "Đang xử lý".equals(currentStatus) ? "active" : "" %>">Đang xử lý</a>
                    <a href="?status=Đã hoàn thành<%= searchParam %>" class="filter-tab <%= "Đã hoàn thành".equals(currentStatus) ? "active" : "" %>">Đã hoàn thành</a>
                    <a href="?status=Tạm hoãn<%= searchParam %>" class="filter-tab <%= "Tạm hoãn".equals(currentStatus) ? "active" : "" %>">Tạm hoãn</a>
                </div>

                <div class="table-responsive">
                    <table id="reqTable">
                        <thead>
                            <tr>
                                <th>Phòng</th>
                                <th>Chi tiết sự cố</th>
                                <th>Trạng thái</th>
                                <th>Ngày nhận</th>
                                <th>Thao tác kỹ thuật</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (requests != null && !requests.isEmpty()) {
                                   for (Request r : requests) {
                                       String st = r.getStatus();
                                       String stLower = st != null ? st.toLowerCase() : "";
                                       String badgeCls = "st-other";
                                       
                                       if (stLower.contains("mới")) badgeCls = "st-new";
                                       else if (stLower.contains("duyệt") || stLower.contains("giao")) badgeCls = "st-approved";
                                       else if (stLower.contains("xử lý")) badgeCls = "st-processing";
                                       else if (stLower.contains("hoàn thành")) badgeCls = "st-done";
                            %>
                            <tr>
                                <td>
                                    <strong><%= r.getApartment() != null ? r.getApartment().getNumber() : "-" %></strong>
                                </td>
                                <td>
                                    <div class="req-info">
                                        <span class="req-title"><%= r.getTitle() %></span>
                                        <span class="req-sub">
                                            <i class="fas fa-wrench"></i> <%= r.getRequestType() != null ? r.getRequestType().getName() : "Khác" %>
                                        </span>
                                        <% if(r.getDescription() != null && !r.getDescription().isEmpty()) { %>
                                            <span class="req-desc" title="<%= r.getDescription() %>"><i class="fas fa-info-circle"></i> <%= r.getDescription() %></span>
                                        <% } %>
                                    </div>
                                </td>
                                <td><span class="badge <%= badgeCls %>"><%= st != null ? st : "Không rõ" %></span></td>
                                <td><span style="color: var(--text-muted); font-size: 0.85rem;"><%= r.getCreatedAt() != null ? df.format(r.getCreatedAt()) : "-" %></span></td>
                                <td>
                                    <form action="<%= ctx %>/staff/requests" method="post" class="progress-form">
                                        <input type="hidden" name="action" value="progress">
                                        <input type="hidden" name="id" value="<%= r.getId() %>">
                                        
                                        <select name="status">
                                            <option value="Đang xử lý" <%= "Đang xử lý".equals(st) ? "selected" : "" %>>Đang xử lý</option>
                                            <option value="Đã hoàn thành" <%= "Đã hoàn thành".equals(st) ? "selected" : "" %>>Đã hoàn thành</option>
                                            <option value="Tạm hoãn" <%= "Tạm hoãn".equals(st) ? "selected" : "" %>>Tạm hoãn</option>
                                        </select>
                                        
                                        <input type="text" name="note" placeholder="Nhập vật tư / Ghi chú...">
                                        
                                        <div class="action-btns">
                                            <button type="submit" class="btn-update" title="Lưu cập nhật"><i class="fas fa-check"></i> Lưu</button>
                                            <a href="<%= ctx %>/staff/request-detail?id=<%= r.getId() %>" class="btn-detail" title="Xem lịch sử"><i class="fas fa-history"></i></a>
                                        </div>
                                    </form>
                                </td>
                            </tr>
                            <% } } else { %>
                            <tr>
                                <td colspan="5">
                                    <div class="empty-state">
                                        <div class="icon-bg"><i class="fas fa-mug-hot"></i></div>
                                        <h3>Không có công việc nào!</h3>
                                        <p>Tuyệt vời, hiện tại bạn không có sự cố nào cần xử lý trong mục này.</p>
                                    </div>
                                </td>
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
        // JS Phân trang giữ nguyên
        window.addEventListener('DOMContentLoaded', function() {
            if (typeof initPagination === 'function') initPagination();
        });
    </script>
</body>
</html>