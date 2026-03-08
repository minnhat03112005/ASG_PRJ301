<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.chungcu.model.User" %>
<%
    String contextPath = request.getContextPath();
    User currentUser = (User) session.getAttribute("currentUser");
%>
<header style="background:#2c3e50;color:white;padding:12px 20px;display:flex;justify-content:space-between;align-items:center;">
    <a href="<%= contextPath %>/" style="color:white;text-decoration:none;font-weight:bold;">Quản lý chung cư</a>
    <nav>
        <% if (currentUser != null) { %>
            <span style="margin-right:15px;">Xin chào, <%= currentUser.getFullName() %></span>
            <a href="<%= contextPath %>/logout" style="color:#ecf0f1;text-decoration:none;">Đăng xuất</a>
        <% } %>
    </nav>
</header>
