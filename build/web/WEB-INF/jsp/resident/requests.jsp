<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="com.chungcu.model.Apartment" %>
<%@ page import="com.chungcu.model.Request" %>
<%@ page import="com.chungcu.model.RequestType" %>
<%@ page import="com.chungcu.model.MoveTimeSlot" %>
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
<html>
<head>
    <meta charset="UTF-8">
    <title>Yêu cầu - Căn hộ</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, sans-serif; margin: 0; background: #ecf0f1; }
        .nav { background: #2980b9; color: white; padding: 10px 20px; }
        .nav a { color: white; text-decoration: none; margin-right: 20px; }
        .container { max-width: 1000px; margin: 30px auto; padding: 0 20px; }
        .card { background: white; padding: 24px; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,0.08); margin-bottom: 20px; }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 10px 12px; text-align: left; border-bottom: 1px solid #ddd; }
        .btn { padding: 8px 14px; border: none; border-radius: 6px; cursor: pointer; text-decoration: none; display: inline-block; font-size: 0.9rem; }
        .btn-primary { background: #2980b9; color: white; }
        .msg { padding: 10px; border-radius: 6px; margin-bottom: 16px; background: #d5f5e3; color: #1e8449; }
        .error { background: #fadbd8; color: #c0392b; padding: 10px; border-radius: 6px; margin-bottom: 16px; }
        .form-group { margin-bottom: 12px; }
        .form-group label { display: block; margin-bottom: 4px; font-weight: 500; }
        .form-group input, .form-group select, .form-group textarea { width: 100%; max-width: 400px; padding: 8px 10px; border: 1px solid #bdc3c7; border-radius: 6px; }
        .form-group textarea { min-height: 80px; }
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
        <% if ("added".equals(msg)) { %>
            <div class="msg">Đã gửi yêu cầu.</div>
        <% } %>
        <% if (error != null && !error.isEmpty()) { %>
            <div class="error"><%= error %></div>
        <% } %>

        <div class="card">
            <h2>Đăng ký yêu cầu</h2>
            <p>Đăng ký sửa chữa, gửi xe, chuyển đồ vào/ra (theo khung giờ quy định).</p>
            <form method="post" action="<%= ctx %>/resident/requests">
                <input type="hidden" name="action" value="add">
                <div class="form-group">
                    <label>Căn hộ *</label>
                    <select name="apartmentId" required>
                        <option value="">-- Chọn căn hộ --</option>
                        <%
                            if (apartments != null) {
                                for (Apartment a : apartments) {
                        %>
                            <option value="<%= a.getId() %>"><%= a.getDisplayName() %></option>
                        <%
                                }
                            }
                        %>
                    </select>
                </div>
                <div class="form-group">
                    <label>Loại yêu cầu *</label>
                    <select name="requestTypeId" required>
                        <option value="">-- Chọn loại --</option>
                        <%
                            if (requestTypes != null) {
                                for (RequestType t : requestTypes) {
                        %>
                            <option value="<%= t.getId() %>"><%= t.getName() %></option>
                        <%
                                }
                            }
                        %>
                    </select>
                </div>
                <div class="form-group">
                    <label>Tiêu đề *</label>
                    <input type="text" name="title" required placeholder="VD: Sửa chữa điều hòa phòng khách">
                </div>
                <div class="form-group">
                    <label>Mô tả</label>
                    <textarea name="description" placeholder="Chi tiết (tùy chọn)"></textarea>
                </div>
                <div class="form-group">
                    <label>Khung giờ chuyển đồ (nếu là chuyển đồ vào/ra)</label>
                    <select name="moveSlotId">
                        <option value="">-- Không áp dụng --</option>
                        <%
                            if (moveSlots != null) {
                                for (MoveTimeSlot s : moveSlots) {
                        %>
                            <option value="<%= s.getId() %>"><%= s.getSlotName() %></option>
                        <%
                                }
                            }
                        %>
                    </select>
                </div>
                <div class="form-group">
                    <label>Ngày dự kiến (yyyy-MM-dd)</label>
                    <input type="date" name="plannedDate">
                </div>
                <button type="submit" class="btn btn-primary">Gửi yêu cầu</button>
            </form>
        </div>

        <div class="card">
            <h2>Danh sách yêu cầu của tôi</h2>
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Căn hộ</th>
                        <th>Loại</th>
                        <th>Tiêu đề</th>
                        <th>Trạng thái</th>
                        <th>Ngày tạo</th>
                        <th></th>
                    </tr>
                </thead>
                <tbody>
                <%
                    if (requests != null) {
                        for (Request r : requests) {
                %>
                        <tr>
                            <td><%= r.getId() %></td>
                            <td><%= r.getApartment() != null ? r.getApartment().getDisplayName() : "" %></td>
                            <td><%= r.getRequestType() != null ? r.getRequestType().getName() : "" %></td>
                            <td><%= r.getTitle() %></td>
                            <td><%= r.getStatus() %></td>
                            <td><%= r.getCreatedAt() != null ? df.format(r.getCreatedAt()) : "" %></td>
                            <td><a href="<%= ctx %>/resident/request-detail?id=<%= r.getId() %>" class="btn btn-primary">Chi tiết</a></td>
                        </tr>
                <%
                        }
                    }
                %>
                </tbody>
            </table>
            <%
                if (requests == null || requests.isEmpty()) {
            %>
                <p style="color:#7f8c8d;">Chưa có yêu cầu nào.</p>
            <%
                }
            %>
        </div>
    </div>
</body>
</html>
