<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<<<<<<< HEAD
=======
<<<<<<< HEAD
>>>>>>> 3e36dc487d9aab5a7baddf1ecb80dae6b4c6ec68
    <%@ page import="com.chungcu.model.User" %>
        <%@ page import="java.util.List" %>
            <% String ctx=request.getContextPath(); User currentUser=(User) session.getAttribute("currentUser"); Integer
                totalApartments=(Integer) request.getAttribute("totalApartments"); Integer totalResidents=(Integer)
                request.getAttribute("totalResidents"); Integer pendingRequests=(Integer)
                request.getAttribute("pendingRequests"); Integer totalBills=(Integer)
                request.getAttribute("totalBills"); List<User> recentUsers = (List<User>)
                    request.getAttribute("recentUsers");
                    %>
                    <!DOCTYPE html>
                    <html>

                    <head>
                        <meta charset="UTF-8">
                        <title>Hệ thống Quản trị Chung cư</title>
                        <link rel="stylesheet"
                            href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
                        <style>
                            :root {
                                --accent: #3498db;
                                --admin-blue: #2c3e50;
                                --bg: #f0f2f5;
                                --card-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
                            }

                            * {
                                box-sizing: border-box;
                            }

                            body {
                                font-family: 'Segoe UI', sans-serif;
                                margin: 0;
                                background: var(--bg);
                            }

                            .app-layout {
                                display: flex;
                                min-height: 100vh;
                            }

                            .main-content {
                                flex: 1;
                                padding: 30px;
                                overflow-x: auto;
                            }

                            .header-bar {
                                display: flex;
                                justify-content: space-between;
                                align-items: center;
                                margin-bottom: 30px;
                                background: white;
                                padding: 18px 25px;
                                border-radius: 14px;
                                box-shadow: var(--card-shadow);
                            }

                            .stats-container {
                                display: grid;
                                grid-template-columns: repeat(4, 1fr);
                                gap: 20px;
                                margin-bottom: 30px;
                            }

                            .stat-card {
                                background: white;
                                padding: 22px;
                                border-radius: 14px;
                                box-shadow: var(--card-shadow);
                                transition: transform 0.2s ease;
                            }

                            .stat-card:hover {
                                transform: translateY(-3px);
                            }

                            .stat-card .icon {
                                font-size: 1.8rem;
                                margin-bottom: 10px;
                            }

                            .stat-card .value {
                                font-size: 1.9rem;
                                font-weight: bold;
                                display: block;
                            }

                            .stat-card .label {
                                color: #6c757d;
                                font-size: 0.9rem;
                            }

                            .data-section {
                                display: grid;
                                grid-template-columns: 2fr 1fr;
                                gap: 20px;
                            }

                            .panel {
                                background: white;
                                padding: 22px;
                                border-radius: 14px;
                                box-shadow: var(--card-shadow);
                                overflow: hidden;
                            }

                            .panel h3 {
                                margin-top: 0;
                                margin-bottom: 20px;
                                border-bottom: 1px solid #eee;
                                padding-bottom: 10px;
                            }

                            table {
                                width: 100%;
                                border-collapse: collapse;
                            }

                            th {
                                background: #f8f9fa;
                                padding: 12px;
                                font-size: 0.75rem;
                                text-transform: uppercase;
                                border-bottom: 2px solid #eee;
                            }

                            td {
                                padding: 12px;
                                border-bottom: 1px solid #f1f1f1;
                            }

                            tbody tr:hover {
                                background: #f9fbff;
                            }

                            .role-tag {
                                padding: 4px 8px;
                                border-radius: 6px;
                                font-size: 0.75rem;
                                font-weight: bold;
                                text-transform: uppercase;
                            }

                            .role-admin {
                                background: #fee2e2;
                                color: #991b1b;
                            }

                            .role-staff {
                                background: #fef9c3;
                                color: #854d0e;
                            }

                            .role-resident {
                                background: #dcfce7;
                                color: #166534;
                            }

                            .btn-action {
                                display: flex;
                                width: 100%;
                                padding: 14px 16px;
                                margin-bottom: 14px;
                                border-radius: 10px;
                                font-weight: 600;
                                text-decoration: none;
                                align-items: center;
                                justify-content: center;
                                gap: 10px;
                                color: white;
                                transition: all 0.2s ease;
                                box-sizing: border-box;
                            }

                            .btn-action:hover {
                                transform: translateY(-2px);
                                opacity: 0.95;
                            }
                        </style>
                    </head>

                    <body>
                        <div class="app-layout">
                            <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />

                            <div class="main-content">
                                <div class="header-bar">
                                    <h2>Bảng điều khiển quản trị</h2>
                                    <div>
                                        Chào, <strong>
                                            <%= currentUser !=null ? currentUser.getFullName() : "Admin" %>
                                        </strong>
                                        <span class="role-tag role-admin">
                                            <%= (currentUser !=null && currentUser.getRole() !=null) ?
                                                currentUser.getRole().getName() : "ADMIN" %>
                                        </span>
                                    </div>
                                </div>

                                <div class="stats-container">
                                    <div class="stat-card">
                                        <i class="fas fa-door-open icon"></i>
                                        <span class="value">
                                            <%= (totalApartments !=null) ? totalApartments : 0 %>
                                        </span>
                                        <span class="label">Tổng căn hộ</span>
                                    </div>
                                    <div class="stat-card">
                                        <i class="fas fa-user-check icon" style="color: #2ecc71;"></i>
                                        <span class="value">
                                            <%= (totalResidents !=null) ? totalResidents : 0 %>
                                        </span>
                                        <span class="label">Cư dân đăng ký</span>
                                    </div>
                                    <div class="stat-card">
                                        <i class="fas fa-exclamation-circle icon" style="color: #e67e22;"></i>
                                        <span class="value">
                                            <%= (pendingRequests !=null) ? pendingRequests : 0 %>
                                        </span>
                                        <span class="label">Yêu cầu chờ xử lý</span>
                                    </div>
                                    <div class="stat-card">
                                        <i class="fas fa-file-invoice-dollar icon" style="color: #e74c3c;"></i>
                                        <span class="value">
                                            <%= (totalBills !=null) ? totalBills : 0 %>
                                        </span>
                                        <span class="label">Hóa đơn chưa thanh toán</span>
                                    </div>
                                </div>

                                <div class="data-section">
                                    <div class="panel">
                                        <h3>Người dùng mới nhất</h3>
                                        <table>
                                            <thead>
                                                <tr>
                                                    <th>Username</th>
                                                    <th>Họ tên</th>
                                                    <th>Vai trò</th>
                                                    <th>Trạng thái</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <% if (recentUsers !=null && !recentUsers.isEmpty()) { for (User u :
                                                    recentUsers) { String roleCode=(u.getRole() !=null) ?
                                                    u.getRole().getCode() : "" ; String roleClass="ADMIN"
                                                    .equals(roleCode) ? "role-admin" : ("STAFF".equals(roleCode)
                                                    ? "role-staff" : "role-resident" ); %>
                                                    <tr>
                                                        <td>
                                                            <%= u.getUsername() %>
                                                        </td>
                                                        <td>
                                                            <%= u.getFullName() %>
                                                        </td>
                                                        <td>
                                                            <span class="role-tag <%= roleClass %>">
                                                                <%= (u.getRole() !=null) ? u.getRole().getName() : "N/A"
                                                                    %>
                                                            </span>
                                                        </td>
                                                        <td>
                                                            <% if (u.isActive()) { %>
                                                                <span style="color: #27ae60; font-weight: 500;">
                                                                    <i class="fas fa-check-circle"
                                                                        style="font-size: 0.85rem; margin-right: 4px;"></i>
                                                                    Hoạt động
                                                                </span>
                                                                <% } else { %>
                                                                    <span style="color: #e74c3c; font-weight: 500;">
                                                                        <i class="fas fa-times-circle"
                                                                            style="font-size: 0.85rem; margin-right: 4px;"></i>
                                                                        Vô hiệu hóa
                                                                    </span>
                                                                    <% } %>
                                                        </td>
                                                    </tr>
                                                    <% } } else { %>
                                                        <tr>
                                                            <td colspan="4"
                                                                style="text-align: center; color: #999; padding: 20px;">
                                                                Chưa có dữ liệu người dùng trong hệ thống.
                                                            </td>
                                                        </tr>
                                                        <% } %>
                                            </tbody>
                                        </table>
                                    </div>

                                    <div class="panel">
                                        <h3>Thao tác nhanh</h3>
                                        <a href="<%= ctx %>/admin/users" class="btn-action"
                                            style="background: var(--accent);">
                                            <i class="fas fa-plus" style="width: 20px;"></i> Thêm cư dân mới
                                        </a>
                                        <a href="<%= ctx %>/admin/bills" class="btn-action"
                                            style="background: #27ae60;">
                                            <i class="fas fa-bolt" style="width: 20px;"></i> Chốt số điện nước
                                        </a>
                                        <hr style="border: 0; border-top: 1px solid #eee; margin: 15px 0;">
                                        <p style="font-size: 0.8rem; color: #666; line-height: 1.4;">
                                            * Dữ liệu được cập nhật thời gian thực từ hệ thống cơ sở dữ liệu trung tâm.
                                        </p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </body>

<<<<<<< HEAD
                    </html>
=======
                    </html>
=======
<%@ page import="com.chungcu.model.User" %>
<%@ page import="java.util.List" %>
<% String ctx=request.getContextPath(); User currentUser=(User) session.getAttribute("currentUser"); Integer
    totalApartments=(Integer) request.getAttribute("totalApartments"); Integer totalResidents=(Integer)
    request.getAttribute("totalResidents"); Integer pendingRequests=(Integer)
    request.getAttribute("pendingRequests"); Integer totalBills=(Integer)
    request.getAttribute("totalBills"); List<User> recentUsers = (List<User>)
        request.getAttribute("recentUsers");
%>
<!DOCTYPE html>
<html>

    <head>
        <meta charset="UTF-8">
        <title>Hệ thống Quản trị Chung cư</title>
        <link rel="stylesheet"
              href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <style>
            :root {
                --accent: #3498db;
                --admin-blue: #2c3e50;
                --bg: #f0f2f5;
                --card-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
            }

            * {
                box-sizing: border-box;
            }

            body {
                font-family: 'Segoe UI', sans-serif;
                margin: 0;
                background: var(--bg);
            }

            .app-layout {
                display: flex;
                min-height: 100vh;
            }

            .main-content {
                flex: 1;
                padding: 30px;
                overflow-x: auto;
            }

            .header-bar {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 30px;
                background: white;
                padding: 18px 25px;
                border-radius: 14px;
                box-shadow: var(--card-shadow);
            }

            .stats-container {
                display: grid;
                grid-template-columns: repeat(4, 1fr);
                gap: 20px;
                margin-bottom: 30px;
            }

            .stat-card {
                background: white;
                padding: 22px;
                border-radius: 14px;
                box-shadow: var(--card-shadow);
                transition: transform 0.2s ease;
            }

            .stat-card:hover {
                transform: translateY(-3px);
            }

            .stat-card .icon {
                font-size: 1.8rem;
                margin-bottom: 10px;
            }

            .stat-card .value {
                font-size: 1.9rem;
                font-weight: bold;
                display: block;
            }

            .stat-card .label {
                color: #6c757d;
                font-size: 0.9rem;
            }

            .data-section {
                display: grid;
                grid-template-columns: 2fr 1fr;
                gap: 20px;
            }

            .panel {
                background: white;
                padding: 22px;
                border-radius: 14px;
                box-shadow: var(--card-shadow);
                overflow: hidden;
            }

            .panel h3 {
                margin-top: 0;
                margin-bottom: 20px;
                border-bottom: 1px solid #eee;
                padding-bottom: 10px;
            }

            table {
                width: 100%;
                border-collapse: collapse;
            }

            th {
                background: #f8f9fa;
                padding: 12px;
                font-size: 0.75rem;
                text-transform: uppercase;
                border-bottom: 2px solid #eee;
            }

            td {
                padding: 12px;
                border-bottom: 1px solid #f1f1f1;
            }

            tbody tr:hover {
                background: #f9fbff;
            }

            .role-tag {
                padding: 4px 8px;
                border-radius: 6px;
                font-size: 0.75rem;
                font-weight: bold;
                text-transform: uppercase;
            }

            .role-admin {
                background: #fee2e2;
                color: #991b1b;
            }

            .role-staff {
                background: #fef9c3;
                color: #854d0e;
            }

            .role-resident {
                background: #dcfce7;
                color: #166534;
            }

            .btn-action {
                display: flex;
                width: 100%;
                padding: 14px 16px;
                margin-bottom: 14px;
                border-radius: 10px;
                font-weight: 600;
                text-decoration: none;
                align-items: center;
                justify-content: center;
                gap: 10px;
                color: white;
                transition: all 0.2s ease;
                box-sizing: border-box;
            }

            .btn-action:hover {
                transform: translateY(-2px);
                opacity: 0.95;
            }
        </style>
    </head>

    <body>
        <div class="app-layout">
            <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />

            <div class="main-content">
                <div class="header-bar">
                    <h2>Bảng điều khiển quản trị</h2>
                    <div>
                        Chào, <strong>
                            <%= currentUser !=null ? currentUser.getFullName() : "Admin" %>
                        </strong>
                        <span class="role-tag role-admin">
                            <%= (currentUser !=null && currentUser.getRole() !=null) ?
                                                currentUser.getRole().getName() : "ADMIN" %>
                        </span>
                    </div>
                </div>

                <div class="stats-container">
                    <div class="stat-card">
                        <i class="fas fa-door-open icon"></i>
                        <span class="value">
                            <%= (totalApartments !=null) ? totalApartments : 0 %>
                        </span>
                        <span class="label">Tổng căn hộ</span>
                    </div>
                    <div class="stat-card">
                        <i class="fas fa-user-check icon" style="color: #2ecc71;"></i>
                        <span class="value">
                            <%= (totalResidents !=null) ? totalResidents : 0 %>
                        </span>
                        <span class="label">Cư dân đăng ký</span>
                    </div>
                    <div class="stat-card">
                        <i class="fas fa-exclamation-circle icon" style="color: #e67e22;"></i>
                        <span class="value">
                            <%= (pendingRequests !=null) ? pendingRequests : 0 %>
                        </span>
                        <span class="label">Yêu cầu chờ xử lý</span>
                    </div>
                    <div class="stat-card">
                        <i class="fas fa-file-invoice-dollar icon" style="color: #e74c3c;"></i>
                        <span class="value">
                            <%= (totalBills !=null) ? totalBills : 0 %>
                        </span>
                        <span class="label">Hóa đơn chưa thanh toán</span>
                    </div>
                </div>

                <div class="data-section">
                    <div class="panel">
                        <h3>Người dùng mới nhất</h3>
                        <table>
                            <thead>
                                <tr>
                                    <th>Username</th>
                                    <th>Họ tên</th>
                                    <th>Vai trò</th>
                                    <th>Trạng thái</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                if (recentUsers != null && !recentUsers.isEmpty()) {
                                    int limit = Math.min(recentUsers.size(), 5);
                                    for (int i = 0; i < limit; i++) {
                                        User u = recentUsers.get(i);
                                        String roleCode = (u.getRole() != null) ? u.getRole().getCode() : "";
                                        String roleClass = "ADMIN".equals(roleCode) ? "role-admin"
                                                : ("STAFF".equals(roleCode) ? "role-staff" : "role-resident");
                                %>
                                <tr>
                                    <td>
                                        <%= u.getUsername() %>
                                    </td>
                                    <td>
                                        <%= u.getFullName() %>
                                    </td>
                                    <td>
                                        <span class="role-tag <%= roleClass %>">
                                            <%= (u.getRole() !=null) ? u.getRole().getName() : "N/A"
                                            %>
                                        </span>
                                    </td>
                                    <td>
                                        <% if (u.isActive()) { %>
                                        <span style="color: #27ae60; font-weight: 500;">
                                            <i class="fas fa-check-circle"
                                               style="font-size: 0.85rem; margin-right: 4px;"></i>
                                            Hoạt động
                                        </span>
                                        <% } else { %>
                                        <span style="color: #e74c3c; font-weight: 500;">
                                            <i class="fas fa-times-circle"
                                               style="font-size: 0.85rem; margin-right: 4px;"></i>
                                            Vô hiệu hóa
                                        </span>
                                        <% } %>
                                    </td>
                                </tr>
                                <% } } else { %>
                                <tr>
                                    <td colspan="4"
                                        style="text-align: center; color: #999; padding: 20px;">
                                        Chưa có dữ liệu người dùng trong hệ thống.
                                    </td>
                                </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>

                    <div class="panel">
                        <h3>Thao tác nhanh</h3>
                        <a href="<%= ctx %>/admin/users" class="btn-action"
                           style="background: var(--accent);">
                            <i class="fas fa-plus" style="width: 20px;"></i> Thêm cư dân mới
                        </a>
                        <hr style="border: 0; border-top: 1px solid #eee; margin: 15px 0;">
                        <p style="font-size: 0.8rem; color: #666; line-height: 1.4;">
                            * Dữ liệu được cập nhật thời gian thực từ hệ thống cơ sở dữ liệu trung tâm.
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </body>

</html>
>>>>>>> 9757fcf2646d430f82dbb360ca503eb92ca569c8
>>>>>>> 3e36dc487d9aab5a7baddf1ecb80dae6b4c6ec68
