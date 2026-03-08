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
<html>
<head>
    <meta charset="UTF-8">
    <title>Yêu cầu được giao - Nhân viên</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, sans-serif; margin: 0; background: #ecf0f1; }
        .nav { background: #8e44ad; color: white; padding: 10px 20px; }
        .nav a { color: white; text-decoration: none; margin-right: 20px; }
        .container { max-width: 1000px; margin: 30px auto; padding: 0 20px; }
        .card { background: white; padding: 24px; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,0.08); margin-bottom: 20px; }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 10px 12px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background: #8e44ad; color: white; }
        .btn { padding: 6px 12px; border: none; border-radius: 6px; cursor: pointer; font-size: 0.85rem; }
        .btn-primary { background: #2980b9; color: white; }
        .msg { padding: 10px; border-radius: 6px; margin-bottom: 16px; background: #d5f5e3; color: #1e8449; }
        .error { background: #fadbd8; color: #c0392b; padding: 10px; border-radius: 6px; margin-bottom: 16px; }
        .progress-form { margin-top: 8px; }
        .progress-form input, .progress-form select { padding: 6px 10px; margin-right: 8px; border-radius: 6px; border: 1px solid #bdc3c7; }
        .progress-form input[type="text"] { min-width: 200px; }
    </style>
</head>
<body>
    <jsp:include page="../common/header.jsp"/>
    <div class="nav">
        <a href="<%= ctx %>/staff/requests">Yêu cầu được giao</a>
    </div>
    <div class="container">
        <% if ("updated".equals(msg)) { %>
            <div class="msg">Đã cập nhật tiến độ.</div>
        <% } %>
        <% if (error != null && !error.isEmpty()) { %>
            <div class="error"><%= error %></div>
        <% } %>

        <div class="card">
            <h2>Yêu cầu được giao cho tôi</h2>
            <p>Cập nhật tiến độ xử lý để căn hộ theo dõi.</p>
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Căn hộ</th>
                        <th>Loại</th>
                        <th>Tiêu đề</th>
                        <th>Trạng thái</th>
                        <th>Ngày tạo</th>
                        <th>Cập nhật tiến độ</th>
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
                            <td>
                                <form action="<%= ctx %>/staff/requests" method="post" class="progress-form">
                                    <input type="hidden" name="action" value="progress">
                                    <input type="hidden" name="id" value="<%= r.getId() %>">
                                    <select name="status">
                                        <option value="Đang xử lý">Đang xử lý</option>
                                        <option value="Đã hoàn thành">Đã hoàn thành</option>
                                        <option value="Tạm hoãn">Tạm hoãn</option>
                                    </select>
                                    <input type="text" name="note" placeholder="Ghi chú (tùy chọn)">
                                    <button type="submit" class="btn btn-primary">Cập nhật</button>
                                </form>
                            </td>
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
                <p style="color:#7f8c8d;">Chưa có yêu cầu nào được giao.</p>
            <%
                }
            %>
        </div>
    </div>
</body>
</html>
