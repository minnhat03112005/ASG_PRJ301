<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.chungcu.model.Apartment" %>
<%@ page import="com.chungcu.model.Resident" %>
<%@ page import="com.chungcu.model.User" %>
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
<%
     String contextPath = request.getContextPath();
     User currentUser = (User) session.getAttribute("currentUser");
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Căn hộ &amp; thành viên</title>
        <style>
            body{
                font-family:'Segoe UI',Tahoma,sans-serif;
                margin:0;
                background:linear-gradient(120deg,#74ebd5,#ACB6E5);
                min-height:100vh;
            }
            
            .nav{
                display:flex;
                align-items:center;
            }

            .user-info{
                margin-left:auto;
                color:white;
            }
            .nav a {
                color: white;
                text-decoration: none;
                margin-right: 20px;
            }
            .container {
                max-width: 900px;
                margin: 30px auto;
                padding: 0 20px;
            }
            .card {
                background: white;
                padding: 24px;
                border-radius: 8px;
                box-shadow: 0 2px 8px rgba(0,0,0,0.08);
                margin-bottom: 20px;
            }
            .apt {
                border: 1px solid #ddd;
                border-radius: 8px;
                padding: 16px;
                margin-bottom: 16px;
            }
            .apt h3 {
                margin: 0 0 12px 0;
                color: #2c3e50;
            }
            .apt-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                gap: 12px;
                flex-wrap: wrap;
            }
            table {
                width: 100%;
                border-collapse: collapse;
                margin-top: 8px;
            }
            th, td {
                padding: 8px 12px;
                text-align: left;
                border-bottom: 1px solid #eee;
            }
            th {
                background: #ecf0f1;
            }
            .error {
                background: #fadbd8;
                color: #c0392b;
                padding: 10px;
                border-radius: 6px;
                margin-bottom: 16px;
            }
            .msg {
                background: #d5f5e3;
                color: #1e8449;
                padding: 10px;
                border-radius: 6px;
                margin-bottom: 16px;
            }
            .btn {
                padding: 6px 12px;
                border: none;
                border-radius: 6px;
                cursor: pointer;
                font-size: 0.85rem;
            }
            .btn-edit {
                background: #f0f7ff;
                color: #2980b9;
            }
            .btn-secondary {
                background: #ecf0f1;
                color: #34495e;
            }
            .form-row {
                display: flex;
                gap: 12px;
                flex-wrap: wrap;
            }
            .form-group {
                display: flex;
                flex-direction: column;
                gap: 4px;
            }
            .form-group input {
                padding: 6px 8px;
                border: 1px solid #ccc;
                border-radius: 6px;
                min-width: 160px;
            }
            .actions {
                display: flex;
                gap: 8px;
            }
            .table-actions {
                text-align: right;
            }
            .modal {
                display: none;
                position: fixed;
                inset: 0;
                z-index: 1000;
                background: rgba(0,0,0,0.35);
            }
            .modal-content {
                background: #fff;
                width: 520px;
                max-width: 95%;
                margin: 8% auto;
                padding: 20px;
                border-radius: 8px;
                box-shadow: 0 8px 24px rgba(0,0,0,0.2);
            }
            .modal-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
            }
            .modal-close {
                background: none;
                border: none;
                font-size: 1.2rem;
                cursor: pointer;
            }
            .modal-apt {
                margin-top: 6px;
                color: #7f8c8d;
                font-size: 0.9rem;
            }

            .topbar{
                width:100%;
                background:#2980b9;     /* màu thanh */
                padding:12px 30px;
                box-shadow:0 2px 6px rgba(0,0,0,0.2);
            }
        </style>
    </head>
    <body>
        <jsp:include page="/WEB-INF/jsp/resident/slidebar_resident.jsp" />
        
        <div class="container">
            <% if (msgText != null) { %>
            <div class="msg"><%= msgText %></div>
            <% } %>
            <% if (error != null && !error.isEmpty()) { %>
            <div class="error"><%= error %></div>
            <% } %>

            <div class="card">
                <h2>Căn hộ và thành viên sinh sống</h2>
                <p>Thông tin các căn hộ bạn là chủ hoặc người đại diện thuê, cùng danh sách thành viên trong căn hộ.</p>
                <%
                    if (apartments != null) {
                        for (Apartment a : apartments) {
                            List<Resident> residents = a.getResidents();
                %>
                <div class="apt">
                    <div class="apt-header">
                        <h3>Phòng <%= a.getNumber() %> - <%= a.getArea() %> m2</h3>
                        <button type="button" class="btn btn-edit" onclick="openResidentAdd('<%= a.getId() %>', 'Phòng <%= escAttr(a.getNumber()) %>')">Thêm thành viên</button>
                    </div>
                    <p>
                        <strong>Chủ căn hộ:</strong>
                        <%
                            if (a.getOwner() != null) {
                        %>
                        <%= a.getOwner().getFullName() %>
                        <%
                            } else {
                        %>
                        -
                        <%
                            }
                            if (a.isRented() && a.getTenantRep() != null) {
                        %>
                        | <strong>Người thuê đại diện:</strong> <%= a.getTenantRep().getFullName() %>
                        <%
                            }
                        %>
                    </p>
                    <table>
                        <thead><tr><th>Họ tên</th><th>Quan hệ</th><th>CMND/CCCD</th><th>Điện thoại</th><th class="table-actions">Thao tác</th></tr></thead>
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
                                    <button type="button"
                                            class="btn btn-edit"
                                            data-res-id="<%= res.getId() %>"
                                            data-apt-id="<%= a.getId() %>"
                                            data-apt-name="Phòng <%= escAttr(a.getNumber()) %>"
                                            data-full-name="<%= escAttr(res.getFullName()) %>"
                                            data-relationship="<%= escAttr(res.getRelationship()) %>"
                                            data-id-card="<%= escAttr(res.getIdCard()) %>"
                                            data-phone="<%= escAttr(res.getPhone()) %>"
                                            onclick="openResidentEdit(this)">Chỉnh sửa</button>
                                </td>
                            </tr>
                            <%
                                    }
                                }
                            %>
                        </tbody>
                    </table>
                    <%
                        if (residents == null || residents.isEmpty()) {
                    %>
                    <p style="color:#7f8c8d;margin:8px 0 0 0;">Chưa có thành viên nào.</p>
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

        <div id="residentModal" class="modal">
            <div class="modal-content">
                <div class="modal-header">
                    <h3 id="residentModalTitle">Thành viên</h3>
                    <button type="button" class="modal-close" onclick="closeResidentEdit()">&times;</button>
                </div>
                <div id="resAptLabel" class="modal-apt"></div>
                <form method="post" action="<%= ctx %>/resident/apartments">
                    <input type="hidden" name="action" id="resAction" value="addResident">
                    <input type="hidden" name="residentId" id="resId">
                    <input type="hidden" name="apartmentId" id="resAptId">
                    <div class="form-row" style="margin-top:10px;">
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
                    <div class="actions" style="margin-top:12px;">
                        <button type="submit" class="btn btn-edit">Lưu</button>
                        <button type="button" class="btn btn-secondary" onclick="closeResidentEdit()">Hủy</button>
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
                const modal = document.getElementById('residentModal');
                if (modal)
                    modal.style.display = 'block';
            }

            function openResidentEdit(btn) {
                const modal = document.getElementById('residentModal');
                document.getElementById('residentModalTitle').innerText = 'Chỉnh sửa thành viên';
                document.getElementById('resAction').value = 'editResident';
                document.getElementById('resId').value = btn.getAttribute('data-res-id') || '';
                document.getElementById('resAptId').value = btn.getAttribute('data-apt-id') || '';
                document.getElementById('resAptLabel').innerText = 'Căn hộ: ' + (btn.getAttribute('data-apt-name') || '');
                document.getElementById('resFullName').value = btn.getAttribute('data-full-name') || '';
                document.getElementById('resRelationship').value = btn.getAttribute('data-relationship') || '';
                document.getElementById('resIdCard').value = btn.getAttribute('data-id-card') || '';
                document.getElementById('resPhone').value = btn.getAttribute('data-phone') || '';
                if (modal)
                    modal.style.display = 'block';
            }

            function closeResidentEdit() {
                const modal = document.getElementById('residentModal');
                if (modal)
                    modal.style.display = 'none';
            }

            window.addEventListener('click', function (event) {
                const modal = document.getElementById('residentModal');
                if (event.target === modal) {
                    closeResidentEdit();
                }
            });
        </script>
    </body>
</html>