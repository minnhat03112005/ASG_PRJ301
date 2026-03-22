<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, java.text.SimpleDateFormat, java.text.NumberFormat, java.util.Locale" %>
<%@ page import="com.chungcu.model.*" %>
<%
    String ctx = request.getContextPath();
    User user = (User) session.getAttribute("currentUser");
    
    // Giả sử Servlet truyền các thông số này sang (Bạn có thể điều chỉnh tên biến cho khớp với Java của bạn)
    Integer unpaidCount = (Integer) request.getAttribute("unpaidCount");
    Long unpaidTotal = (Long) request.getAttribute("unpaidTotal");
    Integer processingRequests = (Integer) request.getAttribute("processingRequests");
    
    List<Announcement> recentAnnouncements = (List<Announcement>) request.getAttribute("recentAnnouncements");
    List<Request> recentRequests = (List<Request>) request.getAttribute("recentRequests");
    
    SimpleDateFormat df = new SimpleDateFormat("dd/MM/yyyy");
    NumberFormat nf = NumberFormat.getInstance(new Locale("vi", "VN"));
    
    // Xử lý null để tránh lỗi giao diện
    if (unpaidCount == null) unpaidCount = 0;
    if (unpaidTotal == null) unpaidTotal = 0L;
    if (processingRequests == null) processingRequests = 0;
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Trang Chủ | Apartment Pro</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap');

        :root {
            --primary: #4f46e5;
            --primary-hover: #4338ca;
            --dark: #1e293b;
            --text-main: #334155;
            --text-muted: #64748b;
            --bg: #f8fafc;
            --border-color: #e2e8f0;
            --card-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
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

        /* BANNER CHÀO MỪNG */
        .welcome-banner {
            background: linear-gradient(135deg, #4f46e5 0%, #312e81 100%);
            border-radius: 20px;
            padding: 35px 40px;
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            box-shadow: 0 10px 25px -5px rgba(79, 70, 229, 0.4);
            position: relative;
            overflow: hidden;
        }

        .welcome-text h1 { margin: 0 0 10px 0; font-size: 1.8rem; font-weight: 700; }
        .welcome-text p { margin: 0; font-size: 1rem; opacity: 0.9; line-height: 1.5; }
        .welcome-icon { font-size: 6rem; opacity: 0.1; position: absolute; right: 40px; top: 50%; transform: translateY(-50%); }

        /* QUICK STATS */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 25px;
            margin-bottom: 30px;
        }

        .stat-card {
            background: white;
            border-radius: 16px;
            padding: 25px;
            display: flex;
            align-items: center;
            gap: 20px;
            box-shadow: var(--card-shadow);
            border: 1px solid var(--border-color);
            transition: transform 0.3s ease;
        }
        .stat-card:hover { transform: translateY(-5px); }

        .stat-icon {
            width: 65px;
            height: 65px;
            border-radius: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.8rem;
        }
        .icon-bill { background: #fef2f2; color: #ef4444; }
        .icon-req { background: #fffbeb; color: #d97706; }
        .icon-msg { background: #e0f2fe; color: #0284c7; }

        .stat-info .label { color: var(--text-muted); font-size: 0.9rem; font-weight: 600; margin-bottom: 5px; display: block; }
        .stat-info .value { color: var(--dark); font-size: 1.4rem; font-weight: 700; }

        /* MAIN LAYOUT: 2 CỘT */
        .content-grid {
            display: grid;
            grid-template-columns: 1fr;
            gap: 30px;
        }

        .card {
            background: white;
            border-radius: 16px;
            padding: 25px;
            box-shadow: var(--card-shadow);
            border: 1px solid var(--border-color);
        }

        .card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 1px solid var(--border-color);
        }

        .card-header h3 { margin: 0; font-size: 1.1rem; color: var(--dark); display: flex; align-items: center; gap: 10px; }
        .view-all { color: var(--primary); text-decoration: none; font-size: 0.85rem; font-weight: 600; }
        .view-all:hover { text-decoration: underline; }

        /* LIST ITEMS */
        .list-item {
            padding: 15px 0;
            border-bottom: 1px dashed var(--border-color);
            display: flex;
            gap: 15px;
        }
        .list-item:last-child { border-bottom: none; padding-bottom: 0; }

        .item-icon {
            width: 45px; height: 45px; border-radius: 10px; background: #f1f5f9;
            display: flex; align-items: center; justify-content: center; color: var(--text-muted); flex-shrink: 0;
        }

        .item-content h4 { margin: 0 0 5px 0; font-size: 0.95rem; color: var(--dark); }
        .item-content p { margin: 0; font-size: 0.85rem; color: var(--text-muted); display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; }
        .item-meta { font-size: 0.75rem; color: #94a3b8; margin-top: 8px; display: flex; align-items: center; gap: 5px; }

        /* Status Badge for Requests */
        .badge { padding: 4px 10px; border-radius: 12px; font-size: 0.7rem; font-weight: 700; }
        .st-processing { background: #fef9c3; color: #a16207; }
        .st-done { background: #dcfce7; color: #16a34a; }
        .st-new { background: #e0f2fe; color: #0284c7; }

        @media (max-width: 992px) {
            .content-grid { grid-template-columns: 1fr; }
        }
    </style>
</head>

<body>
    <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />

    <div class="main-content">
        <jsp:include page="/WEB-INF/jsp/common/header.jsp" />

        <div class="container">

            <div class="stats-grid">
                <div class="stat-card">
                    <div class="stat-icon icon-bill"><i class="fas fa-file-invoice-dollar"></i></div>
                    <div class="stat-info">
                        <span class="label">Nợ phí chưa đóng (<%= unpaidCount %>)</span>
                        <span class="value"><%= unpaidTotal > 0 ? nf.format(unpaidTotal) + " đ" : "0 đ" %></span>
                    </div>
                </div>

                <div class="stat-card">
                    <div class="stat-icon icon-req"><i class="fas fa-tools"></i></div>
                    <div class="stat-info">
                        <span class="label">Yêu cầu đang xử lý</span>
                        <span class="value"><%= processingRequests %> <span style="font-size:0.9rem; font-weight:500; color:var(--text-muted)">yêu cầu</span></span>
                    </div>
                </div>

                <div class="stat-card">
                    <div class="stat-icon icon-msg"><i class="fas fa-shield-alt"></i></div>
                    <div class="stat-info">
                        <span class="label">Trạng thái an ninh</span>
                        <span class="value" style="color: #059669;">Bình thường</span>
                    </div>
                </div>
            </div>

            <div class="content-grid">

                <div class="card">
                    <div class="card-header">
                        <h3><i class="fas fa-clipboard-list" style="color: var(--primary);"></i> Cập nhật Yêu cầu</h3>
                        <a href="<%= ctx %>/resident/requests" class="view-all">Xem tất cả <i class="fas fa-chevron-right" style="font-size:0.7rem;"></i></a>
                    </div>
                    
                    <div class="list-body">
                        <% if (recentRequests != null && !recentRequests.isEmpty()) {
                               for (Request r : recentRequests) { 
                                   String st = r.getStatus();
                                   String badgeClass = "st-new";
                                   if ("Đang xử lý".equals(st)) badgeClass = "st-processing";
                                   if ("Hoàn thành".equals(st)) badgeClass = "st-done";
                        %>
                        <div class="list-item">
                            <div class="item-icon" style="background: white; border: 1px solid var(--border-color);"><i class="fas fa-wrench" style="color:var(--text-muted)"></i></div>
                            <div class="item-content" style="width: 100%;">
                                <div style="display:flex; justify-content: space-between; align-items:flex-start;">
                                    <h4><%= r.getTitle() %></h4>
                                    <span class="badge <%= badgeClass %>"><%= st %></span>
                                </div>
                                <div class="item-meta"><i class="far fa-calendar-alt"></i> Ngày tạo: <%= df.format(r.getCreatedAt()) %></div>
                            </div>
                        </div>
                        <% } } else { %>
                        <div style="text-align: center; padding: 30px; color: var(--text-muted);">
                            <p>Bạn chưa có yêu cầu nào gần đây.</p>
                        </div>
                        <% } %>
                    </div>
                </div>

            </div>
        </div>
    </div>
</body>
</html>