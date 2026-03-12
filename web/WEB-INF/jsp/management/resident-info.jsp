<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="com.chungcu.model.Apartment" %>
<%@ page import="com.chungcu.model.Resident" %>
<%@ page isELIgnored="true" %>
<%! public String getResidentsHtml(List<Resident> residents) {
    if (residents == null || residents.isEmpty()) {
    return "<span class='empty-text'>Chưa có cư dân</span>";
    }
    StringBuilder sb = new StringBuilder("<div class='member-list'>");
        for (Resident r : residents) {
        String name = r.getFullName() != null ? r.getFullName() : "N/A";
        String rel = r.getRelationship() != null ? r.getRelationship() : "";
        sb.append("<div class='member-item'>")
            .append("<i class='fas fa-user'></i> ")
            .append("<div>")
                .append("<div class='member-name'>").append(name.replace("`",
                    "\\`").replace("$", "\\$")).append("</div>")
                .append("<div class='member-meta'>").append(rel.replace("`", "\\`").replace("$",
                    "\\$")).append("</div>")
                .append("</div>")
            .append("</div>");
        }
        sb.append("</div>");
    return sb.toString();
    }

    public String escapeJs(String str) {
    if (str == null) return "";
    return str.replace("\\", "\\\\").replace("\"", "\\\"").replace("\n", "").replace("\r", "");
    }
%>
<% String ctx=request.getContextPath(); String q = request.getParameter("q"); List<Apartment> apartments = (List<Apartment>)
        request.getAttribute("apartments");
        String error = (String) request.getAttribute("error");

        List<Apartment> ownedList = new ArrayList<>();
                List<Apartment> rentedList = new ArrayList<>();

                        if (apartments != null) {
                        for (Apartment a : apartments) {
                        if (a.isRented()) {
                        rentedList.add(a);
                        } else {
                        ownedList.add(a);
                        }
                        }
                        }

                        int totalMembers = 0;
                        if (apartments != null) {
                        for (Apartment a : apartments) {
                        if (a.getResidents() != null) {
                        totalMembers += a.getResidents().size();
                        }
                        }
                        }
%>
<!DOCTYPE html>
<html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport"
              content="width=device-width, initial-scale=1.0">
        <title>Thông tin Cư dân | Apartment Pro</title>
        <link rel="stylesheet"
              href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <style>
            :root {
                --primary: #3498db;
                --dark: #2c3e50;
                --success: #27ae60;
                --danger: #e74c3c;
                --bg: #f8f9fa;
                --card-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
                --owner-color: #1565c0;
                --tenant-color: #e65100;
            }

            * {
                box-sizing: border-box;
            }

            body {
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                margin: 0;
                display: flex;
                background: var(--bg);
                min-height: 100vh;
                color: #333;
            }

            .main-content {
                flex-grow: 1;
                display: flex;
                flex-direction: column;
                min-width: 0;
            }

            .container {
                padding: 25px;
            }

            .alert-danger {
                background: #fef2f2;
                border-left: 4px solid var(--danger);
                padding: 15px;
                border-radius: 8px;
                margin-bottom: 20px;
                color: #991b1b;
            }

            .stats-bar {
                display: flex;
                gap: 16px;
                margin-bottom: 24px;
                flex-wrap: wrap;
            }

            .stat-card {
                background: white;
                border-radius: 14px;
                padding: 18px 22px;
                box-shadow: var(--card-shadow);
                display: flex;
                align-items: center;
                gap: 14px;
                min-width: 200px;
                flex: 1;
                transition: all 0.2s ease;
                cursor: pointer;
            }

            .stat-card:hover {
                transform: translateY(-2px);
                box-shadow: 0 6px 22px rgba(0, 0, 0, 0.12);
            }

            .stat-card.active {
                outline: 2px solid var(--primary);
                background: #f8fbff;
            }

            .stat-icon {
                width: 46px;
                height: 46px;
                border-radius: 12px;
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 1.2rem;
            }

            .stat-icon.blue {
                background: #e3f2fd;
                color: var(--owner-color);
            }

            .stat-icon.orange {
                background: #fff3e0;
                color: var(--tenant-color);
            }

            .stat-icon.green {
                background: #e8f5e9;
                color: var(--success);
            }

            .stat-info .number {
                font-size: 1.6rem;
                font-weight: 700;
                color: var(--dark);
                line-height: 1.2;
            }

            .stat-info .label {
                font-size: 0.82rem;
                color: #888;
                margin-top: 2px;
            }

            .card {
                background: white;
                padding: 30px;
                border-radius: 16px;
                box-shadow: var(--card-shadow);
            }

            .card-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 30px;
                gap: 20px;
                flex-wrap: wrap;
            }

            .page-title {
                margin: 0;
                font-size: 1.6rem;
                font-weight: 700;
                color: var(--dark);
                display: flex;
                align-items: center;
                gap: 10px;
            }

            .page-title i {
                color: var(--primary);
            }

                        .search-box {
                position: relative;
                width: 100%;
                max-width: 480px;
                display: flex;
                align-items: center;
                gap: 8px;
            }

            .search-box input {
                flex: 1;
                min-width: 220px;
                width: 100%;
                padding: 12px 15px 12px 42px;
                border-radius: 10px;
                border: 1px solid #dee2e6;
                outline: none;
                transition: all 0.2s;
            }

            .search-box input:focus {
                border-color: var(--primary);
                box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.1);
            }

            .search-box i {
                position: absolute;
                left: 15px;
                top: 14px;
                color: #999;
            }

            
            .btn-search {
                padding: 10px 16px;
                border: none;
                border-radius: 10px;
                background: var(--primary);
                color: #fff;
                font-weight: 600;
                cursor: pointer;
            }.section-note {
                margin: -8px 0 20px;
                color: #6c757d;
                font-size: 14px;
            }

            table {
                width: 100%;
                border-collapse: collapse;
            }

            th {
                padding: 15px;
                background: #fafafa;
                font-size: 0.75rem;
                text-transform: uppercase;
                border-bottom: 2px solid #eee;
                text-align: left;
                color: #666;
            }

            td {
                padding: 18px 15px;
                border-bottom: 1px solid #f1f1f1;
                font-size: 14px;
                vertical-align: top;
            }

            .badge {
                padding: 4px 10px;
                border-radius: 6px;
                font-size: 0.7rem;
                font-weight: 700;
                text-transform: uppercase;
                display: inline-flex;
                align-items: center;
                gap: 4px;
            }

            .badge-owner {
                background: #e3f2fd;
                color: var(--owner-color);
            }

            .badge-tenant {
                background: #fff3e0;
                color: var(--tenant-color);
            }

            .badge-rented {
                background: #fce4ec;
                color: #c62828;
            }

            .badge-own {
                background: #e8f5e9;
                color: #2e7d32;
            }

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
                flex-shrink: 0;
            }

            .user-avatar.blue {
                background: #e3f2fd;
                color: var(--owner-color);
            }

            .user-avatar.orange {
                background: #fff3e0;
                color: var(--tenant-color);
            }

            .member-list {
                display: flex;
                flex-direction: column;
                gap: 10px;
            }

            .member-item {
                display: flex;
                align-items: flex-start;
                gap: 8px;
            }

            .member-item i {
                color: #ccc;
                margin-top: 3px;
                font-size: 12px;
            }

            .member-name {
                font-weight: 600;
                color: var(--dark);
                font-size: 13.5px;
            }

            .member-meta {
                color: #888;
                font-size: 12px;
            }

            .empty-text {
                color: #bbb;
                font-style: italic;
            }
        </style>
    </head>

    <body>
        <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />

        <div class="main-content">
            <jsp:include page="/WEB-INF/jsp/common/header.jsp" />

            <div class="container">
                <% if (error !=null) { %>
                <div class="alert-danger"><i
                        class="fas fa-exclamation-circle"></i>
                    <%= error %>
                </div>
                <% } %>

                <div class="stats-bar">
                    <div class="stat-card active"
                         id="card-owned"
                         onclick="switchMode('owned')">
                        <div class="stat-icon blue"><i
                                class="fas fa-home"></i></div>
                        <div class="stat-info">
                            <div class="number">
                                <%= ownedList.size() %>
                            </div>
                            <div class="label">Căn hộ chính chủ
                            </div>
                        </div>
                    </div>
                    <div class="stat-card" id="card-rented"
                         onclick="switchMode('rented')">
                        <div class="stat-icon orange"><i
                                class="fas fa-key"></i></div>
                        <div class="stat-info">
                            <div class="number">
                                <%= rentedList.size() %>
                            </div>
                            <div class="label">Căn hộ đang thuê
                            </div>
                        </div>
                    </div>
                    <div class="stat-card" id="card-all"
                         onclick="switchMode('all')">
                        <div class="stat-icon green"><i
                                class="fas fa-users"></i></div>
                        <div class="stat-info">
                            <div class="number">
                                <%= totalMembers %>
                            </div>
                            <div class="label">Tổng cư dân</div>
                        </div>
                    </div>
                </div>

                <div class="card">
                    <div class="card-header">
                        <h2 class="page-title"><i
                                class="fas fa-id-card"></i> Danh
                            sách chi tiết cư dân</h2>
                        <form class="search-box" action="<%= ctx %>/management/resident-info" method="get">
                            <i class="fas fa-search"></i>
                            <input type="text" id="searchInput" name="q" value="<%= q != null ? q : "" %>" placeholder="Tìm căn hộ, tên...">
                            <button type="submit" class="btn-search">Tìm kiếm</button>
                        </form>
                    </div>

                    <div class="section-note" id="sectionNote">
                        Đang hiển thị danh sách căn hộ chủ sở
                        hữu và các thành viên.
                    </div>

                    <div class="table-responsive">
                        <table id="userTable">
                            <thead id="tableHead"></thead>
                            <tbody id="tableBody"></tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>

        <script>
            const ownedData = [
            <% 
            for (int i = 0; i < ownedList.size(); i++) {
            Apartment a = ownedList.get(i);
            String oName = a.getOwner() != null ? a.getOwner().getFullName() : "";
            String oPhone = a.getOwner() != null ? a.getOwner().getPhone() : "";
            String rHtml = getResidentsHtml(a.getResidents());
            %>
            {
            "number": "<%= escapeJs(a.getNumber()) %>",
                    "floor": "<%= a.getFloor() %>",
                    "area": "<%= a.getArea() %>",
                    "ownerName": "<%= escapeJs(oName) %>",
                    "ownerPhone": "<%= escapeJs(oPhone) %>",
                    "residentsHtml": "<%= escapeJs(rHtml) %>"
            } <%= i < ownedList.size() - 1 ? "," : "" %>
            <% } %>
            ];
            const rentedData = [
            <% 
            for (int i = 0; i < rentedList.size(); i++) {
            Apartment a = rentedList.get(i);
            String oName = a.getOwner() != null ? a.getOwner().getFullName() : "";
            String tName = a.getTenantRep() != null ? a.getTenantRep().getFullName() : "";
            String tPhone = a.getTenantRep() != null ? a.getTenantRep().getPhone() : "";
            String rHtml = getResidentsHtml(a.getResidents());
            %>
            {
            "number": "<%= escapeJs(a.getNumber()) %>",
                    "floor": "<%= a.getFloor() %>",
                    "area": "<%= a.getArea() %>",
                    "ownerName": "<%= escapeJs(oName) %>",
                    "tenantName": "<%= escapeJs(tName) %>",
                    "tenantPhone": "<%= escapeJs(tPhone) %>",
                    "residentsHtml": "<%= escapeJs(rHtml) %>"
            } <%= i < rentedList.size() - 1 ? "," : "" %>
            <% } %>
            ];
            let activeMode = 'owned';
            function switchMode(mode) {
            activeMode = mode;
            document.querySelectorAll('.stat-card').forEach(c => c.classList.remove('active'));
            const card = document.getElementById('card-' + mode);
            if (card) card.classList.add('active');
            renderTable();
            }

            function renderTable() {
            const head = document.getElementById('tableHead');
            const body = document.getElementById('tableBody');
            const note = document.getElementById('sectionNote');
            let headHtml = '';
            let bodyHtml = '';
            let data = [];
            if (activeMode === 'owned') data = ownedData;
            else if (activeMode === 'rented') data = rentedData;
            else data = [...ownedData, ...rentedData];
            if (activeMode === 'owned') {
            if (note) note.textContent = "Hiển thị căn hộ chính chủ và cư dân cư trú.";
            headHtml = `<tr><th>CĂN HỘ</th><th>DIỆN TÍCH</th><th>CHỦ HỘ</th><th>THÀNH VIÊN GIA ĐÌNH</th></tr>`;
            data.forEach(item => {
            bodyHtml += `<tr class="user-row">
            <td>
                <strong>Phòng ${item.number}</strong><br>
                <span class="badge badge-own">CHÍNH CHỦ</span>
            </td>
            <td>${item.area} m²</td>
            <td>
                <div class="user-block">
                    <div class="user-avatar blue"><i class="fas fa-user-tie"></i></div>
                        <div>
                            <div class="member-name">${item.ownerName || 'Chưa có'}</div>
                            <div class="member-meta">${item.ownerPhone || ''}</div>
                        </div>
                </div>
            </td>
            <td>${item.residentsHtml}</td>
            </tr>`;
            });
            } else if (activeMode === 'rented') {
            if (note) note.textContent = "Hiển thị căn hộ đang cho thuê và người đại diện thuê.";
            headHtml = `<tr><th>CĂN HỘ</th><th>DIỆN TÍCH</th><th>CHỦ SỞ HỮU</th><th>ĐẠI DIỆN THUÊ</th><th>CƯ DÂN ĐANG Ở</th></tr>`;
            data.forEach(item => {
            bodyHtml += `<tr class="user-row">
            <td>
                <strong>Phòng ${item.number}</strong><br>
                <span class="badge badge-rented">ĐANG THUÊ</span>
            </td>
            <td>${item.area} m²</td>
            <td>${item.ownerName || 'N/A'}</td>
            <td>
            <div class="user-block">
                <div class="user-avatar orange"><i class="fas fa-handshake"></i></div>
                <div>
                    <div class="member-name">${item.tenantName || 'Chưa có'}</div>
                    <div class="member-meta">${item.tenantPhone || ''}</div>
                </div>
            </div>
            </td>
            <td>${item.residentsHtml}</td>
            </tr>`;
            });
            } else {
            if (note) note.textContent = "Hiển thị tất cả căn hộ và cư dân cư trú.";
            headHtml = `<tr><th>CĂN HỘ</th><th>DIỆN TÍCH</th><th>CHỦ SỞ HỮU / ĐẠI DIỆN THUÊ</th><th>CƯ DÂN ĐANG Ở</th></tr>`;
            data.forEach(item => {
            let badge = item.tenantName ? '<span class="badge badge-rented">ĐANG THUÊ</span>' : '<span class="badge badge-own">CHÍNH CHỦ</span>';
            let repHtml = item.tenantName ?
                `<div class="user-block">
                <div class="user-avatar orange"><i class="fas fa-handshake"></i></div>
                <div>
                <div class="member-name">${item.tenantName}</div>
                <div class="member-meta">Đại diện thuê ${item.tenantPhone ? ' - ' + item.tenantPhone : ''}</div>
                </div>
                </div>` :
                `<div class="user-block">
                <div class="user-avatar blue"><i class="fas fa-user-tie"></i></div>
                <div>
                <div class="member-name">${item.ownerName || 'Chưa có'}</div>
                <div class="member-meta">Chủ sở hữu ${item.ownerPhone ? ' - ' + item.ownerPhone : ''}</div>
                </div>
                </div>`;
                bodyHtml += `<tr class="user-row">
                <td>
                <strong>Phòng ${item.number}</strong><br>
                ${badge}
                </td>
                <td>${item.area} m²</td>
                <td>
                    ${repHtml}
                </td>
                    <td>${item.residentsHtml}</td>
                </tr>`;
            });
            }

            if (head) head.innerHTML = headHtml;
            if (body) body.innerHTML = bodyHtml;
            filterTable();
            }

            function filterTable() {
                const input = document.getElementById('searchInput');
                if (!input) return;
                const filter = input.value.toLowerCase();
                const rows = document.querySelectorAll('#tableBody .user-row');
                rows.forEach(row => {
                const textContent = row.textContent.toLowerCase();
                if (textContent.includes(filter)) {
                        row.style.display = '';
                        } else {
                        row.style.display = 'none';
                    }
                });
            }

            document.addEventListener('DOMContentLoaded', renderTable);
        </script>
    </body>

</html>
