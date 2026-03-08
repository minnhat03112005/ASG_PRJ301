<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.chungcu.model.User" %>
<%
    String ctx = request.getContextPath();
    User currentUser = (User) session.getAttribute("currentUser");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Trang quản trị</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, sans-serif; margin: 0; background: #ecf0f1; }
        .nav { background: #34495e; padding: 10px 20px; }
        .nav a { color: white; text-decoration: none; margin-right: 20px; }
        .nav a:hover { text-decoration: underline; }
        .container { max-width: 900px; margin: 30px auto; padding: 0 20px; }
        .card { background: white; padding: 24px; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,0.08); margin-bottom: 20px; }
        h1 { color: #2c3e50; margin-top: 0; }
        ul { line-height: 1.8; color: #34495e; }
    </style>
</head>
<body>
    <jsp:include page="../common/header.jsp"/>
    <div class="nav">
        <a href="<%= ctx %>/admin/home">Trang chủ</a>
        <a href="<%= ctx %>/admin/users">Quản lý người dùng</a>
    </div>
    <div class="container">
        <div class="card">
            <h1>Quản trị hệ thống</h1>
            <p>Chào mừng
                <strong><%= currentUser != null ? currentUser.getFullName() : "" %></strong>.
                Bạn có thể:
            </p>
            <ul>
                <li><a href="<%= ctx %>/admin/users">Quản lý người dùng</a> – Thêm, sửa, xóa tài khoản và phân quyền.</li>
                <li>Quản lý tòa nhà, căn hộ (có thể mở rộng trong phần Admin).</li>
            </ul>
        </div>
    </div>
</body>
</html>
