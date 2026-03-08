<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.chungcu.model.Apartment" %>
<%@ page import="com.chungcu.model.Resident" %>
<%
    String ctx = request.getContextPath();
    String error = (String) request.getAttribute("error");
    List<Apartment> apartments = (List<Apartment>) request.getAttribute("apartments");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Căn hộ &amp; thành viên</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, sans-serif; margin: 0; background: #ecf0f1; }
        .nav { background: #2980b9; color: white; padding: 10px 20px; }
        .nav a { color: white; text-decoration: none; margin-right: 20px; }
        .container { max-width: 900px; margin: 30px auto; padding: 0 20px; }
        .card { background: white; padding: 24px; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,0.08); margin-bottom: 20px; }
        .apt { border: 1px solid #ddd; border-radius: 8px; padding: 16px; margin-bottom: 16px; }
        .apt h3 { margin: 0 0 12px 0; color: #2c3e50; }
        table { width: 100%; border-collapse: collapse; margin-top: 8px; }
        th, td { padding: 8px 12px; text-align: left; border-bottom: 1px solid #eee; }
        th { background: #ecf0f1; }
        .error { background: #fadbd8; color: #c0392b; padding: 10px; border-radius: 6px; margin-bottom: 16px; }
    </style>
</head>
<body>
    <jsp:include page="../common/header.jsp"/>
    <div class="nav">
        <a href="<%= ctx %>/resident/bills">Phí dịch vụ</a>
        <a href="<%= ctx %>/resident/requests">Yêu cầu</a>
        <a href="<%= ctx %>/resident/apartments">Căn hộ &amp; thành viên</a>
    </div>
    <div class="container">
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
                    <h3><%= a.getDisplayName() %> – <%= a.getArea() %> m²</h3>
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
                        <thead><tr><th>Họ tên</th><th>Quan hệ</th><th>CMND/CCCD</th><th>Điện thoại</th></tr></thead>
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
</body>
</html>
