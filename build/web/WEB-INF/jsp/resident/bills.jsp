<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.util.List" %>
        <%@ page import="java.text.NumberFormat" %>
            <%@ page import="java.util.Locale" %>
                <%@ page import="com.chungcu.model.MonthlyBill" %>
                    <% String ctx=request.getContextPath(); String error=(String) request.getAttribute("error");
                        List<MonthlyBill> bills = (List<MonthlyBill>) request.getAttribute("bills");
                            NumberFormat nf = NumberFormat.getInstance(new Locale("vi", "VN"));
                            %>
                            <!DOCTYPE html>
                            <html>

                            <head>
                                <meta charset="UTF-8">
                                <title>Phí dịch vụ - Căn hộ</title>
                                <style>
                                    body {
                                        font-family: 'Segoe UI', Tahoma, sans-serif;
                                        margin: 0;
                                        background: #ecf0f1;
                                    }

                                    .nav {
                                        background: #2980b9;
                                        color: white;
                                        padding: 10px 20px;
                                    }

                                    .nav a {
                                        color: white;
                                        text-decoration: none;
                                        margin-right: 20px;
                                    }

                                    .container {
                                        max-width: 1100px;
                                        margin: 30px auto;
                                        padding: 0 20px;
                                    }

                                    .card {
                                        background: white;
                                        padding: 24px;
                                        border-radius: 8px;
                                        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
                                        margin-bottom: 20px;
                                    }

                                    table {
                                        width: 100%;
                                        border-collapse: collapse;
                                    }

                                    th,
                                    td {
                                        padding: 10px 12px;
                                        text-align: left;
                                        border-bottom: 1px solid #ddd;
                                    }

                                    th {
                                        background: #2980b9;
                                        color: white;
                                    }

                                    .text-right {
                                        text-align: right;
                                    }

                                    .error {
                                        background: #fadbd8;
                                        color: #c0392b;
                                        padding: 10px;
                                        border-radius: 6px;
                                        margin-bottom: 16px;
                                    }

                                    .badge-paid {
                                        background: #d5f5e3;
                                        color: #1e8449;
                                        padding: 3px 8px;
                                        border-radius: 4px;
                                        font-size: 12px;
                                    }

                                    .badge-unpaid {
                                        background: #fae5d3;
                                        color: #cb4335;
                                        padding: 3px 8px;
                                        border-radius: 4px;
                                        font-size: 12px;
                                    }
                                </style>
                            </head>

                            <body>
                                <jsp:include page="../common/header.jsp" />
                                <div class="nav">
                                    <a href="<%= ctx %>/resident/bills">Phí dịch vụ</a>
                                    <a href="<%= ctx %>/resident/requests">Yêu cầu</a>
                                    <a href="<%= ctx %>/resident/apartments">Căn hộ &amp; thành viên</a>
                                </div>
                                <div class="container">
                                    <% if (error !=null && !error.isEmpty()) { %>
                                        <div class="error">
                                            <%= error %>
                                        </div>
                                        <% } %>

                                            <div class="card">
                                                <h2>Chi tiết phí dịch vụ hàng tháng</h2>
                                                <p>Phí dịch vụ chung, nước, gửi xe theo từng tháng cho các căn hộ của
                                                    bạn.</p>
                                                <table>
                                                    <thead>
                                                        <tr>
                                                            <th>Căn hộ</th>
                                                            <th>Tháng/Năm</th>
                                                            <th class="text-right">Phí dịch vụ</th>
                                                            <th class="text-right">Khối nước (m³)</th>
                                                            <th class="text-right">Tiền nước</th>
                                                            <th class="text-right">Gửi xe</th>
                                                            <th class="text-right">Tổng cộng</th>
                                                            <th>Trạng thái</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <% if (bills !=null) { for (MonthlyBill b : bills) { String
                                                            aptNum=b.getApartment() !=null ?
                                                            b.getApartment().getNumber() : null; String
                                                            aptDisplay=(aptNum !=null && !aptNum.isEmpty()) ? "Phòng " +
                                                            aptNum : "(không rõ)" ; String st=b.getStatus(); boolean
                                                            isPaid=st !=null && (st.startsWith("Da") ||
                                                            st.startsWith("Đã")); %>
                                                            <tr>
                                                                <td><strong>
                                                                        <%= aptDisplay %>
                                                                    </strong></td>
                                                                <td>Tháng <%= b.getMonth() %>/<%= b.getYear() %>
                                                                </td>
                                                                <td class="text-right">
                                                                    <%= nf.format(b.getServiceFee()) %> đ
                                                                </td>
                                                                <td class="text-right">
                                                                    <%= b.getWaterUsage() !=null ?
                                                                        nf.format(b.getWaterUsage()) : "—" %>
                                                                </td>
                                                                <td class="text-right">
                                                                    <%= nf.format(b.getWaterFee()) %> đ
                                                                </td>
                                                                <td class="text-right">
                                                                    <%= nf.format(b.getParkingFee()) %> đ
                                                                </td>
                                                                <td class="text-right"><strong>
                                                                        <%= nf.format(b.getTotal()) %> đ
                                                                    </strong></td>
                                                                <td>
                                                                    <span class="<%= isPaid ? " badge-paid"
                                                                        : "badge-unpaid" %>">
                                                                        <%= isPaid ? "Đã thanh toán" : "Chưa thanh toán"
                                                                            %>
                                                                    </span>
                                                                </td>
                                                            </tr>
                                                            <% } } %>
                                                    </tbody>
                                                </table>
                                                <% if (bills==null || bills.isEmpty()) { %>
                                                    <p style="color:#7f8c8d;">Chưa có hóa đơn nào.</p>
                                                    <% } %>
                                            </div>
                                </div>
                            </body>

                            </html>