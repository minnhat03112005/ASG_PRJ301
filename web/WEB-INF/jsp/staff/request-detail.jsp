<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="com.chungcu.model.Request" %>
<%@ page import="com.chungcu.model.RequestProgress" %>
<%
    String ctx = request.getContextPath();
    Request r = (Request) request.getAttribute("request");
    List<RequestProgress> history = (List<RequestProgress>) request.getAttribute("history");
    SimpleDateFormat df = new SimpleDateFormat("dd/MM/yyyy HH:mm");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chi tiết sự cố & Lịch sử | Apartment Pro</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap');

        :root {
            --primary: #3b82f6; --dark: #1e293b; --text-main: #334155; --text-muted: #64748b; --success: #10b981; --warning: #f39c12; --danger: #ef4444; --bg: #f8fafc; --border-color: #e2e8f0; --card-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
        }

        body { font-family: 'Inter', sans-serif; margin: 0; display: flex; background: var(--bg); min-height: 100vh; color: var(--text-main); }
        .main-content { flex-grow: 1; display: flex; flex-direction: column; overflow-y: auto; }
        .container { padding: 32px; max-width: 1200px; margin: 0 auto; width: 100%; box-sizing: border-box; }

        .page-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 24px; gap: 16px; }
        .page-title { margin: 0; font-size: 1.5rem; font-weight: 700; color: var(--dark); display: flex; align-items: center; gap: 12px; }
        .page-title i { color: var(--primary); background: #eff6ff; padding: 10px; border-radius: 10px; font-size: 1.2rem; }

        .btn-back { display: inline-flex; align-items: center; gap: 8px; text-decoration: none; color: var(--text-muted); background: white; padding: 10px 18px; border-radius: 8px; border: 1px solid var(--border-color); font-weight: 600; font-size: 0.9rem; transition: all 0.2s; }
        .btn-back:hover { background: #f1f5f9; color: var(--dark); border-color: #cbd5e1; transform: translateX(-3px); }

        .grid-layout { display: grid; grid-template-columns: 2fr 1fr; gap: 24px; align-items: start; }
        .card { background: white; padding: 24px; border-radius: 16px; box-shadow: var(--card-shadow); border: 1px solid #f1f5f9; margin-bottom: 24px; }
        .card-title { margin: 0 0 20px 0; font-size: 1.1rem; font-weight: 700; color: var(--dark); display: flex; align-items: center; gap: 10px; padding-bottom: 12px; border-bottom: 1px solid var(--border-color); }

        /* THÔNG TIN CHÍNH */
        .info-grid { display: grid; grid-template-columns: repeat(2, 1fr); gap: 20px; }
        .info-item { display: flex; flex-direction: column; gap: 4px; }
        .info-label { font-size: 0.8rem; color: var(--text-muted); text-transform: uppercase; letter-spacing: 0.05em; font-weight: 600; }
        .info-value { font-size: 0.95rem; color: var(--text-main); font-weight: 500; display: flex; align-items: center; gap: 8px; }
        .info-value i { color: #94a3b8; width: 16px; text-align: center; }

        .problem-detail { display: flex; flex-direction: column; gap: 10px; }
        .req-title { font-size: 1.2rem; font-weight: 700; color: var(--dark); }
        .req-sub { font-size: 0.9rem; color: var(--text-muted); display: flex; align-items: center; gap: 6px; }
        .req-sub i { color: var(--primary); }
        .req-desc { background: #f8fafc; padding: 16px; border-radius: 8px; border: 1px solid var(--border-color); font-size: 0.95rem; color: #475569; line-height: 1.6; margin-top: 10px; font-style: italic; }

        .badge { padding: 4px 10px; border-radius: 6px; font-size: 0.75rem; font-weight: 600; display: inline-flex; align-items: center; justify-content: center; text-transform: uppercase; letter-spacing: 0.03em;}
        .st-approved   { background: #dcfce7; color: #15803d; border: 1px solid #bbf7d0; } /* Đã giao */
        .st-processing { background: #fef9c3; color: #a16207; border: 1px solid #fef08a; } /* Đang xử lý */
        .st-done       { background: #f3e8ff; color: #6b21a8; border: 1px solid #e9d5ff; } /* Đã hoàn thành */
        .st-other      { background: #f1f5f9; color: #475569; border: 1px solid #e2e8f0; }

        /* TIMELINE (LỊCH SỬ) */
        .timeline { position: relative; padding: 10px 0 10px 10px; }
        .timeline::before { content: ''; position: absolute; top: 12px; left: 18px; width: 2px; height: calc(100% - 24px); background: #e2e8f0; }

        .timeline-item { position: relative; margin-bottom: 24px; display: flex; gap: 16px; align-items: start; }
        .timeline-item:last-child { margin-bottom: 0; }
        .timeline-dot { position: relative; z-index: 1; margin-top: 4px; }
        .timeline-dot-inner { width: 14px; height: 14px; background: white; border: 3px solid #cbd5e1; border-radius: 50%; box-shadow: 0 0 0 4px #fff; }

        /* Chọn màu cho dot dựa trên trạng thái */
        .tl-approving .timeline-dot-inner { border-color: var(--success); }
        .tl-processing .timeline-dot-inner { border-color: var(--warning); }
        .tl-done .timeline-dot-inner { border-color: var(--primary); }

        .timeline-content { flex: 1; background: #fff; border: 1px solid var(--border-color); padding: 14px 18px; border-radius: 10px; position: relative; box-shadow: 0 1px 2px 0 rgba(0, 0, 0, 0.05);}
        .timeline-content::after { content: ''; position: absolute; top: 8px; left: -6px; width: 10px; height: 10px; background: white; border-left: 1px solid var(--border-color); border-bottom: 1px solid var(--border-color); transform: rotate(45deg); }

        .tl-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 6px; }
        .tl-status { font-weight: 700; font-size: 0.9rem; color: var(--dark); text-transform: uppercase; letter-spacing: 0.03em; }
        .tl-approving .tl-status { color: var(--success); }
        .tl-processing .tl-status { color: var(--warning); }
        .tl-done .tl-status { color: var(--primary); }
        .tl-time { font-size: 0.8rem; color: var(--text-muted); font-weight: 500; }

        .tl-note { font-size: 0.9rem; color: var(--text-main); margin-bottom: 8px; font-style: italic; }
        .tl-note:empty { display: none; }
        .tl-staff { font-size: 0.8rem; color: var(--text-muted); display: flex; align-items: center; gap: 5px; }
        .tl-staff i { color: #cbd5e1; }
    </style>
</head>
<body>

    <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />

    <div class="main-content">
        <jsp:include page="/WEB-INF/jsp/common/header.jsp" />

        <div class="container">
            <div class="page-header">
                <h2 class="page-title"><i class="fas fa-eye"></i> Chi tiết công việc và Lịch sử</h2>
                <a href="<%= ctx %>/staff/requests" class="btn-back">
                    <i class="fas fa-arrow-left"></i> Quay lại danh sách
                </a>
            </div>

            <% if (r != null) { 
                String st = r.getStatus();
                String stLower = st != null ? st.toLowerCase() : "";
                String badgeCls = "st-other";
                
                if (stLower.contains("duyệt") || stLower.contains("giao")) badgeCls = "st-approved";
                else if (stLower.contains("xử lý")) badgeCls = "st-processing";
                else if (stLower.contains("hoàn thành")) badgeCls = "st-done";
            %>
            <div class="grid-layout">
                <div class="main-info">
                    <div class="card">
                        <div class="problem-detail">
                            <span class="req-sub">
                                <i class="fas fa-wrench"></i> <%= r.getRequestType() != null ? r.getRequestType().getName() : "Khác" %>
                            </span>
                            <h1 class="req-title"><%= r.getTitle() %></h1>
                            <% if(r.getDescription() != null && !r.getDescription().isEmpty()) { %>
                                <div class="req-desc">
                                    <i class="fas fa-quote-left" style="color: #cbd5e1; margin-right: 5px;"></i>
                                    <%= r.getDescription() %>
                                </div>
                            <% } %>
                        </div>
                    </div>

                    <div class="card">
                        <h3 class="card-title"><i class="fas fa-history"></i> Lịch sử xử lý công việc (Cũ nhất lên đầu)</h3>
                        
                        <% if (history != null && !history.isEmpty()) { %>
                        <div class="timeline">
                            <% 
                               // Bạn có thể đảo ngược danh sách history nếu muốn mới nhất lên đầu,
                               // ở đây mình đang giữ nguyên để cũ nhất lên đầu (chuẩn timeline lịch sử).
                               for (RequestProgress p : history) {
                                    String ps = p.getStatus();
                                    String psLower = ps != null ? ps.toLowerCase() : "";
                                    String tlCls = "tl-other";
                                    
                                    if (psLower.contains("giao")) tlCls = "tl-approving";
                                    else if (psLower.contains("xử lý")) tlCls = "tl-processing";
                                    else if (psLower.contains("hoàn thành")) tlCls = "tl-done";
                            %>
                            <div class="timeline-item <%= tlCls %>">
                                <div class="timeline-dot">
                                    <div class="timeline-dot-inner"></div>
                                </div>
                                <div class="timeline-content">
                                    <div class="tl-header">
                                        <span class="tl-status"><%= p.getStatus() %></span>
                                        <span class="tl-time"><%= p.getCreatedAt() != null ? df.format(p.getCreatedAt()) : "-" %></span>
                                    </div>
                                    <p class="tl-note"><%= (p.getNote() != null && !p.getNote().isEmpty()) ? p.getNote() : "" %></p>
                                    <div class="tl-staff">
                                        <i class="fas fa-user-circle"></i>
                                        <span>Cập nhật bởi kỹ thuật: <%= p.getStaff() != null ? p.getStaff().getFullName() : "Không rõ" %></span>
                                    </div>
                                </div>
                            </div>
                            <% } %>
                        </div>
                        <% } else { %>
                            <div class="empty-state">
                                <i class="fas fa-comment-dots" style="color: #dee2e6; font-size: 2rem; display: block; margin-bottom: 10px;"></i>
                                <p style="color: var(--text-muted); font-size: 0.9rem;">Yêu cầu này mới được tạo và chưa có nhật ký xử lý nào.</p>
                            </div>
                        <% } %>
                    </div>
                </div>

                <div class="card sidebar-info">
                    <h3 class="card-title"><i class="fas fa-info-circle"></i> Thông tin chung</h3>
                    <div class="info-grid">
                        <div class="info-item" style="grid-column: span 2;">
                            <span class="info-label">Trạng thái hiện tại</span>
                            <span class="info-value"><span class="badge <%= badgeCls %>"><%= st != null ? st : "Không rõ" %></span></span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Phòng sự cố</span>
                            <span class="info-value"><i class="fas fa-building"></i> Phòng <%= r.getApartment() != null ? r.getApartment().getNumber() : "-" %></span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Người gửi yêu cầu</span>
                            <span class="info-value"><i class="fas fa-user-circle"></i> <%= r.getCreatedBy() != null ? r.getCreatedBy().getFullName() : "-" %></span>
                        </div>
                        <div class="info-item" style="grid-column: span 2;">
                            <span class="info-label">Ngày tạo yêu cầu</span>
                            <span class="info-value"><i class="fas fa-calendar-alt"></i> <%= r.getCreatedAt() != null ? df.format(r.getCreatedAt()) : "-" %></span>
                        </div>
                    </div>
                </div>
            </div>
            <% } else { %>
                <div class="alert-box alert-danger"><i class="fas fa-exclamation-triangle"></i> Không tìm thấy yêu cầu này.</div>
            <% } %>
        </div>
    </div>

</body>
</html>