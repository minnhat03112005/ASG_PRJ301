<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.chungcu.model.User" %>
<%
    String contextPath = request.getContextPath();
    User currentUser = (User) session.getAttribute("currentUser");
%>
<<<<<<< HEAD
=======
<<<<<<< HEAD
>>>>>>> 3e36dc487d9aab5a7baddf1ecb80dae6b4c6ec68
<header style="background:#2c3e50;color:white;padding:12px 20px;display:flex;justify-content:space-between;align-items:center;">
    <a href="<%= contextPath %>/" style="color:white;text-decoration:none;font-weight:bold;">Quản lý chung cư</a>
    <nav>
        <% if (currentUser != null) { %>
            <span style="margin-right:15px;">Xin chào, <%= currentUser.getFullName() %></span>
            <a href="<%= contextPath %>/logout" style="color:#ecf0f1;text-decoration:none;">Đăng xuất</a>
        <% } %>
    </nav>
</header>
<<<<<<< HEAD
=======
=======

<style>
    :root {
        --sidebar-bg: #2c3e50;
        --sidebar-hover: #34495e;
        --accent-color: #3498db;
    }

    /* ===== HEADER ===== */
    .main-header {
        background: linear-gradient(90deg, #2c3e50, #1f2d3a);
        color: white;
        height: 60px;
        padding: 0 25px;
        display: flex;
        align-items: center;
        justify-content: flex-end;
        box-shadow: 0 2px 6px rgba(0,0,0,0.25);
    }

    /* RIGHT AREA */
    .header-right {
        margin-left: auto;
    }

    /* User greeting */
    .user-greeting {
        display: flex;
        align-items: center;
        gap: 10px;
        font-size: 0.9rem;
    }

    .user-avatar {
        width: 34px;
        height: 34px;
        border-radius: 50%;
        background: var(--accent-color);
        display: flex;
        align-items: center;
        justify-content: center;
    }

    .user-avatar i {
        font-size: 14px;
    }
</style>

<header class="main-header">
    <div class="header-right">
        <% if (currentUser != null) { %>
        <div class="user-greeting">
            <div class="user-avatar">
                <i class="fas fa-user"></i>
            </div>
            <span>Xin chào, <strong><%= currentUser.getFullName() %></strong></span>
        </div>
        <% } %>
    </div>

</header>
>>>>>>> 9757fcf2646d430f82dbb360ca503eb92ca569c8
>>>>>>> 3e36dc487d9aab5a7baddf1ecb80dae6b4c6ec68
