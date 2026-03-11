<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.chungcu.model.User" %>
<%
String ctx = request.getContextPath();
User currentUser = (User) session.getAttribute("currentUser");

Integer totalApartments = (Integer) request.getAttribute("totalApartments");
Integer totalTenants = (Integer) request.getAttribute("totalTenants");
Integer unpaidBills = (Integer) request.getAttribute("unpaidBills");
Integer serviceRequests = (Integer) request.getAttribute("serviceRequests");
%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Bảng điều khiển Chủ căn hộ</title>

        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

        <style>

            body{
                font-family:Segoe UI;
                margin:0;
                background:#f4f6f9;
            }

            /* LAYOUT */
            .app-layout{
                display:flex;
                min-height:100vh;
            }

            /* CONTENT */
            .main-content{
                flex:1;
                padding:30px;
            }

            /* HEADER */
            .header-bar{
                display:flex;
                justify-content:space-between;
                align-items:center;
                background:white;
                padding:18px 25px;
                border-radius:10px;
                margin-bottom:25px;
                box-shadow:0 2px 10px rgba(0,0,0,0.05);
            }

            /* STATS */
            .stats-container{
                display:grid;
                grid-template-columns:repeat(4,1fr);
                gap:20px;
                margin-bottom:25px;
            }

            .stat-card{
                background:white;
                padding:20px;
                border-radius:10px;
                box-shadow:0 2px 10px rgba(0,0,0,0.05);
            }

            .stat-card .icon{
                font-size:24px;
                margin-bottom:8px;
            }

            .stat-card .value{
                font-size:22px;
                font-weight:bold;
                display:block;
            }

            .stat-card .label{
                color:#777;
                font-size:13px;
            }

            /* PANEL */
            .data-section{
                display:grid;
                grid-template-columns:2fr 1fr;
                gap:20px;
            }

            .panel{
                background:white;
                padding:20px;
                border-radius:10px;
                box-shadow:0 2px 10px rgba(0,0,0,0.05);
            }

            .panel h3{
                margin-top:0;
                border-bottom:1px solid #eee;
                padding-bottom:8px;
            }

            /* TABLE */
            table{
                width:100%;
                border-collapse:collapse;
                margin-top:10px;
            }

            th{
                background:#f5f5f5;
                padding:10px;
                text-align:left;
                font-size:13px;
            }

            td{
                padding:10px;
                border-bottom:1px solid #eee;
            }

            /* BUTTON */
            .btn-action{
                display:block;
                text-decoration:none;
                color:white;
                padding:12px;
                border-radius:8px;
                margin-bottom:10px;
                text-align:center;
                font-weight:600;
            }

            .btn-action:hover{
                opacity:0.9;
            }

            /* SIDEBAR */

            .sidebar{
                width:260px;
                background:#243447;
                color:white;
                display:flex;
                flex-direction:column;
                padding:20px;
            }

            .logo{
                font-size:18px;
                font-weight:bold;
                margin-bottom:30px;
                display:flex;
                align-items:center;
                gap:10px;
            }

            .user-info{
                text-align:center;
                margin-bottom:25px;
            }

            .avatar{
                font-size:40px;
                margin-bottom:5px;
            }

            .user-name{
                font-weight:bold;
            }

            .role{
                font-size:13px;
                color:#7ec8ff;
            }

            .menu-section{
                margin-top:15px;
                font-size:12px;
                color:#aaa;
                margin-bottom:8px;
            }

            .menu-item{
                display:block;
                color:white;
                text-decoration:none;
                padding:10px;
                border-radius:6px;
                margin-bottom:5px;
            }

            .menu-item i{
                margin-right:8px;
            }

            .menu-item:hover{
                background:#34495e;
            }

            .logout{
                margin-top:auto;
                color:#ff6b6b;
            }
        </style>

    </head>

    <body>

        <div class="app-layout">

            <div class="sidebar">

                <div class="logo">
                    <i class="fas fa-building"></i>
                    APARTMENT PRO
                </div>

                <div class="user-info">
                    <i class="fas fa-user-circle avatar"></i>
                    <div class="user-name"><%= currentUser.getFullName() %></div>
                    <div class="role">Chủ căn hộ</div>
                </div>

                <div class="menu-section">CÁ NHÂN</div>

                <a href="<%=ctx%>/profile" class="menu-item">
                    <i class="fas fa-user"></i>
                    Thông tin cá nhân
                </a>

                <div class="menu-section">CƯ DÂN</div>

                <a href="<%=ctx%>/resident/bills" class="menu-item">
                    <i class="fas fa-file-invoice"></i>
                    Chi tiết Phí hàng tháng
                </a>

                <a href="<%=ctx%>/owner/requestsMove" class="menu-item">
                    <i class="fas fa-truck"></i>
                    Đăng ký Chuyển đồ/Xe
                </a>

                <a href="<%=ctx%>/owner/requestsRepair" class="menu-item">
                    <i class="fas fa-tools"></i>
                    Gửi yêu cầu sửa chữa
                </a>

                <a href="<%=ctx%>/logout" class="menu-item logout">
                    <i class="fas fa-sign-out-alt"></i>
                    Đăng xuất
                </a>

            </div>

            <div class="main-content">

                <div class="header-bar">

                    <h2>Bảng điều khiển Chủ căn hộ</h2>

                    <div>
                        Chào, <strong><%= currentUser.getFullName() %></strong>
                    </div>

                </div>

                <div class="stats-container">

                    <div class="stat-card">
                        <i class="fas fa-building icon"></i>
                        <span class="value"><%= totalApartments != null ? totalApartments : 0 %></span>
                        <span class="label">Căn hộ sở hữu</span>
                    </div>

                    <div class="stat-card">
                        <i class="fas fa-users icon" style="color:#2ecc71;"></i>
                        <span class="value"><%= totalTenants != null ? totalTenants : 0 %></span>
                        <span class="label">Người thuê</span>
                    </div>

                    <div class="stat-card">
                        <i class="fas fa-file-invoice-dollar icon" style="color:#e74c3c;"></i>
                        <span class="value"><%= unpaidBills != null ? unpaidBills : 0 %></span>
                        <span class="label">Hóa đơn chưa thanh toán</span>
                    </div>

                    <div class="stat-card">
                        <i class="fas fa-tools icon" style="color:#e67e22;"></i>
                        <span class="value"><%= serviceRequests != null ? serviceRequests : 0 %></span>
                        <span class="label">Yêu cầu dịch vụ</span>
                    </div>

                </div>

                <div class="data-section">

                    <div class="panel">

                        <h3>Thông tin căn hộ</h3>

                        <table>

                            <tr>
                                <th>Mã căn hộ</th>
                                <th>Tầng</th>
                                <th>Trạng thái</th>
                            </tr>

                            <tr>
                                <td>A101</td>
                                <td>10</td>
                                <td>Đang cho thuê</td>
                            </tr>

                        </table>

                    </div>

                    <div class="panel">

                        <h3>Quản lý căn hộ</h3>

                        <a href="<%=ctx%>/resident/apartments" class="btn-action" style="background:#3498db;">
                            <i class="fas fa-home"></i> Quyền sở hữu căn hộ
                        </a>

                        <a href="<%=ctx%>/owner/requestsVehicle" class="btn-action" style="background:#2ecc71;">
                            <i class="fas fa-users"></i> Đăng ký xe
                        </a>

                        <a href="<%=ctx%>/owner/requestsMove" class="btn-action" style="background:#9b59b6;">
                            <i class="fas fa-user-tag"></i> Đăng ký chuyển đồ
                        </a>

                        <a href="<%=ctx%>/owner/requestsRepair" class="btn-action" style="background:#f39c12;">
                            <i class="fas fa-user-check"></i> Gửi yêu cầu sửa chữa
                        </a>

                        <a href="<%=ctx%>/resident/bills" class="btn-action" style="background:#27ae60;">
                            <i class="fas fa-file-invoice"></i> Xem hóa đơn
                        </a>

                    </div>

                </div>

            </div>

        </div>

    </body>
</html>