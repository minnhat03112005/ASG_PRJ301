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
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap');

        :root {
            --primary: #10b981; --dark: #1e293b; --text-main: #334155; --text-muted: #64748b; --success: #10b981; --warning: #f59e0b; --bg: #f8fafc; --border-color: #e2e8f0; --card-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
        }

        body { font-family: 'Inter', sans-serif; margin: 0; display: flex; background: var(--bg); min-height: 100vh; color: var(--text-main); }
        .main-content { flex-grow: 1; display: flex; flex-direction: column; overflow-y: auto; }
        .container { padding: 32px; max-width: 1200px; margin: 0 auto; width: 100%; box-sizing: border-box; }

        .page-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 24px; }
        .page-title { margin: 0; font-size: 1.5rem; font-weight: 700; color: var(--dark); display: flex; align-items: center; gap: 12px; }
        .page-title i { color: var(--primary); background: #ecfdf5; padding: 10px; border-radius: 10px; font-size: 1.2rem; }

        .btn-back { display: inline-flex; align-items: center; gap: 8px; text-decoration: none; color: var(--text-muted); background: white; padding: 10px 18px; border-radius: 8px; border: 1px solid var(--border-color); font-weight: 600; font-size: 0.9rem; transition: all 0.2s; }
        .btn-back:hover { background: #f1f5f9; color: var(--dark); border-color: #cbd5e1; transform: translateX(-3px); }

        .grid-layout { display: grid; grid-template-columns: 2fr 1fr; gap: 24px; align-items: start; }
        .card { background: white; padding: 24px; border-radius: 16px; box-shadow: var(--card-shadow); border: 1px solid #f1f5f9; margin-bottom: 24px; }
        .card-title { margin: 0 0 20px 0; font-size: 1.1rem; font-weight: 700; color: var(--dark); display: flex; align-items: center; gap: 10px; padding-bottom: 12px; border-bottom: 1px solid var(--border-color); }

        /* THÔNG TIN CHUNG */
        .info-grid { display: grid; grid-template-columns: repeat(2, 1fr); gap: 20px; }
        .info-item { display: flex; flex-direction: column; gap: 4px; }
        .info-label { font-size: 0.8rem; color: var(--text-muted); text-transform: uppercase; letter-spacing: 0.05em; font-weight: 600; }
        .info-value { font-size: 0.95rem; color: var(--text-main); font-weight: 500; display: flex; align-items: center; gap: 8px; }
        .info-value i { color: #94a3b8; width: 16px; text-align: center; }

        .req-title { font-size: 1.25rem; font-weight: 700; color: var(--dark); margin-bottom: 8px;}
        .req-desc { background: #f8fafc; padding: 16px; border-radius: 8px; border: 1px solid var(--border-color); font-size: 0.95rem; color: #475569; line-height: 1.6; margin-top: 10px; font-style: italic; }

        .badge { padding: 4px 10px; border-radius: 6px; font-size: 0.75rem; font-weight: 600; display: inline-flex; align-items: center; justify-content: center; text-transform: uppercase;}
        .st-new        { background: #e0f2fe; color: #0369a1; border: 1px solid #bae6fd; }
        .st-approved   { background: #dcfce7; color: #15803d; border: 1px solid #bbf7d0; }
        .st-processing { background: #fef9c3; color: #a16207; border: 1px solid #fef08a; }
        .st-done       { background: #f3e8ff; color: #6b21a8; border: 1px solid #e9d5ff; }

        /* TIMELINE (LỊCH SỬ) */
        .timeline { position: relative; padding: 10px 0 10px 10px; }
        .timeline::before { content: ''; position: absolute; top: 12px; left: 18px; width: 2px; height: calc(100% - 24px); background: #e2e8f0; }
        .timeline-item { position: relative; margin-bottom: 24px; display: flex; gap: 16px; align-items: start; }
        .timeline-item:last-child { margin-bottom: 0; }
        .timeline-dot { position: relative; z-index: 1; margin-top: 4px; }
        .timeline-dot-inner { width: 14px; height: 14px; background: white; border: 3px solid var(--primary); border-radius: 50%; box-shadow: 0 0 0 4px #fff; }
        
        .timeline-content { flex: 1; background: #fff; border: 1px solid var(--border-color); padding: 14px 18px; border-radius: 10px; position: relative; box-shadow: 0 1px 2px 0 rgba(0, 0, 0, 0.05);}
        .timeline-content::after { content: ''; position: absolute; top: 8px; left: -6px; width: 10px; height: 10px; background: white; border-left: 1px solid var(--border-color); border-bottom: 1px solid var(--border-color); transform: rotate(45deg); }
        
        .tl-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 6px; }
        .tl-status { font-weight: 700; font-size: 0.9rem; color: var(--dark); }
        .tl-time { font-size: 0.8rem; color: var(--text-muted); font-weight: 500; }
        .tl-note { font-size: 0.9rem; color: var(--text-main); margin-bottom: 8px; font-style: italic; }
        .tl-staff { font-size: 0.8rem; color: var(--text-muted); display: flex; align-items: center; gap: 5px; }
    </style>
</head>

<body>

    <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />

    <div class="main-content">
        <jsp:include page="/WEB-INF/jsp/common/header.jsp" />

        <div class="container">
            <div class="page-header">
                <h2 class="page-title"><i class="fas fa-file-invoice"></i> Chi tiết yêu cầu #<%= reqObj != null ? reqObj.getId() : "" %></h2>
                <a href="<%= ctx %>/resident/requests" class="btn-back">
                    <i class="fas fa-arrow-left"></i> Quay lại
                </a>
            </div>

            <% if (reqObj != null) { 
                String st = reqObj.getStatus();
                String badgeClass = "st-new";
                if ("Đã phê duyệt".equals(st) || (st != null && st.contains("giao"))) badgeClass = "st-approved";
                else if ("Đang xử lý".equals(st)) badgeClass = "st-processing";
                else if ("Hoàn thành".equals(st)) badgeClass = "st-done";
            %>
            <div class="grid-layout">
                <div class="main-info">
                    <div class="card">
                        <h3 class="card-title"><i class="fas fa-align-left"></i> Nội dung yêu cầu</h3>
                        <div class="req-title"><%= reqObj.getTitle() %></div>
                        <div class="info-value" style="color: var(--text-muted); font-size: 0.9rem; margin-bottom: 10px;">
                            <i class="fas fa-tag"></i> Phân loại: <%= reqObj.getRequestType() != null ? reqObj.getRequestType().getName() : "Khác" %>
                        </div>
                        
                        <% if (reqObj.getDescription() != null && !reqObj.getDescription().isEmpty()) { %>
                        <div class="req-desc">
                            <i class="fas fa-quote-left" style="color: #cbd5e1; margin-right: 5px;"></i>
                            <%= reqObj.getDescription() %>
                        </div>
                        <% } %>
                    </div>

                    <div class="card">
                        <h3 class="card-title"><i class="fas fa-history"></i> Nhật ký xử lý</h3>
                        
                        <% if (progressList != null && !progressList.isEmpty()) { %>
                        <div class="timeline">
                            <% for (RequestProgress p : progressList) { %>
                            <div class="timeline-item">
                                <div class="timeline-dot"><div class="timeline-dot-inner"></div></div>
                                <div class="timeline-content">
                                    <div class="tl-header">
                                        <span class="tl-status"><%= p.getStatus() %></span>
                                        <span class="tl-time"><i class="fas fa-clock"></i> <%= p.getCreatedAt() != null ? df.format(p.getCreatedAt()) : "" %></span>
                                    </div>
                                    <% if (p.getNote() != null && !p.getNote().isEmpty()) { %>
                                        <p class="tl-note">"<%= p.getNote() %>"</p>
                                    <% } %>
                                    <% if (p.getStaff() != null) { %>
                                    <div class="tl-staff">
                                        <i class="fas fa-user-wrench"></i>
                                        Cập nhật bởi kỹ thuật: <%= p.getStaff().getFullName() %>
                                    </div>
                                    <% } %>
                                </div>
                            </div>
                            <% } %>
                        </div>
                        <% } else { %>
                            <div style="text-align: center; padding: 20px; color: #94a3b8;">
                                <i class="fas fa-hourglass-half" style="font-size: 2rem; color: #e2e8f0; margin-bottom: 10px; display: block;"></i>
                                Đang chờ Ban quản lý tiếp nhận và xử lý.
                            </div>
                        <% } %>
                    </div>
                </div>

                <div class="card sidebar-info">
                    <h3 class="card-title"><i class="fas fa-info-circle"></i> Trạng thái chung</h3>
                    <div class="info-grid">
                        <div class="info-item" style="grid-column: span 2;">
                            <span class="info-label">Trạng thái hiện tại</span>
                            <span class="info-value"><span class="badge <%= badgeClass %>"><%= st != null ? st : "Mới" %></span></span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Căn hộ</span>
                            <span class="info-value"><i class="fas fa-building"></i> P.<%= reqObj.getApartment() != null ? reqObj.getApartment().getNumber() : "-" %></span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Ngày tạo</span>
                            <span class="info-value"><i class="fas fa-calendar-alt"></i> <%= reqObj.getCreatedAt() != null ? df.format(reqObj.getCreatedAt()).substring(0, 10) : "-" %></span>
                        </div>
                        
                        <% if (reqObj.getAssignedStaff() != null) { %>
                        <div class="info-item" style="grid-column: span 2; margin-top: 10px; padding-top: 15px; border-top: 1px dashed var(--border-color);">
                            <span class="info-label">Kỹ thuật viên phụ trách</span>
                            <span class="info-value" style="color: var(--primary); font-weight: 600;">
                                <i class="fas fa-user-check"></i> <%= reqObj.getAssignedStaff().getFullName() %>
                            </span>
                        </div>
                        <% } %>
                    </div>
                </div>
            </div>
            <% } else { %>
                <div class="alert-box alert-danger">Không tìm thấy dữ liệu yêu cầu này.</div>
            <% } %>
        </div>
    </div>

</body>
</html>