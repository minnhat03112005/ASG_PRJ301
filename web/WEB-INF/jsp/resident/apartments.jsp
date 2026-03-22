<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.chungcu.model.Apartment" %>
<%@ page import="com.chungcu.model.Resident" %>
<%!
    public String escAttr(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;")
                .replace("\"", "&quot;")
                .replace("<", "&lt;")
                .replace(">", "&gt;");
    }
%>
<%
    String ctx = request.getContextPath();
    String error = (String) request.getAttribute("error");
    String msg = request.getParameter("msg");
    String msgText = null;
    if ("aptUpdated".equals(msg)) {
        msgText = "Đã cập nhật căn hộ.";
    } else if ("resUpdated".equals(msg)) {
        msgText = "Đã cập nhật thành viên.";
    } else if ("resAdded".equals(msg)) {
        msgText = "Đã thêm thành viên.";
    }
    List<Apartment> apartments = (List<Apartment>) request.getAttribute("apartments");
%>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <title>Căn hộ &amp; Thành viên | Apartment Pro</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root {
            --primary-color: #3498db;
            --bg-color: #f4f7f6;
            --success: #27ae60;
            --danger: #e74c3c;
        }

        body {
            font-family: 'Segoe UI', sans-serif;
            margin: 0;
            display: flex;
            background: var(--bg-color);
            min-height: 100vh;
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

        .card {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            margin-bottom: 20px;
        }

        .card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            gap: 10px;
        }

        .apt-block {
            border: 1px solid #eee;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 18px;
            background: #fafafa;
        }

        .apt-block-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 12px;
            flex-wrap: wrap;
            margin-bottom: 12px;
        }

        .apt-block-header h3 {
            margin: 0;
            color: #2c3e50;
            font-size: 1.05rem;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            background: #f8f9fa;
            padding: 12px;
            text-align: left;
            border-bottom: 2px solid #eee;
            color: #666;
            font-size: 13px;
        }

        td {
            padding: 12px;
            border-bottom: 1px solid #eee;
            font-size: 14px;
        }

        tbody tr:hover {
            background: #f9fbff;
        }

        .table-actions {
            text-align: right;
        }

        .btn {
            padding: 7px 14px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 12px;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            transition: 0.3s;
        }

        .btn-add {
            background: var(--primary-color);
            color: white;
        }

        .btn-edit {
            color: var(--primary-color);
            background: none;
            border: 1px solid #3498db33;
        }

        .btn-edit:hover {
            background: #3498db1a;
        }

        .btn-secondary {
            background: #eee;
            color: #555;
        }

        /* Modal */
        .modal {
            display: none;
            position: fixed;
            inset: 0;
            z-index: 1000;
            background: rgba(0, 0, 0, 0.5);
            backdrop-filter: blur(3px);
        }

        .modal-content {
            background: white;
            width: 520px;
            max-width: 95%;
            margin: 6% auto;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 5px 30px rgba(0, 0, 0, 0.2);
            animation: slideDown 0.3s;
        }

        @keyframes slideDown {
            from { transform: translateY(-40px); opacity: 0; }
            to   { transform: translateY(0);     opacity: 1; }
        }

        .modal-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid #eee;
            padding-bottom: 12px;
            margin-bottom: 16px;
        }

        .modal-header h3 {
            margin: 0;
        }

        .modal-close {
            background: none;
            border: none;
            font-size: 1.3rem;
            cursor: pointer;
            color: #999;
        }

        .modal-apt-label {
            font-size: 0.85rem;
            color: #7f8c8d;
            margin-bottom: 12px;
        }

        .form-group {
            margin-bottom: 14px;
        }

        .form-group label {
            display: block;
            margin-bottom: 5px;
            font-weight: 600;
            font-size: 13px;
        }

        .form-group input {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 6px;
            box-sizing: border-box;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 12px;
        }

        .msg-box {
            background: #d4edda;
            color: #155724;
            padding: 12px;
            margin-bottom: 15px;
            border-radius: 8px;
            border-left: 5px solid var(--success);
        }

        .error-box {
            background: #fadbd8;
            color: #c0392b;
            padding: 12px;
            margin-bottom: 15px;
            border-radius: 8px;
            border-left: 5px solid var(--danger);
        }
    </style>
</head>

<body>

    <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />

    <div class="main-content">
        <jsp:include page="/WEB-INF/jsp/common/header.jsp" />

        <div class="container">
            <% if (msgText != null) { %>
            <div class="msg-box">
                <i class="fas fa-check-circle"></i> <%= msgText %>
            </div>
            <% } %>
            <% if (error != null && !error.isEmpty()) { %>
            <div class="error-box">
                <i class="fas fa-exclamation-circle"></i> <%= error %>
            </div>
            <% } %>

            <div class="card">
                <div class="card-header">
                    <h2 style="margin:0;">
                        <i class="fas fa-building" style="color: var(--primary-color);"></i> Căn hộ và Thành viên sinh sống
                    </h2>
                </div>
                <p style="color:#666; margin-top:0;">Thông tin các căn hộ bạn là chủ hoặc người đại diện thuê, cùng danh sách thành viên trong căn hộ.</p>

                <%
                    if (apartments != null) {
                        for (Apartment a : apartments) {
                            List<Resident> residents = a.getResidents();
                %>
                <div class="apt-block">
                    <div class="apt-block-header">
                        <h3>
                            <i class="fas fa-door-open" style="color: var(--primary-color);"></i>
                            Phòng <%= a.getNumber() %> &ndash; <%= a.getArea() %> m²
                        </h3>
                        <button type="button" class="btn btn-add"
                                onclick="openResidentAdd('<%= a.getId() %>', 'Phòng <%= escAttr(a.getNumber()) %>')">
                            <i class="fas fa-user-plus"></i> Thêm thành viên
                        </button>
                    </div>
                    <p style="margin:0 0 12px; font-size:14px;">
                        <strong>Chủ căn hộ:</strong>
                        <%
                            if (a.getOwner() != null) {
                        %>
                            <span><i class="fas fa-user-circle" style="color:#3498db;"></i> <%= a.getOwner().getFullName() %></span>
                        <%
                            } else {
                        %>
                            <span style="color:#999;">—</span>
                        <%
                            }
                            if (a.isRented() && a.getTenantRep() != null) {
                        %>
                            &nbsp;|&nbsp; <strong>Người thuê đại diện:</strong> <%= a.getTenantRep().getFullName() %>
                        <%
                            }
                        %>
                    </p>

                    <div style="overflow-x: auto;">
                        <table>
                            <thead>
                                <tr>
                                    <th>Họ tên</th>
                                    <th>Quan hệ</th>
                                    <th>CMND/CCCD</th>
                                    <th>Điện thoại</th>
                                    <th class="table-actions">Thao tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    if (residents != null && !residents.isEmpty()) {
                                        for (Resident res : residents) {
                                %>
                                <tr>
                                    <td><%= res.getFullName() %></td>
                                    <td><%= res.getRelationship() %></td>
                                    <td><%= res.getIdCard() %></td>
                                    <td><%= res.getPhone() %></td>
                                    <td class="table-actions">
                                        <button type="button" class="btn btn-edit"
                                                data-res-id="<%= res.getId() %>"
                                                data-apt-id="<%= a.getId() %>"
                                                data-apt-name="Phòng <%= escAttr(a.getNumber()) %>"
                                                data-full-name="<%= escAttr(res.getFullName()) %>"
                                                data-relationship="<%= escAttr(res.getRelationship()) %>"
                                                data-id-card="<%= escAttr(res.getIdCard()) %>"
                                                data-phone="<%= escAttr(res.getPhone()) %>"
                                                onclick="openResidentEdit(this)">
                                            <i class="fas fa-edit"></i> Chỉnh sửa
                                        </button>
                                    </td>
                                </tr>
                                <%
                                        }
                                    }
                                %>
                            </tbody>
                        </table>
                    </div>
                    <%
                        if (residents == null || residents.isEmpty()) {
                    %>
                    <p style="color:#7f8c8d; margin: 10px 0 0; font-size: 14px;">Chưa có thành viên nào.</p>
                    <%
                        }
                    %>
                </div>
                <%
                        }
                    }
                    if (apartments == null || apartments.isEmpty()) {
                %>
                <p style="color:#7f8c8d;">Bạn chưa được gắn với căn hộ nào.</p>
                <%
                    }
                %>
            </div>
        </div>
    </div>

    <!-- Modal thêm / sửa thành viên -->
    <div id="residentModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h3 id="residentModalTitle">Thành viên</h3>
                <button type="button" class="modal-close" onclick="closeResidentEdit()">&times;</button>
            </div>
            <div id="resAptLabel" class="modal-apt-label"></div>
            <form method="post" action="<%= ctx %>/resident/apartments">
                <input type="hidden" name="action" id="resAction" value="addResident">
                <input type="hidden" name="residentId" id="resId">
                <input type="hidden" name="apartmentId" id="resAptId">
                <div class="form-row">
                    <div class="form-group">
                        <label>Họ tên</label>
                        <input type="text" name="resFullName" id="resFullName" required>
                    </div>
                    <div class="form-group">
                        <label>Quan hệ</label>
                        <input type="text" name="resRelationship" id="resRelationship">
                    </div>
                    <div class="form-group">
                        <label>CMND/CCCD</label>
                        <input type="text" name="resIdCard" id="resIdCard">
                    </div>
                    <div class="form-group">
                        <label>Điện thoại</label>
                        <input type="text" name="resPhone" id="resPhone">
                    </div>
                </div>
                <div style="margin-top: 20px; display: flex; justify-content: flex-end; gap: 10px;">
                    <button type="button" class="btn btn-secondary" onclick="closeResidentEdit()">Hủy</button>
                    <button type="submit" class="btn btn-add">
                        <i class="fas fa-save"></i> Lưu thông tin
                    </button>
                </div>
            </form>
        </div>
    </div>

    <script>
        function openResidentAdd(aptId, aptName) {
            document.getElementById('residentModalTitle').innerText = 'Thêm thành viên';
            document.getElementById('resAction').value = 'addResident';
            document.getElementById('resId').value = '';
            document.getElementById('resAptId').value = aptId || '';
            document.getElementById('resAptLabel').innerText = 'Căn hộ: ' + (aptName || '');
            document.getElementById('resFullName').value = '';
            document.getElementById('resRelationship').value = '';
            document.getElementById('resIdCard').value = '';
            document.getElementById('resPhone').value = '';
            document.getElementById('residentModal').style.display = 'block';
        }

        function openResidentEdit(btn) {
            document.getElementById('residentModalTitle').innerText = 'Chỉnh sửa thành viên';
            document.getElementById('resAction').value = 'editResident';
            document.getElementById('resId').value = btn.getAttribute('data-res-id') || '';
            document.getElementById('resAptId').value = btn.getAttribute('data-apt-id') || '';
            document.getElementById('resAptLabel').innerText = 'Căn hộ: ' + (btn.getAttribute('data-apt-name') || '');
            document.getElementById('resFullName').value = btn.getAttribute('data-full-name') || '';
            document.getElementById('resRelationship').value = btn.getAttribute('data-relationship') || '';
            document.getElementById('resIdCard').value = btn.getAttribute('data-id-card') || '';
            document.getElementById('resPhone').value = btn.getAttribute('data-phone') || '';
            document.getElementById('residentModal').style.display = 'block';
        }

        function closeResidentEdit() {
            document.getElementById('residentModal').style.display = 'none';
        }

        window.addEventListener('click', function (event) {
            const modal = document.getElementById('residentModal');
            if (event.target === modal) closeResidentEdit();
        });
    </script>
</body>

</html>