<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.util.List" %>
        <%@ page import="com.chungcu.model.Apartment" %>
            <%@ page import="com.chungcu.model.Block" %>
                <%@ page import="com.chungcu.model.User" %>
                    <%@ page import="com.chungcu.model.Resident" %>
                        <% String ctx=request.getContextPath(); String msg=request.getParameter("msg"); String
                            openAptStr=request.getParameter("openApt"); String error=(String)
                            request.getAttribute("error"); List<Apartment> apartments = (List<Apartment>)
                                request.getAttribute("apartments");
                                List<Block> blocks = (List<Block>) request.getAttribute("blocks");
                                        List<User> owners = (List<User>) request.getAttribute("owners");
                                                List<User> tenants = (List<User>) request.getAttribute("tenants");
                                                        %>
                                                        <!DOCTYPE html>
                                                        <html>

                                                        <head>
                                                            <meta charset="UTF-8">
                                                            <title>Quản lý Căn hộ</title>
                                                            <style>
                                                                body {
                                                                    font-family: 'Segoe UI', Tahoma, sans-serif;
                                                                    margin: 0;
                                                                    background: #ecf0f1;
                                                                }

                                                                .nav {
                                                                    background: #34495e;
                                                                    padding: 10px 20px;
                                                                }

                                                                .nav a {
                                                                    color: white;
                                                                    text-decoration: none;
                                                                    margin-right: 20px;
                                                                    font-size: .95rem;
                                                                }

                                                                .nav a:hover {
                                                                    text-decoration: underline;
                                                                }

                                                                .container {
                                                                    max-width: 1200px;
                                                                    margin: 30px auto;
                                                                    padding: 0 20px;
                                                                }

                                                                .card {
                                                                    background: white;
                                                                    padding: 24px;
                                                                    border-radius: 8px;
                                                                    box-shadow: 0 2px 8px rgba(0, 0, 0, .08);
                                                                    margin-bottom: 20px;
                                                                }

                                                                h2 {
                                                                    color: #2c3e50;
                                                                    margin-top: 0;
                                                                }

                                                                table {
                                                                    width: 100%;
                                                                    border-collapse: collapse;
                                                                    margin-top: 16px;
                                                                    font-size: .9rem;
                                                                }

                                                                th,
                                                                td {
                                                                    padding: 9px 11px;
                                                                    text-align: left;
                                                                    border-bottom: 1px solid #ddd;
                                                                }

                                                                th {
                                                                    background: #34495e;
                                                                    color: white;
                                                                }

                                                                tr:hover {
                                                                    background: #f8f9fa;
                                                                }

                                                                .badge {
                                                                    padding: 2px 8px;
                                                                    border-radius: 12px;
                                                                    font-size: .8rem;
                                                                    font-weight: 600;
                                                                }

                                                                .badge-yes {
                                                                    background: #d5f5e3;
                                                                    color: #1e8449;
                                                                }

                                                                .badge-no {
                                                                    background: #eaeded;
                                                                    color: #7f8c8d;
                                                                }

                                                                .msg {
                                                                    padding: 10px;
                                                                    border-radius: 6px;
                                                                    margin-bottom: 16px;
                                                                }

                                                                .msg.ok {
                                                                    background: #d5f5e3;
                                                                    color: #1e8449;
                                                                }

                                                                .error {
                                                                    background: #fadbd8;
                                                                    color: #c0392b;
                                                                    padding: 10px;
                                                                    border-radius: 6px;
                                                                    margin-bottom: 16px;
                                                                }

                                                                .btn {
                                                                    padding: 8px 14px;
                                                                    border: none;
                                                                    border-radius: 6px;
                                                                    cursor: pointer;
                                                                    text-decoration: none;
                                                                    display: inline-block;
                                                                    font-size: .9rem;
                                                                }

                                                                .btn-primary {
                                                                    background: #2980b9;
                                                                    color: white;
                                                                }

                                                                .btn-success {
                                                                    background: #27ae60;
                                                                    color: white;
                                                                }

                                                                .btn-danger {
                                                                    background: #c0392b;
                                                                    color: white;
                                                                }

                                                                .btn-info {
                                                                    background: #8e44ad;
                                                                    color: white;
                                                                }

                                                                .btn-small {
                                                                    padding: 4px 9px;
                                                                    font-size: .82rem;
                                                                }

                                                                .modal {
                                                                    display: none;
                                                                    position: fixed;
                                                                    top: 0;
                                                                    left: 0;
                                                                    right: 0;
                                                                    bottom: 0;
                                                                    background: rgba(0, 0, 0, .5);
                                                                    z-index: 100;
                                                                    align-items: center;
                                                                    justify-content: center;
                                                                }

                                                                .modal.show {
                                                                    display: flex;
                                                                }

                                                                .modal-content {
                                                                    background: white;
                                                                    padding: 24px;
                                                                    border-radius: 8px;
                                                                    max-width: 500px;
                                                                    width: 94%;
                                                                    max-height: 92vh;
                                                                    overflow-y: auto;
                                                                }

                                                                .modal-content.wide {
                                                                    max-width: 720px;
                                                                }

                                                                .form-group {
                                                                    margin-bottom: 11px;
                                                                }

                                                                .form-group label {
                                                                    display: block;
                                                                    margin-bottom: 3px;
                                                                    font-weight: 500;
                                                                    font-size: .9rem;
                                                                }

                                                                .form-group input,
                                                                .form-group select {
                                                                    width: 100%;
                                                                    padding: 7px 9px;
                                                                    border: 1px solid #bdc3c7;
                                                                    border-radius: 6px;
                                                                    box-sizing: border-box;
                                                                }

                                                                .form-row {
                                                                    display: flex;
                                                                    gap: 12px;
                                                                }

                                                                .form-row .form-group {
                                                                    flex: 1;
                                                                }

                                                                .modal-actions {
                                                                    margin-top: 16px;
                                                                    display: flex;
                                                                    gap: 8px;
                                                                }

                                                                .detail-section {
                                                                    border: 1px solid #ddd;
                                                                    border-radius: 8px;
                                                                    padding: 14px 16px;
                                                                    margin-bottom: 16px;
                                                                }

                                                                .detail-section h4 {
                                                                    margin: 0 0 10px 0;
                                                                    color: #2c3e50;
                                                                    font-size: 1rem;
                                                                }

                                                                .detail-row {
                                                                    display: flex;
                                                                    gap: 6px 20px;
                                                                    flex-wrap: wrap;
                                                                    font-size: .92rem;
                                                                    margin-bottom: 4px;
                                                                }

                                                                .detail-label {
                                                                    color: #7f8c8d;
                                                                    min-width: 90px;
                                                                }

                                                                .detail-value {
                                                                    color: #2c3e50;
                                                                    font-weight: 500;
                                                                }

                                                                .rtable {
                                                                    width: 100%;
                                                                    border-collapse: collapse;
                                                                    margin-top: 8px;
                                                                    font-size: .88rem;
                                                                }

                                                                .rtable th,
                                                                .rtable td {
                                                                    padding: 7px 9px;
                                                                    border-bottom: 1px solid #eee;
                                                                    text-align: left;
                                                                }

                                                                .rtable th {
                                                                    background: #f0f3f4;
                                                                    color: #2c3e50;
                                                                }

                                                                .tag-rented {
                                                                    background: #d5f5e3;
                                                                    color: #1e8449;
                                                                    padding: 2px 8px;
                                                                    border-radius: 10px;
                                                                    font-size: .78rem;
                                                                    font-weight: 600;
                                                                }

                                                                .tag-owner {
                                                                    background: #d6eaf8;
                                                                    color: #1a5276;
                                                                    padding: 2px 8px;
                                                                    border-radius: 10px;
                                                                    font-size: .78rem;
                                                                    font-weight: 600;
                                                                }

                                                                /* Checkbox inline row */
                                                                .checkbox-inline {
                                                                    display: flex;
                                                                    align-items: center;
                                                                    gap: 8px;
                                                                    margin-bottom: 11px;
                                                                }

                                                                .checkbox-inline input[type="checkbox"] {
                                                                    width: auto;
                                                                    margin: 0;
                                                                    cursor: pointer;
                                                                }

                                                                .checkbox-inline label {
                                                                    margin: 0;
                                                                    font-weight: 500;
                                                                    font-size: .9rem;
                                                                    cursor: pointer;
                                                                }
                                                            </style>
                                                        </head>

                                                        <body>
                                                            <jsp:include page="../common/header.jsp" />
                                                            <div class="nav">
                                                                <a href="<%= ctx %>/admin/home">Trang chủ</a>
                                                                <a href="<%= ctx %>/admin/users">Người dùng</a>
                                                                <a href="<%= ctx %>/admin/apartments"><strong>Căn
                                                                        hộ</strong></a>
                                                                <a href="<%= ctx %>/admin/blocks">Tòa nhà</a>
                                                            </div>
                                                            <div class="container">
                                                                <% if (msg !=null && !msg.isEmpty()) { %>
                                                                    <div class="msg ok">
                                                                        <% if ("added".equals(msg)) { %>Đã thêm căn hộ.
                                                                            <% } else if ("updated".equals(msg)) { %>Đã
                                                                                cập nhật căn hộ.
                                                                                <% } else if ("deleted".equals(msg)) {
                                                                                    %>Đã xóa căn hộ.
                                                                                    <% } else if
                                                                                        ("resAdded".equals(msg)) { %>Đã
                                                                                        thêm thành viên.
                                                                                        <% } else if
                                                                                            ("resUpdated".equals(msg)) {
                                                                                            %>Đã cập nhật thành viên.
                                                                                            <% } else if
                                                                                                ("resDeleted".equals(msg))
                                                                                                { %>Đã xóa thành viên.
                                                                                                <% } else { %>
                                                                                                    <%= msg %>
                                                                                                        <% } %>
                                                                    </div>
                                                                    <% } %>
                                                                        <% if (error !=null && !error.isEmpty()) { %>
                                                                            <div class="error">
                                                                                <%= error %>
                                                                            </div>
                                                                            <% } %>

                                                                                <div class="card">
                                                                                    <h2>Danh sách Căn hộ</h2>
                                                                                    <button type="button"
                                                                                        class="btn btn-primary"
                                                                                        onclick="openAddModal()">+ Thêm
                                                                                        căn hộ</button>
                                                                                    <table>
                                                                                        <thead>
                                                                                            <tr>
                                                                                                <th>STT</th>
                                                                                                <th>Căn hộ</th>
                                                                                                <th>Tòa</th>
                                                                                                <th>Tầng</th>
                                                                                                <th>Diện tích (m²)</th>
                                                                                                <th>Chủ hộ</th>
                                                                                                <th>Người thuê đại diện
                                                                                                </th>
                                                                                                <th>Cho thuê</th>
                                                                                                <th>Thao tác</th>
                                                                                            </tr>
                                                                                        </thead>
                                                                                        <tbody>
                                                                                            <% if (apartments !=null) {
                                                                                                int stt=1; for
                                                                                                (Apartment a :
                                                                                                apartments) { String
                                                                                                rentBadge=a.isRented()
                                                                                                ? "badge-yes"
                                                                                                : "badge-no" ; String
                                                                                                rentText=a.isRented()
                                                                                                ? "Có" : "Không" ;
                                                                                                String
                                                                                                ownerName=(a.getOwner()
                                                                                                !=null) ?
                                                                                                a.getOwner().getFullName()
                                                                                                : "\u2014" ; String
                                                                                                tenantName=(a.getTenantRep()
                                                                                                !=null) ?
                                                                                                a.getTenantRep().getFullName()
                                                                                                : "\u2014" ; %>
                                                                                                <tr>
                                                                                                    <td>
                                                                                                        <%= stt++ %>
                                                                                                    </td>
                                                                                                    <td>
                                                                                                        <%= a.getDisplayName()
                                                                                                            %>
                                                                                                    </td>
                                                                                                    <td>
                                                                                                        <%= a.getBlock()
                                                                                                            !=null ?
                                                                                                            a.getBlock().getCode()
                                                                                                            : "" %>
                                                                                                    </td>
                                                                                                    <td>
                                                                                                        <%= a.getFloor()
                                                                                                            %>
                                                                                                    </td>
                                                                                                    <td>
                                                                                                        <%= a.getArea()
                                                                                                            %>
                                                                                                    </td>
                                                                                                    <td>
                                                                                                        <%= ownerName %>
                                                                                                    </td>
                                                                                                    <td>
                                                                                                        <%= tenantName
                                                                                                            %>
                                                                                                    </td>
                                                                                                    <td><span
                                                                                                            class="badge <%= rentBadge %>">
                                                                                                            <%= rentText
                                                                                                                %>
                                                                                                        </span></td>
                                                                                                    <td>
                                                                                                        <button
                                                                                                            type="button"
                                                                                                            class="btn btn-info btn-small"
                                                                                                            onclick="openDetailModal(<%= a.getId() %>)">Chi
                                                                                                            tiết</button>
                                                                                                        <button
                                                                                                            type="button"
                                                                                                            class="btn btn-primary btn-small btn-edit-apt"
                                                                                                            data-id="<%= a.getId() %>"
                                                                                                            data-blockid="<%= a.getBlock() != null ? a.getBlock().getId() : "" %>"
                                                                                                            data-floor="<%= a.getFloor() %>"
                                                                                                            data-number="<%= a.getNumber() %>"
                                                                                                            data-area="<%= a.getArea() %>"
                                                                                                            data-ownerid="<%= a.getOwner() != null ? a.getOwner().getId() : "" %>"
                                                                                                            data-tenantid="<%= a.getTenantRep() != null ? a.getTenantRep().getId() : "" %>"
                                                                                                            data-rented="<%= a.isRented() %>">Sửa</button>
                                                                                                        <form
                                                                                                            method="post"
                                                                                                            action="<%= ctx %>/admin/apartments"
                                                                                                            style="display:inline;">
                                                                                                            <input
                                                                                                                type="hidden"
                                                                                                                name="action"
                                                                                                                value="delete">
                                                                                                            <input
                                                                                                                type="hidden"
                                                                                                                name="id"
                                                                                                                value="<%= a.getId() %>">
                                                                                                            <button
                                                                                                                type="submit"
                                                                                                                class="btn btn-danger btn-small"
                                                                                                                onclick="return confirm('Xóa căn hộ này?');">Xóa</button>
                                                                                                        </form>
                                                                                                    </td>
                                                                                                </tr>
                                                                                                <% } } %>
                                                                                        </tbody>
                                                                                    </table>
                                                                                </div>
                                                            </div>

                                                            <%-- Detail modals --%>
                                                                <% if (apartments !=null) { for (Apartment apt :
                                                                    apartments) { User ow=apt.getOwner(); User
                                                                    tr=apt.getTenantRep(); List<Resident> resList =
                                                                    apt.getResidents();
                                                                    %>
                                                                    <div id="detailModal_<%= apt.getId() %>"
                                                                        class="modal">
                                                                        <div class="modal-content wide">
                                                                            <h3>Căn hộ: <%= apt.getDisplayName() %>
                                                                                    <% if (apt.isRented()) { %><span
                                                                                            class="tag-rented">Đang cho
                                                                                            thuê</span>
                                                                                        <% } %>
                                                                            </h3>

                                                                            <%-- Chủ căn hộ --%>
                                                                                <div class="detail-section">
                                                                                    <h4><span class="tag-owner">Chủ căn
                                                                                            hộ</span></h4>
                                                                                    <% if (ow !=null) { %>
                                                                                        <div class="detail-row">
                                                                                            <span
                                                                                                class="detail-label">Họ
                                                                                                tên:</span>
                                                                                            <span class="detail-value">
                                                                                                <%= ow.getFullName() %>
                                                                                            </span>
                                                                                            <span
                                                                                                class="detail-label">Tài
                                                                                                khoản:</span>
                                                                                            <span class="detail-value">
                                                                                                <%= ow.getUsername() %>
                                                                                            </span>
                                                                                        </div>
                                                                                        <div class="detail-row">
                                                                                            <span
                                                                                                class="detail-label">Điện
                                                                                                thoại:</span>
                                                                                            <span class="detail-value">
                                                                                                <%= ow.getPhone() !=null
                                                                                                    ? ow.getPhone()
                                                                                                    : "\u2014" %>
                                                                                            </span>
                                                                                            <span
                                                                                                class="detail-label">Email:</span>
                                                                                            <span class="detail-value">
                                                                                                <%= ow.getEmail() !=null
                                                                                                    ? ow.getEmail()
                                                                                                    : "\u2014" %>
                                                                                            </span>
                                                                                        </div>
                                                                                        <% } else { %>
                                                                                            <p
                                                                                                style="color:#7f8c8d;margin:0;">
                                                                                                Chưa có chủ căn hộ.</p>
                                                                                            <% } %>
                                                                                </div>

                                                                                <%-- Người thuê (chỉ hiện khi cho thuê)
                                                                                    --%>
                                                                                    <% if (apt.isRented()) { %>
                                                                                        <div class="detail-section">
                                                                                            <h4><span
                                                                                                    class="tag-rented">Người
                                                                                                    đại diện thuê</span>
                                                                                            </h4>
                                                                                            <% if (tr !=null) { %>
                                                                                                <div class="detail-row">
                                                                                                    <span
                                                                                                        class="detail-label">Họ
                                                                                                        tên:</span>
                                                                                                    <span
                                                                                                        class="detail-value">
                                                                                                        <%= tr.getFullName()
                                                                                                            %>
                                                                                                    </span>
                                                                                                    <span
                                                                                                        class="detail-label">Tài
                                                                                                        khoản:</span>
                                                                                                    <span
                                                                                                        class="detail-value">
                                                                                                        <%= tr.getUsername()
                                                                                                            %>
                                                                                                    </span>
                                                                                                </div>
                                                                                                <div class="detail-row">
                                                                                                    <span
                                                                                                        class="detail-label">Điện
                                                                                                        thoại:</span>
                                                                                                    <span
                                                                                                        class="detail-value">
                                                                                                        <%= tr.getPhone()
                                                                                                            !=null ?
                                                                                                            tr.getPhone()
                                                                                                            : "\u2014"
                                                                                                            %>
                                                                                                    </span>
                                                                                                    <span
                                                                                                        class="detail-label">Email:</span>
                                                                                                    <span
                                                                                                        class="detail-value">
                                                                                                        <%= tr.getEmail()
                                                                                                            !=null ?
                                                                                                            tr.getEmail()
                                                                                                            : "\u2014"
                                                                                                            %>
                                                                                                    </span>
                                                                                                </div>
                                                                                                <% } else { %>
                                                                                                    <p
                                                                                                        style="color:#7f8c8d;margin:0;">
                                                                                                        Chưa có người
                                                                                                        đại diện thuê.
                                                                                                    </p>
                                                                                                    <% } %>
                                                                                        </div>
                                                                                        <% } %>

                                                                                            <%-- Thành viên sinh sống
                                                                                                --%>
                                                                                                <div
                                                                                                    class="detail-section">
                                                                                                    <h4>Thành viên sinh
                                                                                                        sống &nbsp;
                                                                                                        <button
                                                                                                            type="button"
                                                                                                            class="btn btn-success btn-small"
                                                                                                            onclick="openAddResidentModal(<%= apt.getId() %>)">+
                                                                                                            Thêm</button>
                                                                                                    </h4>
                                                                                                    <% if (resList
                                                                                                        !=null &&
                                                                                                        !resList.isEmpty())
                                                                                                        { %>
                                                                                                        <table
                                                                                                            class="rtable">
                                                                                                            <thead>
                                                                                                                <tr>
                                                                                                                    <th>Họ
                                                                                                                        tên
                                                                                                                    </th>
                                                                                                                    <th>Quan
                                                                                                                        hệ
                                                                                                                    </th>
                                                                                                                    <th>CMND/CCCD
                                                                                                                    </th>
                                                                                                                    <th>SĐT
                                                                                                                    </th>
                                                                                                                    <th>
                                                                                                                    </th>
                                                                                                                </tr>
                                                                                                            </thead>
                                                                                                            <tbody>
                                                                                                                <% for
                                                                                                                    (Resident
                                                                                                                    rv :
                                                                                                                    resList)
                                                                                                                    {
                                                                                                                    String
                                                                                                                    rvName=rv.getFullName()
                                                                                                                    !=null
                                                                                                                    ?
                                                                                                                    rv.getFullName().replace("'", "\\'"
                                                                                                                    )
                                                                                                                    : ""
                                                                                                                    ;
                                                                                                                    String
                                                                                                                    rvRel=rv.getRelationship()
                                                                                                                    !=null
                                                                                                                    ?
                                                                                                                    rv.getRelationship().replace("'", "\\'"
                                                                                                                    )
                                                                                                                    : ""
                                                                                                                    ;
                                                                                                                    String
                                                                                                                    rvCard=rv.getIdCard()
                                                                                                                    !=null
                                                                                                                    ?
                                                                                                                    rv.getIdCard()
                                                                                                                    : ""
                                                                                                                    ;
                                                                                                                    String
                                                                                                                    rvPh=rv.getPhone()
                                                                                                                    !=null
                                                                                                                    ?
                                                                                                                    rv.getPhone()
                                                                                                                    : ""
                                                                                                                    ; %>
                                                                                                                    <tr>
                                                                                                                        <td>
                                                                                                                            <%= rv.getFullName()
                                                                                                                                !=null
                                                                                                                                ?
                                                                                                                                rv.getFullName()
                                                                                                                                : ""
                                                                                                                                %>
                                                                                                                        </td>
                                                                                                                        <td>
                                                                                                                            <%= rv.getRelationship()
                                                                                                                                !=null
                                                                                                                                ?
                                                                                                                                rv.getRelationship()
                                                                                                                                : ""
                                                                                                                                %>
                                                                                                                        </td>
                                                                                                                        <td>
                                                                                                                            <%= rvCard
                                                                                                                                %>
                                                                                                                        </td>
                                                                                                                        <td>
                                                                                                                            <%= rvPh
                                                                                                                                %>
                                                                                                                        </td>
                                                                                                                        <td>
                                                                                                                            <button
                                                                                                                                type="button"
                                                                                                                                class="btn btn-primary btn-small"
                                                                                                                                onclick="openEditResidentModal(<%= rv.getId() %>,'<%= rvName %>','<%= rvRel %>','<%= rvCard %>','<%= rvPh %>',<%= apt.getId() %>)">Sửa</button>
                                                                                                                            <form
                                                                                                                                method="post"
                                                                                                                                action="<%= ctx %>/admin/apartments"
                                                                                                                                style="display:inline;">
                                                                                                                                <input
                                                                                                                                    type="hidden"
                                                                                                                                    name="action"
                                                                                                                                    value="deleteResident">
                                                                                                                                <input
                                                                                                                                    type="hidden"
                                                                                                                                    name="residentId"
                                                                                                                                    value="<%= rv.getId() %>">
                                                                                                                                <input
                                                                                                                                    type="hidden"
                                                                                                                                    name="apartmentId"
                                                                                                                                    value="<%= apt.getId() %>">
                                                                                                                                <button
                                                                                                                                    type="submit"
                                                                                                                                    class="btn btn-danger btn-small"
                                                                                                                                    onclick="return confirm('Xóa thành viên này?');">Xóa</button>
                                                                                                                            </form>
                                                                                                                        </td>
                                                                                                                    </tr>
                                                                                                                    <% }
                                                                                                                        %>
                                                                                                            </tbody>
                                                                                                        </table>
                                                                                                        <% } else { %>
                                                                                                            <p
                                                                                                                style="color:#7f8c8d;margin:8px 0 0 0;">
                                                                                                                Chưa có
                                                                                                                thành
                                                                                                                viên
                                                                                                                nào.</p>
                                                                                                            <% } %>
                                                                                                </div>

                                                                                                <div
                                                                                                    class="modal-actions">
                                                                                                    <button
                                                                                                        type="button"
                                                                                                        class="btn"
                                                                                                        onclick="closeDetailModal(<%= apt.getId() %>)">Đóng</button>
                                                                                                </div>
                                                                        </div>
                                                                    </div>
                                                                    <% } } %>

                                                                        <%-- Modal Thêm căn hộ --%>
                                                                            <div id="addModal" class="modal">
                                                                                <div class="modal-content">
                                                                                    <h3>Thêm Căn hộ</h3>
                                                                                    <form method="post"
                                                                                        action="<%= ctx %>/admin/apartments">
                                                                                        <input type="hidden"
                                                                                            name="action" value="add">
                                                                                        <div class="form-group">
                                                                                            <label>Tòa nhà *</label>
                                                                                            <select name="blockId"
                                                                                                required>
                                                                                                <option value="">-- Chọn
                                                                                                    tòa nhà --</option>
                                                                                                <% if (blocks !=null) {
                                                                                                    for (Block b :
                                                                                                    blocks) { %>
                                                                                                    <option
                                                                                                        value="<%= b.getId() %>">
                                                                                                        <%= b.getCode()
                                                                                                            %> - <%=
                                                                                                                b.getName()
                                                                                                                %>
                                                                                                    </option>
                                                                                                    <% } } %>
                                                                                            </select>
                                                                                        </div>
                                                                                        <div class="form-row">
                                                                                            <div class="form-group">
                                                                                                <label>Tầng *</label>
                                                                                                <input type="number"
                                                                                                    name="floor" min="1"
                                                                                                    max="50" required>
                                                                                            </div>
                                                                                            <div class="form-group">
                                                                                                <label>Số căn hộ
                                                                                                    *</label>
                                                                                                <input type="text"
                                                                                                    name="number"
                                                                                                    placeholder="101"
                                                                                                    maxlength="10"
                                                                                                    required>
                                                                                            </div>
                                                                                        </div>
                                                                                        <div class="form-group">
                                                                                            <label>Diện tích (m²)
                                                                                                *</label>
                                                                                            <input type="number"
                                                                                                name="area" step="0.1"
                                                                                                min="1" required>
                                                                                        </div>
                                                                                        <div class="form-group">
                                                                                            <label>Chủ hộ</label>
                                                                                            <select name="ownerId">
                                                                                                <option value="">--
                                                                                                    Không có --</option>
                                                                                                <% if (owners !=null) {
                                                                                                    for (User u :
                                                                                                    owners) { %>
                                                                                                    <option
                                                                                                        value="<%= u.getId() %>">
                                                                                                        <%= u.getFullName()
                                                                                                            %> (<%=
                                                                                                                u.getUsername()
                                                                                                                %>)
                                                                                                    </option>
                                                                                                    <% } } %>
                                                                                            </select>
                                                                                        </div>
                                                                                        <div class="form-group">
                                                                                            <label>Người đại diện
                                                                                                thuê</label>
                                                                                            <select name="tenantRepId">
                                                                                                <option value="">--
                                                                                                    Không có --</option>
                                                                                                <% if (tenants !=null) {
                                                                                                    for (User u :
                                                                                                    tenants) { %>
                                                                                                    <option
                                                                                                        value="<%= u.getId() %>">
                                                                                                        <%= u.getFullName()
                                                                                                            %> (<%=
                                                                                                                u.getUsername()
                                                                                                                %>)
                                                                                                    </option>
                                                                                                    <% } } %>
                                                                                            </select>
                                                                                        </div>
                                                                                        <div class="checkbox-inline">
                                                                                            <input type="checkbox"
                                                                                                name="isRented"
                                                                                                id="addRented"
                                                                                                value="1">
                                                                                            <label for="addRented">Đang
                                                                                                cho thuê</label>
                                                                                        </div>
                                                                                        <div class="modal-actions">
                                                                                            <button type="submit"
                                                                                                class="btn btn-primary">Thêm</button>
                                                                                            <button type="button"
                                                                                                class="btn"
                                                                                                onclick="closeAddModal()">Hủy</button>
                                                                                        </div>
                                                                                    </form>
                                                                                </div>
                                                                            </div>

                                                                            <%-- Modal Sửa căn hộ --%>
                                                                                <div id="editModal" class="modal">
                                                                                    <div class="modal-content">
                                                                                        <h3>Sửa Căn hộ</h3>
                                                                                        <form method="post"
                                                                                            action="<%= ctx %>/admin/apartments">
                                                                                            <input type="hidden"
                                                                                                name="action"
                                                                                                value="edit">
                                                                                            <input type="hidden"
                                                                                                name="id" id="editId">
                                                                                            <div class="form-group">
                                                                                                <label>Tòa nhà *</label>
                                                                                                <select name="blockId"
                                                                                                    id="editBlockId"
                                                                                                    required>
                                                                                                    <option value="">--
                                                                                                        Chọn tòa nhà --
                                                                                                    </option>
                                                                                                    <% if (blocks
                                                                                                        !=null) { for
                                                                                                        (Block b :
                                                                                                        blocks) { %>
                                                                                                        <option
                                                                                                            value="<%= b.getId() %>">
                                                                                                            <%= b.getCode()
                                                                                                                %> - <%=
                                                                                                                    b.getName()
                                                                                                                    %>
                                                                                                        </option>
                                                                                                        <% } } %>
                                                                                                </select>
                                                                                            </div>
                                                                                            <div class="form-row">
                                                                                                <div class="form-group">
                                                                                                    <label>Tầng
                                                                                                        *</label>
                                                                                                    <input type="number"
                                                                                                        name="floor"
                                                                                                        id="editFloor"
                                                                                                        min="1" max="50"
                                                                                                        required>
                                                                                                </div>
                                                                                                <div class="form-group">
                                                                                                    <label>Số căn hộ
                                                                                                        *</label>
                                                                                                    <input type="text"
                                                                                                        name="number"
                                                                                                        id="editNumber"
                                                                                                        maxlength="10"
                                                                                                        required>
                                                                                                </div>
                                                                                            </div>
                                                                                            <div class="form-group">
                                                                                                <label>Diện tích (m²)
                                                                                                    *</label>
                                                                                                <input type="number"
                                                                                                    name="area"
                                                                                                    id="editArea"
                                                                                                    step="0.1" min="1"
                                                                                                    required>
                                                                                            </div>
                                                                                            <div class="form-group">
                                                                                                <label>Chủ hộ</label>
                                                                                                <select name="ownerId"
                                                                                                    id="editOwnerId">
                                                                                                    <option value="">--
                                                                                                        Không có --
                                                                                                    </option>
                                                                                                    <% if (owners
                                                                                                        !=null) { for
                                                                                                        (User u :
                                                                                                        owners) { %>
                                                                                                        <option
                                                                                                            value="<%= u.getId() %>">
                                                                                                            <%= u.getFullName()
                                                                                                                %> (<%=
                                                                                                                    u.getUsername()
                                                                                                                    %>)
                                                                                                        </option>
                                                                                                        <% } } %>
                                                                                                </select>
                                                                                            </div>
                                                                                            <div class="form-group">
                                                                                                <label>Người đại diện
                                                                                                    thuê</label>
                                                                                                <select
                                                                                                    name="tenantRepId"
                                                                                                    id="editTenantId">
                                                                                                    <option value="">--
                                                                                                        Không có --
                                                                                                    </option>
                                                                                                    <% if (tenants
                                                                                                        !=null) { for
                                                                                                        (User u :
                                                                                                        tenants) { %>
                                                                                                        <option
                                                                                                            value="<%= u.getId() %>">
                                                                                                            <%= u.getFullName()
                                                                                                                %> (<%=
                                                                                                                    u.getUsername()
                                                                                                                    %>)
                                                                                                        </option>
                                                                                                        <% } } %>
                                                                                                </select>
                                                                                            </div>
                                                                                            <div
                                                                                                class="checkbox-inline">
                                                                                                <input type="checkbox"
                                                                                                    name="isRented"
                                                                                                    id="editRented"
                                                                                                    value="1">
                                                                                                <label
                                                                                                    for="editRented">Đang
                                                                                                    cho thuê</label>
                                                                                            </div>
                                                                                            <div class="modal-actions">
                                                                                                <button type="submit"
                                                                                                    class="btn btn-primary">Cập
                                                                                                    nhật</button>
                                                                                                <button type="button"
                                                                                                    class="btn"
                                                                                                    onclick="closeEditModal()">Hủy</button>
                                                                                            </div>
                                                                                        </form>
                                                                                    </div>
                                                                                </div>

                                                                                <%-- Modal Thêm thành viên --%>
                                                                                    <div id="addResidentModal"
                                                                                        class="modal">
                                                                                        <div class="modal-content">
                                                                                            <h3>Thêm Thành viên</h3>
                                                                                            <form method="post"
                                                                                                action="<%= ctx %>/admin/apartments">
                                                                                                <input type="hidden"
                                                                                                    name="action"
                                                                                                    value="addResident">
                                                                                                <input type="hidden"
                                                                                                    name="apartmentId"
                                                                                                    id="addResAptId">
                                                                                                <div class="form-group">
                                                                                                    <label>Họ tên
                                                                                                        *</label>
                                                                                                    <input type="text"
                                                                                                        name="resFullName"
                                                                                                        required>
                                                                                                </div>
                                                                                                <div class="form-row">
                                                                                                    <div
                                                                                                        class="form-group">
                                                                                                        <label>Quan hệ
                                                                                                            với chủ
                                                                                                            hộ</label>
                                                                                                        <input
                                                                                                            type="text"
                                                                                                            name="resRelationship"
                                                                                                            placeholder="Vợ, Con, ...">
                                                                                                    </div>
                                                                                                    <div
                                                                                                        class="form-group">
                                                                                                        <label>CMND/CCCD</label>
                                                                                                        <input
                                                                                                            type="text"
                                                                                                            name="resIdCard">
                                                                                                    </div>
                                                                                                </div>
                                                                                                <div class="form-group">
                                                                                                    <label>Số điện
                                                                                                        thoại</label>
                                                                                                    <input type="text"
                                                                                                        name="resPhone">
                                                                                                </div>
                                                                                                <div
                                                                                                    class="modal-actions">
                                                                                                    <button
                                                                                                        type="submit"
                                                                                                        class="btn btn-success">Thêm</button>
                                                                                                    <button
                                                                                                        type="button"
                                                                                                        class="btn"
                                                                                                        onclick="closeAddResidentModal()">Hủy</button>
                                                                                                </div>
                                                                                            </form>
                                                                                        </div>
                                                                                    </div>

                                                                                    <%-- Modal Sửa thành viên --%>
                                                                                        <div id="editResidentModal"
                                                                                            class="modal">
                                                                                            <div class="modal-content">
                                                                                                <h3>Sửa Thành viên</h3>
                                                                                                <form method="post"
                                                                                                    action="<%= ctx %>/admin/apartments">
                                                                                                    <input type="hidden"
                                                                                                        name="action"
                                                                                                        value="editResident">
                                                                                                    <input type="hidden"
                                                                                                        name="residentId"
                                                                                                        id="editResId">
                                                                                                    <input type="hidden"
                                                                                                        name="apartmentId"
                                                                                                        id="editResAptId">
                                                                                                    <div
                                                                                                        class="form-group">
                                                                                                        <label>Họ tên
                                                                                                            *</label>
                                                                                                        <input
                                                                                                            type="text"
                                                                                                            name="resFullName"
                                                                                                            id="editResFullName"
                                                                                                            required>
                                                                                                    </div>
                                                                                                    <div
                                                                                                        class="form-row">
                                                                                                        <div
                                                                                                            class="form-group">
                                                                                                            <label>Quan
                                                                                                                hệ</label>
                                                                                                            <input
                                                                                                                type="text"
                                                                                                                name="resRelationship"
                                                                                                                id="editResRelationship">
                                                                                                        </div>
                                                                                                        <div
                                                                                                            class="form-group">
                                                                                                            <label>CMND/CCCD</label>
                                                                                                            <input
                                                                                                                type="text"
                                                                                                                name="resIdCard"
                                                                                                                id="editResIdCard">
                                                                                                        </div>
                                                                                                    </div>
                                                                                                    <div
                                                                                                        class="form-group">
                                                                                                        <label>Số điện
                                                                                                            thoại</label>
                                                                                                        <input
                                                                                                            type="text"
                                                                                                            name="resPhone"
                                                                                                            id="editResPhone">
                                                                                                    </div>
                                                                                                    <div
                                                                                                        class="modal-actions">
                                                                                                        <button
                                                                                                            type="submit"
                                                                                                            class="btn btn-primary">Cập
                                                                                                            nhật</button>
                                                                                                        <button
                                                                                                            type="button"
                                                                                                            class="btn"
                                                                                                            onclick="closeEditResidentModal()">Hủy</button>
                                                                                                    </div>
                                                                                                </form>
                                                                                            </div>
                                                                                        </div>

                                                                                        <script>
                                                                                            function openAddModal() { document.getElementById('addModal').classList.add('show'); }
                                                                                            function closeAddModal() { document.getElementById('addModal').classList.remove('show'); }
                                                                                            function closeEditModal() { document.getElementById('editModal').classList.remove('show'); }
                                                                                            function openDetailModal(id) { document.getElementById('detailModal_' + id).classList.add('show'); }
                                                                                            function closeDetailModal(id) { document.getElementById('detailModal_' + id).classList.remove('show'); }
                                                                                            function openAddResidentModal(aptId) {
                                                                                                document.getElementById('addResAptId').value = aptId;
                                                                                                document.getElementById('addResidentModal').classList.add('show');
                                                                                            }
                                                                                            function closeAddResidentModal() { document.getElementById('addResidentModal').classList.remove('show'); }
                                                                                            function openEditResidentModal(resId, fullName, rel, idCard, phone, aptId) {
                                                                                                document.getElementById('editResId').value = resId;
                                                                                                document.getElementById('editResAptId').value = aptId;
                                                                                                document.getElementById('editResFullName').value = fullName;
                                                                                                document.getElementById('editResRelationship').value = rel;
                                                                                                document.getElementById('editResIdCard').value = idCard;
                                                                                                document.getElementById('editResPhone').value = phone;
                                                                                                document.getElementById('editResidentModal').classList.add('show');
                                                                                            }
                                                                                            function closeEditResidentModal() { document.getElementById('editResidentModal').classList.remove('show'); }

                                                                                            document.querySelectorAll('.btn-edit-apt').forEach(function (btn) {
                                                                                                btn.addEventListener('click', function () {
                                                                                                    var d = btn.dataset;
                                                                                                    document.getElementById('editId').value = d.id;
                                                                                                    document.getElementById('editBlockId').value = d.blockid;
                                                                                                    document.getElementById('editFloor').value = d.floor;
                                                                                                    document.getElementById('editNumber').value = d.number;
                                                                                                    document.getElementById('editArea').value = d.area;
                                                                                                    document.getElementById('editOwnerId').value = d.ownerid || '';
                                                                                                    document.getElementById('editTenantId').value = d.tenantid || '';
                                                                                                    document.getElementById('editRented').checked = d.rented === 'true';
                                                                                                    document.getElementById('editModal').classList.add('show');
                                                                                                });
                                                                                            });

                                                                                            document.querySelectorAll('.modal').forEach(function (m) {
                                                                                                m.addEventListener('click', function (e) {
                                                                                                    if (e.target === this) this.classList.remove('show');
                                                                                                });
                                                                                            });

        <% if (openAptStr != null && !openAptStr.isEmpty()) { %>
                                                                                                window.addEventListener('DOMContentLoaded', function () {
                                                                                                    openDetailModal(<%= openAptStr %>);
                                                                                                });
        <% } %>
                                                                                        </script>
                                                        </body>

                                                        </html>