<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page import="java.util.Locale" %>
<%@ page import="com.chungcu.model.MonthlyBill" %>
<%
    String ctx = request.getContextPath();
    String error = (String) request.getAttribute("error");
    List<MonthlyBill> bills = (List<MonthlyBill>) request.getAttribute("bills");
    NumberFormat nf = NumberFormat.getInstance(new Locale("vi", "VN"));
%>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <title>Chi tiết Phí hàng tháng | Apartment Pro</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root {
            --primary-color: #f39c12;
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
        }

        .card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            gap: 10px;
        }

        .search-box {
            position: relative;
        }

        .search-box input {
            padding: 8px 35px 8px 15px;
            border-radius: 20px;
            border: 1px solid #ddd;
            width: 280px;
        }

        .search-box i {
            position: absolute;
            right: 12px;
            top: 10px;
            color: #999;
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

        .fee-detail {
            display: block;
            font-size: 12px;
            color: #7f8c8d;
            margin-bottom: 2px;
        }

        .total-amount {
            font-weight: bold;
            color: var(--danger);
            font-size: 15px;
        }

        .badge {
            padding: 4px 10px;
            border-radius: 4px;
            font-size: 11px;
            font-weight: bold;
        }

        .status-paid {
            background: #e8f5e9;
            color: #2e7d32;
        }

        .status-unpaid {
            background: #fff5f5;
            color: #c0392b;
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
            <% if (error != null && !error.isEmpty()) { %>
            <div class="error-box">
                <i class="fas fa-exclamation-circle"></i> <%= error %>
            </div>
            <% } %>

            <div class="card">
                <div class="card-header">
                    <h2 style="margin:0;">
                        <i class="fas fa-receipt" style="color: var(--primary-color);"></i> Chi tiết Phí hàng tháng
                    </h2>
                    <div class="search-box">
                        <input type="text" id="billSearch" placeholder="Tìm căn hộ, tháng, trạng thái..." onkeyup="filterTable()">
                        <i class="fas fa-search"></i>
                    </div>
                </div>

                <p style="color:#666; margin-top:0;">Phí dịch vụ chung, nước, gửi xe theo từng tháng cho các căn hộ của bạn.</p>

                <div style="overflow-x: auto;">
                    <table id="billTable">
                        <thead>
                            <tr>
                                <th>Căn hộ</th>
                                <th>Tháng/Năm</th>
                                <th style="text-align: right;">Phí dịch vụ</th>
                                <th style="text-align: right;">Khối nước (m³)</th>
                                <th style="text-align: right;">Tiền nước</th>
                                <th style="text-align: right;">Gửi xe</th>
                                <th style="text-align: right;">Tổng cộng</th>
                                <th>Trạng thái</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (bills != null) {
                                for (MonthlyBill b : bills) {
                                    String aptNum = b.getApartment() != null ? b.getApartment().getNumber() : null;
                                    String aptDisplay = (aptNum != null && !aptNum.isEmpty()) ? "Phòng " + aptNum : "(không rõ)";
                                    String st = b.getStatus();
                                    boolean isPaid = st != null && (st.startsWith("Da") || st.startsWith("Đã"));
                            %>
                            <tr class="bill-row">
                                <td><strong><%= aptDisplay %></strong></td>
                                <td>Tháng <%= b.getMonth() %>/<%= b.getYear() %></td>
                                <td style="text-align: right;"><%= nf.format(b.getServiceFee()) %> đ</td>
                                <td style="text-align: right;">
                                    <%= b.getWaterUsage() != null ? nf.format(b.getWaterUsage()) : "—" %>
                                </td>
                                <td style="text-align: right;"><%= nf.format(b.getWaterFee()) %> đ</td>
                                <td style="text-align: right;"><%= nf.format(b.getParkingFee()) %> đ</td>
                                <td style="text-align: right;">
                                    <span class="total-amount"><%= nf.format(b.getTotal()) %> đ</span>
                                </td>
                                <td>
                                    <span class="badge <%= isPaid ? "status-paid" : "status-unpaid" %>">
                                        <%= isPaid ? "Đã thanh toán" : "Chưa thanh toán" %>
                                    </span>
                                </td>
                            </tr>
                            <% } } %>
                        </tbody>
                    </table>
                </div>

                <% if (bills == null || bills.isEmpty()) { %>
                <p style="color:#7f8c8d; text-align:center; padding: 20px;">Chưa có hóa đơn nào.</p>
                <% } %>

                <jsp:include page="/WEB-INF/jsp/common/pagination.jsp" />
            </div>
        </div>
    </div>

    <script>
        function filterTable() {
            const input = document.getElementById("billSearch").value.trim().toLowerCase();
            const rows = document.querySelectorAll("#billTable tbody tr.bill-row");

            rows.forEach(row => {
                const text = row.textContent.toLowerCase();
                row.setAttribute("data-filtered", text.includes(input) ? "true" : "false");
            });

            if (typeof currentPg !== 'undefined') currentPg = 1;
            if (typeof initPagination === 'function') initPagination();
        }

        window.addEventListener('DOMContentLoaded', () => {
            if (typeof initPagination === 'function') initPagination();
        });
    </script>
</body>

</html>
