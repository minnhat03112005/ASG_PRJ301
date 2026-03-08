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
<html>
<head>
    <meta charset="UTF-8">
    <title>Chi tiết yêu cầu</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, sans-serif; margin: 0; background: #ecf0f1; }
        .nav { background: #2980b9; color: white; padding: 10px 20px; }
        .nav a { color: white; text-decoration: none; margin-right: 20px; }
        .container { max-width: 700px; margin: 30px auto; padding: 0 20px; }
        .card { background: white; padding: 24px; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,0.08); margin-bottom: 20px; }
        .row { margin-bottom: 12px; }
        .label { font-weight: 600; color: #34495e; }
        .progress-list { list-style: none; padding: 0; margin: 0; }
        .progress-list li { padding: 10px 12px; border-left: 4px solid #2980b9; background: #f8f9fa; margin-bottom: 8px; border-radius: 0 6px 6px 0; }
        .progress-list li .date { font-size: 0.85rem; color: #7f8c8d; }
    </style>
</head>
<body>
    <jsp:include page="../common/header.jsp"/>
    <div class="nav">
        <a href="<%= ctx %>/resident/bills">Phí dịch vụ</a>
        <a href="<%= ctx %>/resident/requests">Yêu cầu</a>
        <a href="<%= ctx %>/resident/apartments">Căn hộ &amp; thành viên</a>
    </div>
    <div class="container">
        <div class="card">
            <%
                if (reqObj != null) {
            %>
            <h2>Yêu cầu #<%= reqObj.getId() %></h2>
            <div class="row"><span class="label">Căn hộ:</span>
                <%= reqObj.getApartment() != null ? reqObj.getApartment().getDisplayName() : "" %>
            </div>
            <div class="row"><span class="label">Loại:</span>
                <%= reqObj.getRequestType() != null ? reqObj.getRequestType().getName() : "" %>
            </div>
            <div class="row"><span class="label">Tiêu đề:</span> <%= reqObj.getTitle() %></div>
            <%
                if (reqObj.getDescription() != null && !reqObj.getDescription().isEmpty()) {
            %>
                <div class="row"><span class="label">Mô tả:</span> <%= reqObj.getDescription() %></div>
            <%
                }
            %>
            <div class="row"><span class="label">Trạng thái:</span> <%= reqObj.getStatus() %></div>
            <%
                if (reqObj.getAssignedStaff() != null) {
            %>
                <div class="row"><span class="label">Nhân viên xử lý:</span>
                    <%= reqObj.getAssignedStaff().getFullName() %>
                </div>
            <%
                }
            %>
            <div class="row"><span class="label">Ngày tạo:</span>
                <%= reqObj.getCreatedAt() != null ? df.format(reqObj.getCreatedAt()) : "" %>
            </div>

            <h3 style="margin-top:24px;">Tiến độ xử lý</h3>
            <ul class="progress-list">
                <%
                    if (progressList != null) {
                        for (RequestProgress p : progressList) {
                %>
                    <li>
                        <strong><%= p.getStatus() %></strong>
                        <%
                            if (p.getNote() != null && !p.getNote().isEmpty()) {
                        %>
                            – <%= p.getNote() %>
                        <%
                            }
                        %>
                        <div class="date">
                            <%= p.getCreatedAt() != null ? df.format(p.getCreatedAt()) : "" %>
                            - <%= p.getStaff() != null ? p.getStaff().getFullName() : "" %>
                        </div>
                    </li>
                <%
                        }
                    }
                %>
            </ul>
            <%
                if (progressList == null || progressList.isEmpty()) {
            %>
                <p style="color:#7f8c8d;">Chưa có cập nhật tiến độ.</p>
            <%
                }
            %>
            <%
                } else {
            %>
                <p style="color:#7f8c8d;">Không tìm thấy yêu cầu.</p>
            <%
                }
            %>
            <p style="margin-top:20px;"><a href="<%= ctx %>/resident/requests" class="btn btn-primary" style="padding:8px 14px;background:#2980b9;color:white;text-decoration:none;border-radius:6px;">Quay lại danh sách</a></p>
        </div>
    </div>
</body>
</html>
