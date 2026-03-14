<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.chungcu.model.User" %>
<%
String ctx = request.getContextPath();
User currentUser = (User) session.getAttribute("currentUser");

Integer unpaidBills = (Integer) request.getAttribute("unpaidBills");
Integer serviceRequests = (Integer) request.getAttribute("serviceRequests");
Integer notifications = (Integer) request.getAttribute("notifications");
%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Bảng điều khiển Người thuê</title>

        <link rel="stylesheet"
              href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

        <style>

            body{
                font-family:Segoe UI;
                margin:0;
                background:#f4f6f9;
            }

            /* ===== LAYOUT ===== */

            .app-layout{
                display:flex;
                min-height:100vh;
            }

            .main-content{
                flex:1;
                padding:30px;
            }

            /* ===== HEADER ===== */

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

            /* ===== STAT CARDS ===== */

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
                font-size:22px;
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

            /* ===== PANEL ===== */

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

            /* ===== TABLE ===== */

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

            /* ===== BUTTON ===== */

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

            .role-tag{
                background:#dcfce7;
                color:#166534;
                padding:4px 8px;
                border-radius:6px;
                font-size:12px;
                margin-left:6px;
            }

        </style>

    </head>

    <body>

        <div class="app-layout">

            <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp"/>

            <div class="main-content">

                <div class="header-bar">

                    <h2>Bảng điều khiển Người thuê</h2>

                    <div>
                        Chào, <strong><%= currentUser.getFullName() %></strong>
                        <span class="role-tag">NGƯỜI THUÊ</span>
                    </div>

                </div>

                <div class="stats-container">

                    <div class="stat-card">
                        <i class="fas fa-file-invoice-dollar icon"></i>
                        <span class="value"><%= unpaidBills != null ? unpaidBills : 0 %></span>
                        <span class="label">Hóa đơn chưa thanh toán</span>
                    </div>

                    <div class="stat-card">
                        <i class="fas fa-tools icon" style="color:#e67e22;"></i>
                        <span class="value"><%= serviceRequests != null ? serviceRequests : 0 %></span>
                        <span class="label">Yêu cầu dịch vụ</span>
                    </div>

                    <div class="stat-card">
                        <i class="fas fa-bell icon" style="color:#3498db;"></i>
                        <span class="value"><%= notifications != null ? notifications : 0 %></span>
                        <span class="label">Thông báo mới</span>
                    </div>

                    <div class="stat-card">
                        <i class="fas fa-home icon" style="color:#2ecc71;"></i>
                        <span class="value">1</span>
                        <span class="label">Căn hộ đang ở</span>
                    </div>

                </div>

                <div class="data-section">

                    <div class="panel">

                        <h3>Thông tin căn hộ</h3>

                        <table>

                            <tr>
                                <th>Căn hộ</th>
                                <th>Tầng</th>
                                <th>Trạng thái</th>
                            </tr>

                            <tr>
                                <td>A101</td>
                                <td>10</td>
                                <td>Đang thuê</td>
                            </tr>

                        </table>

                    </div>

                    <div class="panel">

                        <h3>Thao tác nhanh</h3>

                        <a href="<%=ctx%>/tenant/bills" class="btn-action" style="background:#27ae60;">
                            <i class="fas fa-credit-card"></i> Thanh toán hóa đơn
                        </a>

                        <a href="<%=ctx%>/tenant/request" class="btn-action" style="background:#e67e22;">
                            <i class="fas fa-tools"></i> Gửi yêu cầu dịch vụ
                        </a>

                    </div>

                </div>

            </div>

        </div>

    </body>
</html>