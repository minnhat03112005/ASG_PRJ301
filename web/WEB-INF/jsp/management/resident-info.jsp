<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.chungcu.model.Apartment" %>
<%@ page import="com.chungcu.model.Resident" %>
<%
    String ctx = request.getContextPath();
    List<Apartment> apartments = (List<Apartment>) request.getAttribute("apartments");
    String error = (String) request.getAttribute("error");

    // Tách hai danh sách: căn hộ thường và căn hộ cho thuê
    List<Apartment> ownedList = new java.util.ArrayList<>();
    List<Apartment> rentedList = new java.util.ArrayList<>();
    if (apartments != null) {
        for (Apartment a : apartments) {
            if (a.isRented()) {
                rentedList.add(a);
            } else {
                ownedList.add(a);
            }
        }
    }
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thông tin Chủ hộ & Cho thuê | Apartment Pro</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root {
            --primary:   #16a085;
            --owner-color: #1565c0;
            --tenant-color: #e65100;
            --dark:       #2c3e50;
            --success:    #27ae60;
            --danger:     #e74c3c;
            --bg:         #f0f4f8;
            --card-shadow: 0 4px 24px rgba(0,0,0,0.08);
        }

        * { box-sizing: border-box; }

        body {
            font-family: 'Segoe UI', sans-serif;
            margin: 0;
            background: var(--bg);
            color: #333;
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

        .container {
            max-width: 1400px;
            margin: auto;
        }

        /* ===== PAGE HEADER ===== */
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 28px;
            flex-wrap: wrap;
            gap: 14px;
        }

        .page-title {
            font-size: 1.6rem;
            font-weight: 700;
            color: var(--dark);
            display: flex;
            align-items: center;
            gap: 12px;
            margin: 0;
        }

        .page-title .icon-circle {
            width: 44px;
            height: 44px;
            border-radius: 12px;
            background: linear-gradient(135deg, var(--primary), #0d7a63);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 1.1rem;
        }

        /* ===== STATS BAR ===== */
        .stats-bar {
            display: flex;
            gap: 16px;
            margin-bottom: 28px;
            flex-wrap: wrap;
        }

        .stat-card {
            background: white;
            border-radius: 14px;
            padding: 18px 24px;
            box-shadow: var(--card-shadow);
            display: flex;
            align-items: center;
            gap: 16px;
            min-width: 180px;
            flex: 1;
        }

        .stat-icon {
            width: 48px;
            height: 48px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.3rem;
        }

        .stat-icon.blue  { background: #e3f2fd; color: var(--owner-color); }
        .stat-icon.orange{ background: #fff3e0; color: var(--tenant-color); }
        .stat-icon.green { background: #e8f5e9; color: var(--success); }

        .stat-info .number { font-size: 1.8rem; font-weight: 700; color: var(--dark); }
        .stat-info .label  { font-size: 0.8rem; color: #888; margin-top: 2px; }

        /* ===== SEARCH + TAB ===== */
        .toolbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            gap: 16px;
            flex-wrap: wrap;
        }

        .search-box {
            position: relative;
            flex: 1;
            max-width: 380px;
        }

        .search-box input {
            width: 100%;
            padding: 11px 14px 11px 42px;
            border-radius: 10px;
            border: 1px solid #dee2e6;
            font-size: 0.9rem;
            outline: none;
            transition: border-color 0.2s;
        }

        .search-box input:focus { border-color: var(--primary); }

        .search-box i {
            position: absolute;
            left: 14px;
            top: 13px;
            color: #999;
        }

        .tab-group {
            display: flex;
            background: white;
            border-radius: 10px;
            padding: 4px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.06);
            gap: 4px;
        }

        .tab-btn {
            padding: 9px 20px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
            font-size: 0.85rem;
            transition: all 0.2s;
            color: #666;
            background: transparent;
        }

        .tab-btn.active {
            background: var(--primary);
            color: white;
            box-shadow: 0 3px 10px rgba(22,160,133,0.35);
        }

        /* ===== CARD ===== */
        .card {
            background: white;
            border-radius: 16px;
            box-shadow: var(--card-shadow);
            overflow: hidden;
            margin-bottom: 16px;
        }

        .section-title {
            padding: 20px 24px 0 24px;
            font-size: 1.1rem;
            font-weight: 700;
            color: var(--dark);
            display: flex;
            align-items: center;
            gap: 10px;
        }

        /* ===== TABLE ===== */
        table {
            width: 100%;
            border-collapse: collapse;
        }

        thead th {
            padding: 14px 16px;
            background: #f8fafb;
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            color: #888;
            border-bottom: 2px solid #f0f0f0;
            text-align: left;
        }

        tbody td {
            padding: 16px;
            border-bottom: 1px solid #f5f5f5;
            font-size: 0.9rem;
            vertical-align: top;
        }

        tbody tr:last-child td { border-bottom: none; }

        tbody tr:hover { background: #fafcfc; }

        /* ===== BADGES ===== */
        .badge {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            padding: 5px 11px;
            border-radius: 6px;
            font-size: 0.72rem;
            font-weight: 700;
            text-transform: uppercase;
        }

        .badge-owner  { background: #e3f2fd; color: var(--owner-color); }
        .badge-tenant { background: #fff3e0; color: var(--tenant-color); }
        .badge-rented { background: #fce4ec; color: #c62828; }
        .badge-own    { background: #e8f5e9; color: #2e7d32; }

        /* ===== USER INFO BLOCK ===== */
        .user-block {
            display: flex;
            align-items: flex-start;
            gap: 10px;
        }

        .user-avatar {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1rem;
            flex-shrink: 0;
        }

        .user-avatar.blue   { background: #e3f2fd; color: var(--owner-color); }
        .user-avatar.orange { background: #fff3e0; color: var(--tenant-color); }

        .user-name  { font-weight: 600; color: var(--dark); }
        .user-meta  { font-size: 0.78rem; color: #888; margin-top: 2px; }

        /* ===== MEMBERS LIST ===== */
        .member-chips {
            display: flex;
            flex-wrap: wrap;
            gap: 6px;
        }

        .member-chip {
            background: #f3f4f6;
            border-radius: 20px;
            padding: 4px 12px;
            font-size: 0.78rem;
            color: #555;
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .member-chip i { color: #888; font-size: 0.7rem; }

        .no-data {
            color: #bbb;
            font-style: italic;
            font-size: 0.85rem;
        }

        /* ===== SECTION HIDDEN ===== */
        .tab-section { display: none; }
        .tab-section.active { display: block; }

        /* ===== EMPTY STATE ===== */
        .empty-state {
            text-align: center;
            padding: 50px 20px;
            color: #bbb;
        }

        .empty-state i { font-size: 3rem; margin-bottom: 12px; }
        .empty-state p { font-size: 0.95rem; }

        /* ===== RENT INFO COLUMN (for rented table) ===== */
        .dual-info { display: flex; flex-direction: column; gap: 10px; }

        .alert-err {
            background: #fef2f2;
            border-left: 4px solid var(--danger);
            padding: 14px 16px;
            border-radius: 8px;
            margin-bottom: 20px;
            color: #991b1b;
            font-size: 0.9rem;
        }
    </style>
</head>
<body>
<div class="app-layout">
    <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />

    <div class="main-content">
        <jsp:include page="/WEB-INF/jsp/common/header.jsp" />

        <div class="container">

            <% if (error != null) { %>
            <div class="alert-err"><i class="fas fa-exclamation-circle"></i> <%= error %></div>
            <% } %>

            <!-- Page Header -->
            <div class="page-header">
                <h1 class="page-title">
                    <span class="icon-circle"><i class="fas fa-users"></i></span>
                    Thông tin Chủ hộ &amp; Cho thuê
                </h1>
            </div>

            <!-- Stats Bar -->
            <div class="stats-bar">
                <div class="stat-card">
                    <div class="stat-icon blue"><i class="fas fa-home"></i></div>
                    <div class="stat-info">
                        <div class="number"><%= ownedList.size() %></div>
                        <div class="label">Căn hộ chủ sở hữu</div>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon orange"><i class="fas fa-key"></i></div>
                    <div class="stat-info">
                        <div class="number"><%= rentedList.size() %></div>
                        <div class="label">Căn hộ cho thuê</div>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon green"><i class="fas fa-users"></i></div>
                    <div class="stat-info">
                        <div class="number">
                            <%
                                int totalMembers = 0;
                                if (apartments != null) {
                                    for (Apartment a : apartments) {
                                        totalMembers += a.getResidents().size();
                                    }
                                }
                            %>
                            <%= totalMembers %>
                        </div>
                        <div class="label">Tổng thành viên</div>
                    </div>
                </div>
            </div>

            <!-- Toolbar: Search + Tabs -->
            <div class="toolbar">
                <div class="search-box">
                    <i class="fas fa-search"></i>
                    <input type="text" id="searchInput" placeholder="Tìm số phòng, tên chủ hộ..."
                           oninput="filterRows()">
                </div>
                <div class="tab-group">
                    <button class="tab-btn active" onclick="switchTab('owned', this)">
                        <i class="fas fa-home"></i> Chủ hộ (<%= ownedList.size() %>)
                    </button>
                    <button class="tab-btn" onclick="switchTab('rented', this)">
                        <i class="fas fa-key"></i> Cho thuê (<%= rentedList.size() %>)
                    </button>
                    <button class="tab-btn" onclick="switchTab('all', this)">
                        <i class="fas fa-list"></i> Tất cả (<%= apartments != null ? apartments.size() : 0 %>)
                    </button>
                </div>
            </div>

            <!-- ========== TAB: CHỦ HỘ ========== -->
            <div id="tab-owned" class="tab-section active">
                <div class="card">
                    <div class="section-title">
                        <i class="fas fa-home" style="color: var(--owner-color);"></i>
                        Danh sách căn hộ – Chủ hộ sở hữu
                    </div>
                    <table>
                        <thead>
                            <tr>
                                <th>Phòng</th>
                                <th>Diện tích</th>
                                <th>Chủ hộ</th>
                                <th>Thành viên trong căn hộ</th>
                            </tr>
                        </thead>
                        <tbody id="owned-tbody">
                        <% if (ownedList.isEmpty()) { %>
                            <tr>
                                <td colspan="4">
                                    <div class="empty-state">
                                        <i class="fas fa-home"></i>
                                        <p>Chưa có căn hộ chủ sở hữu nào.</p>
                                    </div>
                                </td>
                            </tr>
                        <% } else { for (Apartment a : ownedList) { %>
                            <tr class="data-row">
                                <td>
                                    <strong>Phòng <%= a.getNumber() %></strong>
                                    <div style="font-size:0.78rem; color:#888; margin-top:3px;">
                                        Tầng <%= a.getFloor() %>
                                    </div>
                                    <span class="badge badge-own" style="margin-top:6px;">
                                        <i class="fas fa-check-circle"></i> Sở hữu
                                    </span>
                                </td>
                                <td><%= a.getArea() %> m²</td>
                                <td>
                                    <% if (a.getOwner() != null) { %>
                                    <div class="user-block">
                                        <div class="user-avatar blue">
                                            <i class="fas fa-user-tie"></i>
                                        </div>
                                        <div>
                                            <div class="user-name"><%= a.getOwner().getFullName() %></div>
                                            <div class="user-meta">
                                                <i class="fas fa-at"></i> <%= a.getOwner().getUsername() %>
                                            </div>
                                            <% if (a.getOwner().getPhone() != null && !a.getOwner().getPhone().isEmpty()) { %>
                                            <div class="user-meta">
                                                <i class="fas fa-phone"></i> <%= a.getOwner().getPhone() %>
                                            </div>
                                            <% } %>
                                            <span class="badge badge-owner" style="margin-top:5px;">
                                                <i class="fas fa-crown"></i> Chủ hộ
                                            </span>
                                        </div>
                                    </div>
                                    <% } else { %>
                                    <span class="no-data">Chưa có chủ hộ</span>
                                    <% } %>
                                </td>
                                <td>
                                    <% if (a.getResidents() != null && !a.getResidents().isEmpty()) { %>
                                    <div class="member-chips">
                                        <% for (Resident r : a.getResidents()) { %>
                                        <div class="member-chip" title="<%= r.getIdCard() != null ? "CCCD: " + r.getIdCard() : "" %>">
                                            <i class="fas fa-user"></i>
                                            <strong><%= r.getFullName() %></strong>
                                            <% if (r.getRelationship() != null && !r.getRelationship().isEmpty()) { %>
                                            &nbsp;· <%= r.getRelationship() %>
                                            <% } %>
                                            <% if (r.getPhone() != null && !r.getPhone().isEmpty()) { %>
                                            &nbsp;· <i class="fas fa-phone" style="font-size:0.65rem;"></i> <%= r.getPhone() %>
                                            <% } %>
                                        </div>
                                        <% } %>
                                    </div>
                                    <% } else { %>
                                    <span class="no-data">Chưa có thành viên</span>
                                    <% } %>
                                </td>
                            </tr>
                        <% }} %>
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- ========== TAB: CHO THUÊ ========== -->
            <div id="tab-rented" class="tab-section">
                <div class="card">
                    <div class="section-title">
                        <i class="fas fa-key" style="color: var(--tenant-color);"></i>
                        Danh sách căn hộ – Cho thuê
                    </div>
                    <table>
                        <thead>
                            <tr>
                                <th>Phòng</th>
                                <th>Diện tích</th>
                                <th>Chủ sở hữu</th>
                                <th>Người đại diện thuê</th>
                                <th>Thành viên trong căn hộ</th>
                            </tr>
                        </thead>
                        <tbody id="rented-tbody">
                        <% if (rentedList.isEmpty()) { %>
                            <tr>
                                <td colspan="5">
                                    <div class="empty-state">
                                        <i class="fas fa-key"></i>
                                        <p>Chưa có căn hộ cho thuê nào.</p>
                                    </div>
                                </td>
                            </tr>
                        <% } else { for (Apartment a : rentedList) { %>
                            <tr class="data-row">
                                <td>
                                    <strong>Phòng <%= a.getNumber() %></strong>
                                    <div style="font-size:0.78rem; color:#888; margin-top:3px;">
                                        Tầng <%= a.getFloor() %>
                                    </div>
                                    <span class="badge badge-rented" style="margin-top:6px;">
                                        <i class="fas fa-key"></i> Cho thuê
                                    </span>
                                </td>
                                <td><%= a.getArea() %> m²</td>
                                <!-- Chủ sở hữu -->
                                <td>
                                    <% if (a.getOwner() != null) { %>
                                    <div class="user-block">
                                        <div class="user-avatar blue">
                                            <i class="fas fa-user-tie"></i>
                                        </div>
                                        <div>
                                            <div class="user-name"><%= a.getOwner().getFullName() %></div>
                                            <div class="user-meta">
                                                <i class="fas fa-at"></i> <%= a.getOwner().getUsername() %>
                                            </div>
                                            <% if (a.getOwner().getPhone() != null && !a.getOwner().getPhone().isEmpty()) { %>
                                            <div class="user-meta">
                                                <i class="fas fa-phone"></i> <%= a.getOwner().getPhone() %>
                                            </div>
                                            <% } %>
                                            <span class="badge badge-owner" style="margin-top:5px;">
                                                <i class="fas fa-crown"></i> Chủ sở hữu
                                            </span>
                                        </div>
                                    </div>
                                    <% } else { %>
                                    <span class="no-data">Chưa xác định</span>
                                    <% } %>
                                </td>
                                <!-- Người đại diện thuê -->
                                <td>
                                    <% if (a.getTenantRep() != null) { %>
                                    <div class="user-block">
                                        <div class="user-avatar orange">
                                            <i class="fas fa-user"></i>
                                        </div>
                                        <div>
                                            <div class="user-name"><%= a.getTenantRep().getFullName() %></div>
                                            <div class="user-meta">
                                                <i class="fas fa-at"></i> <%= a.getTenantRep().getUsername() %>
                                            </div>
                                            <% if (a.getTenantRep().getPhone() != null && !a.getTenantRep().getPhone().isEmpty()) { %>
                                            <div class="user-meta">
                                                <i class="fas fa-phone"></i> <%= a.getTenantRep().getPhone() %>
                                            </div>
                                            <% } %>
                                            <span class="badge badge-tenant" style="margin-top:5px;">
                                                <i class="fas fa-handshake"></i> Đại diện thuê
                                            </span>
                                        </div>
                                    </div>
                                    <% } else { %>
                                    <span class="no-data">Chưa có đại diện</span>
                                    <% } %>
                                </td>
                                <!-- Thành viên -->
                                <td>
                                    <% if (a.getResidents() != null && !a.getResidents().isEmpty()) { %>
                                    <div class="member-chips">
                                        <% for (Resident r : a.getResidents()) { %>
                                        <div class="member-chip" title="<%= r.getIdCard() != null ? "CCCD: " + r.getIdCard() : "" %>">
                                            <i class="fas fa-user"></i>
                                            <strong><%= r.getFullName() %></strong>
                                            <% if (r.getRelationship() != null && !r.getRelationship().isEmpty()) { %>
                                            &nbsp;· <%= r.getRelationship() %>
                                            <% } %>
                                            <% if (r.getPhone() != null && !r.getPhone().isEmpty()) { %>
                                            &nbsp;· <i class="fas fa-phone" style="font-size:0.65rem;"></i> <%= r.getPhone() %>
                                            <% } %>
                                        </div>
                                        <% } %>
                                    </div>
                                    <% } else { %>
                                    <span class="no-data">Chưa có thành viên</span>
                                    <% } %>
                                </td>
                            </tr>
                        <% }} %>
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- ========== TAB: TẤT CẢ ========== -->
            <div id="tab-all" class="tab-section">
                <div class="card">
                    <div class="section-title">
                        <i class="fas fa-list" style="color: var(--primary);"></i>
                        Toàn bộ căn hộ
                    </div>
                    <table>
                        <thead>
                            <tr>
                                <th>Phòng</th>
                                <th>Diện tích</th>
                                <th>Loại</th>
                                <th>Chủ sở hữu</th>
                                <th>Đại diện thuê</th>
                                <th>Thành viên</th>
                            </tr>
                        </thead>
                        <tbody id="all-tbody">
                        <% if (apartments == null || apartments.isEmpty()) { %>
                            <tr>
                                <td colspan="6">
                                    <div class="empty-state">
                                        <i class="fas fa-building"></i>
                                        <p>Chưa có dữ liệu căn hộ.</p>
                                    </div>
                                </td>
                            </tr>
                        <% } else { for (Apartment a : apartments) { %>
                            <tr class="data-row">
                                <td>
                                    <strong>Phòng <%= a.getNumber() %></strong>
                                    <div style="font-size:0.78rem; color:#888; margin-top:2px;">Tầng <%= a.getFloor() %></div>
                                </td>
                                <td><%= a.getArea() %> m²</td>
                                <td>
                                    <% if (a.isRented()) { %>
                                    <span class="badge badge-rented"><i class="fas fa-key"></i> Cho thuê</span>
                                    <% } else { %>
                                    <span class="badge badge-own"><i class="fas fa-home"></i> Sở hữu</span>
                                    <% } %>
                                </td>
                                <td>
                                    <% if (a.getOwner() != null) { %>
                                    <div class="user-block">
                                        <div class="user-avatar blue"><i class="fas fa-user-tie"></i></div>
                                        <div>
                                            <div class="user-name"><%= a.getOwner().getFullName() %></div>
                                            <div class="user-meta"><i class="fas fa-at"></i> <%= a.getOwner().getUsername() %></div>
                                            <% if (a.getOwner().getPhone() != null && !a.getOwner().getPhone().isEmpty()) { %>
                                            <div class="user-meta"><i class="fas fa-phone"></i> <%= a.getOwner().getPhone() %></div>
                                            <% } %>
                                        </div>
                                    </div>
                                    <% } else { %><span class="no-data">–</span><% } %>
                                </td>
                                <td>
                                    <% if (a.getTenantRep() != null) { %>
                                    <div class="user-block">
                                        <div class="user-avatar orange"><i class="fas fa-user"></i></div>
                                        <div>
                                            <div class="user-name"><%= a.getTenantRep().getFullName() %></div>
                                            <div class="user-meta"><i class="fas fa-at"></i> <%= a.getTenantRep().getUsername() %></div>
                                            <% if (a.getTenantRep().getPhone() != null && !a.getTenantRep().getPhone().isEmpty()) { %>
                                            <div class="user-meta"><i class="fas fa-phone"></i> <%= a.getTenantRep().getPhone() %></div>
                                            <% } %>
                                        </div>
                                    </div>
                                    <% } else { %><span class="no-data">–</span><% } %>
                                </td>
                                <td>
                                    <% if (a.getResidents() != null && !a.getResidents().isEmpty()) { %>
                                    <div class="member-chips">
                                        <% for (Resident r : a.getResidents()) { %>
                                        <div class="member-chip">
                                            <i class="fas fa-user"></i>
                                            <strong><%= r.getFullName() %></strong>
                                            <% if (r.getRelationship() != null && !r.getRelationship().isEmpty()) { %>
                                            &nbsp;· <%= r.getRelationship() %>
                                            <% } %>
                                        </div>
                                        <% } %>
                                    </div>
                                    <% } else { %><span class="no-data">–</span><% } %>
                                </td>
                            </tr>
                        <% }} %>
                        </tbody>
                    </table>
                </div>
            </div>

        </div><!-- /container -->
    </div><!-- /main-content -->
</div><!-- /app-layout -->

<script>
    let activeTab = 'owned';

    function switchTab(tabName, btn) {
        // Hide all sections
        document.querySelectorAll('.tab-section').forEach(s => s.classList.remove('active'));
        document.querySelectorAll('.tab-btn').forEach(b => b.classList.remove('active'));

        // Show selected
        document.getElementById('tab-' + tabName).classList.add('active');
        btn.classList.add('active');
        activeTab = tabName;

        // Re-apply search filter
        filterRows();
    }

    function filterRows() {
        const q = document.getElementById('searchInput').value.toLowerCase();
        const section = document.getElementById('tab-' + activeTab);
        if (!section) return;
        const rows = section.querySelectorAll('tr.data-row');
        rows.forEach(row => {
            row.style.display = row.textContent.toLowerCase().includes(q) ? '' : 'none';
        });
    }
</script>
</body>
</html>
