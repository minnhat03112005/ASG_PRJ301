<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.chungcu.model.User" %>
        <% String currentPath=request.getContextPath(); User user=(User) session.getAttribute("currentUser"); String
            role=(user !=null && user.getRole() !=null) ? user.getRole().getCode() : "" ; %>

            <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
            <style>
                :root {
                    --sidebar-bg: #2c3e50;
                    --accent-color: #3498db;
                    --width-collapsed: 70px;
                    --width-expanded: 260px;
                }

                /* ===== SIDEBAR ===== */
                .sidebar {
                    width: 260px;
                    background: linear-gradient(180deg, #2c3e50, #1f2d3a);
                    color: white;
                    display: flex;
                    flex-direction: column;
                    transition: width 0.3s ease;
                    position: relative;
                }

                .sidebar.collapsed {
                    width: 70px;
                }

                /* ===== TOGGLE BUTTON ===== */
                .sidebar-toggle {
                    position: absolute;
                    top: 50%;
                    right: -13px;
                    transform: translateY(-50%);
                    width: 28px;
                    height: 28px;
                    background: #ffffff;
                    border-radius: 50%;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    cursor: pointer;
                    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
                    transition: all 0.3s ease;
                    z-index: 10;
                }

                .sidebar-toggle:hover {
                    transform: translateY(-50%) scale(1.05);
                }

                .sidebar-toggle i {
                    font-size: 12px;
                    color: #2c3e50;
                    transition: transform 0.3s ease;
                }

                .sidebar.collapsed .sidebar-toggle i {
                    transform: rotate(180deg);
                }

                /* ===== BRAND ===== */
                .sidebar-brand {
                    height: 60px;
                    display: flex;
                    align-items: center;
                    padding: 0 22px;
                    white-space: nowrap;
                    font-weight: bold;
                    letter-spacing: 1px;
                    background: rgba(0, 0, 0, 0.2);
                }

                .sidebar-brand i {
                    width: 30px;
                    text-align: center;
                    flex-shrink: 0;
                }

                .sidebar-brand .menu-text {
                    margin-left: 15px;
                }

                /* ===== USER ===== */
                .sidebar-user {
                    padding: 20px 22px;
                }

                .sidebar-user .user-wrapper {
                    display: flex;
                    align-items: center;
                    height: 50px;
                }

                .sidebar-user .user-wrapper i {
                    width: 30px;
                    text-align: center;
                    font-size: 1.4rem;
                    flex-shrink: 0;
                }

                .sidebar-user .user-info {
                    margin-left: 15px;
                }

                .sidebar.collapsed .user-info {
                    opacity: 0;
                    visibility: hidden;
                }

                /* ===== MENU ===== */
                .sidebar-menu {
                    list-style: none;
                    padding: 0;
                    margin: 0;
                    flex: 1;
                    display: flex;
                    flex-direction: column;
                }

                .sidebar-menu li {
                    width: 100%;
                }

                .sidebar-menu li a {
                    display: flex;
                    align-items: center;
                    height: 50px;
                    padding: 0 22px;
                    color: #bdc3c7;
                    text-decoration: none;
                    white-space: nowrap;
                    transition: 0.25s;
                }

                .sidebar-menu li a i {
                    width: 30px;
                    text-align: center;
                    flex-shrink: 0;
                }

                .menu-text {
                    margin-left: 15px;
                    transition: opacity 0.2s ease;
                }

                /* Hover */
                .sidebar-menu li a:hover {
                    background: #34495e;
                    color: white;
                    border-left: 4px solid var(--accent-color);
                    padding-left: 18px;
                }

                /* Collapse state */
                .sidebar.collapsed .menu-text,
                .sidebar.collapsed .sidebar-user div,
                .sidebar.collapsed .menu-header {
                    opacity: 0;
                    visibility: hidden;
                }

                .menu-header {
                    padding: 10px 22px;
                    font-size: 0.8rem;
                    color: #95a5a6;
                    text-transform: uppercase;
                }

                .logout-btn {
                    margin-top: auto;
                }
            </style>

            <div class="sidebar">

                <div class="sidebar-toggle" onclick="toggleSidebar()">
                    <i class="fas fa-chevron-left"></i>
                </div>

                <!-- Brand -->
                <div class="sidebar-brand">
                    <i class="fas fa-building"></i>
                    <span class="menu-text" style="margin-left:15px;">APARTMENT PRO</span>
                </div>

                <!-- User -->
                <div class="sidebar-user">
                    <div class="user-wrapper">
                        <i class="fas fa-user-circle"></i>
                        <div class="user-info">
                            <div style="font-weight:500;">
                                <%= (user !=null) ? user.getFullName() : "Khách" %>
                            </div>
                            <div style="font-size:0.8rem; color:var(--accent-color);">
                                <%= (user !=null && user.getRole() !=null) ? user.getRole().getName() : "" %>
                            </div>
                        </div>
                    </div>
                </div>

                <ul class="sidebar-menu">

                    <li class="menu-header menu-text">Cá nhân</li>
                    <li>
                        <a href="<%= currentPath %>/common/profile">
                            <i class="fas fa-user-edit"></i>
                            <span class="menu-text">Thông tin cá nhân</span>
                        </a>
                    </li>

                    <%-- ADMIN --%>
                        <% if ("ADMIN".equals(role)) { %>
                            <li class="menu-header menu-text">Hệ thống</li>
                            <li><a href="<%= currentPath %>/admin/homepage"><i class="fas fa-chart-line"></i><span
                                        class="menu-text">Trang chủ</span></a></li>
                            <li><a href="<%= currentPath %>/admin/users"><i class="fas fa-users-cog"></i><span
                                        class="menu-text">Quản lý người dùng</span></a></li>
                            <% } %>

                                <%-- MANAGEMENT --%>
                                    <% if ("MANAGEMENT".equals(role) || "ADMIN" .equals(role)) { %>
                                        <li class="menu-header menu-text">Ban Quản Lý</li>
                                        <li><a href="<%= currentPath %>/management/apartments"><i
                                                    class="fas fa-city"></i><span class="menu-text">Quản lý Căn
                                                    hộ</span></a></li>
                                        <li><a href="<%= currentPath %>/management/requests"><i
                                                    class="fas fa-tasks"></i><span class="menu-text">Quản lý Yêu
                                                    cầu</span></a></li>
                                        <li><a href="<%= currentPath %>/management/bills"><i
                                                    class="fas fa-file-invoice-dollar"></i><span class="menu-text">Quản
                                                    lý Hóa đơn</span></a></li>
                                        <% } %>

                                            <%-- STAFF --%>
                                                <% if ("STAFF".equals(role)) { %>
                                                    <li class="menu-header menu-text">Công việc</li>
                                                    <li><a href="<%= currentPath %>/staff/tasks"><i
                                                                class="fas fa-tools"></i><span class="menu-text">Việc
                                                                cần xử lý</span></a></li>
                                                    <% } %>

                                                        <%-- OWNER - RESIDENT --%>
                                                            <% if ("OWNER".equals(role) || "TENANT_REP" .equals(role)) {
                                                                %>
                                                                <li class="menu-header menu-text">Cư dân</li>
                                                                <li><a href="<%= currentPath %>/resident/bills"><i
                                                                            class="fas fa-receipt"></i><span
                                                                            class="menu-text">Chi tiết Phí hàng
                                                                            tháng</span></a></li>
                                                                <li><a href="<%= currentPath %>/resident/registrations"><i
                                                                            class="fas fa-truck-loading"></i><span
                                                                            class="menu-text">Đăng ký Chuyển
                                                                            đồ/Xe</span></a></li>
                                                                <li><a href="<%= currentPath %>/resident/requests"><i
                                                                            class="fas fa-comment-dots"></i><span
                                                                            class="menu-text">Gửi Yêu cầu sửa
                                                                            chữa</span></a></li>
                                                                <% } %>

                                                                    <li class="logout-btn">
                                                                        <a href="<%= currentPath %>/logout"
                                                                            style="color:#e74c3c;" title="Đăng xuất">
                                                                            <i class="fas fa-sign-out-alt"></i>
                                                                        </a>
                                                                    </li>

                </ul>
            </div>

            <script>
                function toggleSidebar() {
                    document.querySelector(".sidebar").classList.toggle("collapsed");
                }
            </script>