<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="com.chungcu.model.Request" %>
<%@ page import="com.chungcu.model.User" %>
<%
    String ctx = request.getContextPath();
    String msg = request.getParameter("msg");
    String error = (String) request.getAttribute("error");
    List<Request> requests = (List<Request>) request.getAttribute("requests");
    List<User> staffList = (List<User>) request.getAttribute("staffList");
    SimpleDateFormat df = new SimpleDateFormat("dd/MM/yyyy HH:mm");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Yêu cầu căn hộ - Ban quản lý</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, sans-serif; margin: 0; background: #ecf0f1; }
        .nav { background: #16a085; color: white; padding: 10px 20px; }
        .nav a { color: white; text-decoration: none; margin-right: 20px; }
        .container { max-width: 1200px; margin: 30px auto; padding: 0 20px; }
        .card { background: white; padding: 24px; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,0.08); margin-bottom: 20px; }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 10px 12px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background: #16a085; color: white; }
        .btn { padding: 6px 12px; border: none; border-radius: 6px; cursor: pointer; text-decoration: none; display: inline-block; font-size: 0.85rem; margin: 2px; }
        .btn-ok { background: #27ae60; color: white; }
        .btn-no { background: #e74c3c; color: white; }
        .msg { padding: 10px; border-radius: 6px; margin-bottom: 16px; background: #d5f5e3; color: #1e8449; }
        .error { background: #fadbd8; color: #c0392b; padding: 10px; border-radius: 6px; margin-bottom: 16px; }
        select { padding: 6px 10px; border-radius: 6px; border: 1px solid #bdc3c7; }
    </style>
</head>
<body>
    <jsp:include page="../common/header.jsp"/>
    <div class="nav">
        <a href="<%= ctx %>/management/requests">Yêu cầu căn hộ</a>
    </div>
    <div class="container">
        <% if (msg != null && !msg.isEmpty()) { %>
            <div class="msg">
                <%
                    if ("approved".equals(msg)) {
                %>
                        Đã phê duyệt yêu cầu.
                <%
                    } else if ("rejected".equals(msg)) {
                %>
                        Đã từ chối yêu cầu.
                <%
                    } else if ("assigned".equals(msg)) {
                %>
                        Đã gán nhân viên xử lý.
                <%
                    } else {
                %>
                        <%= msg %>
                <%
                    }
                %>
            </div>
        <% } %>
        <% if (error != null && !error.isEmpty()) { %>
            <div class="error"><%= error %></div>
        <% } %>

        <div class="card">
            <h2>Danh sách yêu cầu từ căn hộ</h2>
            <p>Phê duyệt và gán nhân viên xử lý từng yêu cầu.</p>
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Căn hộ</th>
                        <th>Loại</th>
                        <th>Tiêu đề</th>
                        <th>Người tạo</th>
                        <th>Trạng thái</th>
                        <th>Nhân viên xử lý</th>
                        <th>Ngày tạo</th>
                        <th>Thao tác</th>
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
                            <td><%= r.getCreatedBy() != null ? r.getCreatedBy().getFullName() : "" %></td>
                            <td><%= r.getStatus() %></td>
                            <td><%= r.getAssignedStaff() != null ? r.getAssignedStaff().getFullName() : "-" %></td>
                            <td><%= r.getCreatedAt() != null ? df.format(r.getCreatedAt()) : "" %></td>
                            <td>
                                <%
                                    String status = r.getStatus();
                                    if ("Mới tạo".equals(status)) {
                                %>
                                    <form action="<%= ctx %>/management/requests" method="post" style="display:inline;">
                                        <input type="hidden" name="action" value="approve">
                                        <input type="hidden" name="id" value="<%= r.getId() %>">
                                        <button type="submit" class="btn btn-ok">Phê duyệt</button>
                                    </form>
                                    <form action="<%= ctx %>/management/requests" method="post" style="display:inline;">
                                        <input type="hidden" name="action" value="reject">
                                        <input type="hidden" name="id" value="<%= r.getId() %>">
                                        <button type="submit" class="btn btn-no" onclick="return confirm('Từ chối yêu cầu?');">Từ chối</button>
                                    </form>
                                <%
                                    }
                                    if ("Đã phê duyệt".equals(status) && r.getAssignedStaff() == null) {
                                %>
                                    <form action="<%= ctx %>/management/requests" method="post" style="display:inline;">
                                        <input type="hidden" name="action" value="assign">
                                        <input type="hidden" name="id" value="<%= r.getId() %>">
                                        <select name="staffId" required>
                                            <option value="">-- Chọn nhân viên --</option>
                                            <%
                                                if (staffList != null) {
                                                    for (User s : staffList) {
                                            %>
                                                <option value="<%= s.getId() %>"><%= s.getFullName() %></option>
                                            <%
                                                    }
                                                }
                                            %>
                                        </select>
                                        <button type="submit" class="btn btn-ok">Gán</button>
                                    </form>
                                <%
                                    }
                                %>
                            </td>
                        </tr>
                <%
                        }
                    }
                %>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
